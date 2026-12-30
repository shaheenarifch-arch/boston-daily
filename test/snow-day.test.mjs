import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  DISTRICTS, FETCH_PER_RUN, localTime, schoolMornings, nextSchoolDay, isNoSchool, inSeason, parseValidTime, series,
  amountBetween, scoreMorning, oddsLabel, morningForecast, fetchDistrict, refreshSnowDay, getSnowDay,
} from '../src/snow-day.js';
import { snowDaySection } from '../src/reader/weather.js';

const TZ = 'America/New_York';
// Wed, Jan. 6, 2027, 3 PM in Boston (20:00 UTC).
const NOW = Date.parse('2027-01-06T20:00:00Z');

// NWS gridpoint layers: values with ISO 8601 "start/duration" times, snow and ice in mm, temperatures in °C.
const hourly = (fromIso, hours, value) => Array.from({ length: hours }, (_, i) => ({
  validTime: `${new Date(Date.parse(fromIso) + i * 3600000).toISOString().replace('.000Z', '+00:00')}/PT1H`, value,
}));
function grid({ snowIn = 1, chillC = -8, iceMm = 0 } = {}) {
  return {
    updateTime: '2027-01-06T19:12:00+00:00',
    snowfallAmount: { uom: 'wmoUnit:mm', values: [
      { validTime: '2027-01-06T12:00:00+00:00/PT19H', value: 0 },
      // 2 AM to 10 AM Thursday in Boston (07:00 to 15:00 UTC).
      ...hourly('2027-01-07T07:00:00Z', 8, snowIn * 25.4),
      { validTime: '2027-01-07T15:00:00+00:00/P1DT9H', value: 0 },
    ] },
    iceAccumulation: { uom: 'wmoUnit:mm', values: [{ validTime: '2027-01-06T12:00:00+00:00/P2DT12H', value: iceMm }] },
    windChill: { uom: 'wmoUnit:degC', values: [{ validTime: '2027-01-06T12:00:00+00:00/P2DT12H', value: chillC }] },
    temperature: { uom: 'wmoUnit:degC', values: [{ validTime: '2027-01-06T12:00:00+00:00/P2DT12H', value: -3 }] },
  };
}

function fakeDb() {
  const rows = new Map();
  return {
    rows,
    prepare: (sql) => ({
      all: async () => ({ results: [...rows].filter(([k]) => k.startsWith('snowday:')).map(([key, data]) => ({ key, data })) }),
      bind: (...args) => ({ run: async () => { if (/INSERT INTO weather_cache/.test(sql)) rows.set(args[0], args[1]); return {}; } }),
    }),
  };
}

test('local Boston times convert to UTC, including around daylight saving', () => {
  assert.equal(new Date(localTime('2027-01-07', 9)).toISOString(), '2027-01-07T14:00:00.000Z');
  assert.equal(new Date(localTime('2027-03-15', 9)).toISOString(), '2027-03-15T13:00:00.000Z');
  assert.equal(new Date(localTime('2027-03-14', 4)).toISOString(), '2027-03-14T08:00:00.000Z');
});

test('school mornings skip weekends, vacations and mornings that have passed', () => {
  assert.deepEqual(schoolMornings(NOW), ['2027-01-07', '2027-01-08']);
  // Friday afternoon: the weekend is skipped; Monday and Tuesday are within five days.
  assert.deepEqual(schoolMornings(Date.parse('2027-01-08T20:00:00Z')), ['2027-01-11', '2027-01-12']);
  // Martin Luther King Jr. Day is skipped.
  assert.deepEqual(schoolMornings(Date.parse('2027-01-15T20:00:00Z')), ['2027-01-19', '2027-01-20']);
  // Thursday at 8 AM: Thursday has passed.
  assert.deepEqual(schoolMornings(Date.parse('2027-01-07T13:00:00Z')), ['2027-01-08', '2027-01-11']);
  // Winter break: nothing in the next five days until the evening of Dec. 30.
  const dec30 = Date.parse('2026-12-30T04:00:00Z');
  assert.deepEqual(schoolMornings(dec30), []);
  assert.equal(nextSchoolDay(dec30), '2027-01-04');
  assert.deepEqual(schoolMornings(Date.parse('2026-12-30T15:00:00Z')), ['2027-01-04']);
  assert.ok(isNoSchool('2027-01-18') && isNoSchool('2027-02-17') && !isNoSchool('2027-02-22'));
  assert.ok(inSeason(new Date('2027-01-06T12:00:00Z')) && !inSeason(new Date('2027-07-06T12:00:00Z')));
});

test('NWS durations and units: hours, days, mm to inches, °C to °F', () => {
  assert.deepEqual(parseValidTime('2027-01-07T07:00:00+00:00/PT6H'), [Date.parse('2027-01-07T07:00:00Z'), Date.parse('2027-01-07T13:00:00Z')]);
  assert.equal(parseValidTime('2027-01-07T07:00:00+00:00/P1DT9H')[1] - Date.parse('2027-01-07T07:00:00Z'), 33 * 3600000);
  assert.equal(parseValidTime('bad'), null);
  const snow = series({ uom: 'wmoUnit:mm', values: [{ validTime: '2027-01-07T07:00:00+00:00/PT6H', value: 152.4 }, { validTime: 'x/PT1H', value: 3 }, { validTime: '2027-01-07T13:00:00+00:00/PT1H', value: null }] }, 'amount');
  assert.equal(snow.length, 1);
  assert.ok(Math.abs(snow[0].value - 6) < 1e-9);
  // Half of a six-hour block falls in a three-hour window.
  assert.ok(Math.abs(amountBetween(snow, Date.parse('2027-01-07T10:00:00Z'), Date.parse('2027-01-07T20:00:00Z')) - 3) < 1e-9);
  assert.ok(Math.abs(series({ uom: 'wmoUnit:degC', values: [{ validTime: '2027-01-07T07:00:00+00:00/PT1H', value: -10 }] }, 'temp')[0].value - 14) < 1e-9);
});

test('odds rise with snow, morning timing, ice and bitter cold, and stay between 1 and 95', () => {
  assert.equal(scoreMorning({}), 1);
  assert.ok(scoreMorning({ snow: 2 }) < scoreMorning({ snow: 6 }));
  assert.ok(scoreMorning({ snow: 4, morningSnow: 2 }) > scoreMorning({ snow: 4 }));
  assert.ok(scoreMorning({ snow: 4, snowEndsBy8pm: true }) < scoreMorning({ snow: 4 }));
  assert.equal(scoreMorning({ snow: 0.2, ice: 0.3 }), 47);
  assert.equal(scoreMorning({ windChill: -30 }), 45);
  assert.equal(scoreMorning({ snow: 30, morningSnow: 10, ice: 1 }), 95);
  assert.deepEqual([5, 15, 35, 55, 80].map(oddsLabel), ['Very unlikely', 'Unlikely', 'Possible', 'Likely', 'Very likely']);
});

test('a morning forecast counts snow from 3 PM the day before to 9 AM', () => {
  const thu = morningForecast(grid(), '2027-01-07');
  // 2 AM to 9 AM = 7 hours at 1 in.; 4 to 9 AM = 5 in.
  assert.deepEqual([thu.snow, thu.morningSnow, thu.odds, thu.complete], [7, 5, 71, true]);
  assert.equal(thu.windChillF, 18);
  assert.equal(thu.snowFrom, '2027-01-07T07:00:00.000Z');
  assert.equal(thu.snowTo, '2027-01-07T15:00:00.000Z', 'shows when the storm ends, past 9 AM');
  // Friday: the snow ended Thursday at 10 AM, before Friday's window opens.
  const fri = morningForecast(grid(), '2027-01-08');
  assert.deepEqual([fri.snow, fri.odds], [0, 1]);
  // A window the forecast does not reach yet is marked incomplete.
  assert.equal(morningForecast(grid(), '2027-01-12').complete, false);
  assert.match(snowDaySection({ days: ['2027-01-12'], nextSchoolDay: '2027-01-12', ready: true, newest: null, rows: [{ name: 'Hopkinton', mornings: [morningForecast(grid(), '2027-01-12')] }] }, TZ), /Too early/);
});

test('fetchDistrict looks up the NWS grid once and keeps it', async () => {
  const calls = [];
  const fetcher = async (url) => {
    calls.push(url);
    if (url.includes('/points/')) return { properties: { forecastGridData: 'https://api.weather.gov/gridpoints/BOX/61,84' } };
    return { properties: grid() };
  };
  const d = DISTRICTS[0];
  const first = await fetchDistrict(d, null, fetcher, NOW);
  assert.deepEqual(calls, ['https://api.weather.gov/points/42.2287,-71.5226', 'https://api.weather.gov/gridpoints/BOX/61,84']);
  assert.deepEqual(first.mornings.map((m) => [m.day, m.odds]), [['2027-01-07', 71], ['2027-01-08', 1]]);
  await fetchDistrict(d, first, fetcher, NOW);
  assert.equal(calls.length, 3, 'second fetch skips the grid lookup');
  await assert.rejects(fetchDistrict(d, null, async () => ({ properties: { forecastGridData: 'https://evil.example/x' } }), NOW));
});

test('refreshSnowDay does a few districts per run, oldest first, and skips breaks and summer', async () => {
  const db = fakeDb();
  let n = 0;
  const fetcher = async (url) => {
    n += 1;
    if (url.includes('/points/')) return { properties: { forecastGridData: `https://api.weather.gov/gridpoints/BOX/${n},1` } };
    if (url.endsWith('/gridpoints/BOX/3,1')) throw new Error('NWS 500');
    return { properties: grid() };
  };
  const r1 = await refreshSnowDay(db, { fetcher, now: NOW });
  assert.equal(r1.refreshed.length + r1.failed.length, FETCH_PER_RUN);
  assert.equal(r1.failed.length, 1);
  const r2 = await refreshSnowDay(db, { fetcher, now: NOW + 60000 });
  assert.ok(r2.refreshed.every((s) => !r1.refreshed.includes(s)), 'districts never fetched go first');
  // All 20 done after enough runs; then nothing is due until 30 minutes pass.
  for (let i = 0; i < 10; i += 1) await refreshSnowDay(db, { fetcher, now: NOW + 120000 + i * 1000 });
  assert.equal(db.rows.size, DISTRICTS.length);
  assert.deepEqual((await refreshSnowDay(db, { fetcher, now: NOW + 200000 })).refreshed, []);
  assert.equal((await refreshSnowDay(db, { fetcher, now: NOW + 40 * 60000 })).refreshed.length, FETCH_PER_RUN);
  assert.equal((await refreshSnowDay(fakeDb(), { fetcher, now: Date.parse('2026-12-30T04:00:00Z') })).skipped, 'no school mornings ahead');
  assert.equal((await refreshSnowDay(fakeDb(), { fetcher, now: Date.parse('2027-07-07T15:00:00Z') })).skipped, 'out of season');
});

test('the weather page section: highest odds first, help text, not-official note, and safe text', async () => {
  const db = fakeDb();
  const fetcher = async (url) => (url.includes('/points/') ? { properties: { forecastGridData: 'https://api.weather.gov/gridpoints/BOX/1,1' } } : { properties: grid() });
  await refreshSnowDay(db, { fetcher, now: NOW });
  // One district with heavier snow.
  const heavy = await fetchDistrict(DISTRICTS[5], null, async (url) => (url.includes('/points/') ? { properties: { forecastGridData: 'https://api.weather.gov/gridpoints/BOX/2,2' } } : { properties: grid({ snowIn: 2 }) }), NOW);
  db.rows.set(`snowday:${DISTRICTS[5].slug}`, JSON.stringify(heavy));
  const sd = await getSnowDay({ DB: db }, NOW + 60000);
  assert.deepEqual(sd.days, ['2027-01-07', '2027-01-08']);
  assert.equal(sd.rows[0].slug, DISTRICTS[5].slug);
  const html = snowDaySection(sd, TZ);
  for (const re of [/id="snow-day"/, /Thu, Jan 7/, /Fri, Jan 8/, /Not an official notice/, /How we work out the odds/, /school-closings/, /2:00 AM to 10:00 AM/, /sd-high/]) assert.match(html, re);
  assert.match(html, /<th scope="row">Hopkinton<\/th><td class="sd-cell sd-high"><strong>71%<\/strong> <span class="sd-label">Very likely<\/span><span class="sd-note">7 in\. of snow/);
  assert.match(html, /<th scope="row">Holliston<\/th><td class="sd-cell sd-high"><strong>95%<\/strong>/);
  // Every district is listed; the 16 not fetched yet show a dash for both mornings.
  assert.equal((html.match(/<th scope="row">/g) || []).length, DISTRICTS.length);
  assert.equal((html.match(/not available yet/g) || []).length, 32);
  assert.ok(!html.includes('<script'));
});

test('section messages: winter break, waiting for data, and no section without data', async () => {
  const dec30 = Date.parse('2026-12-30T04:00:00Z');
  const brk = await getSnowDay({ DB: fakeDb() }, dec30);
  assert.match(snowDaySection(brk, TZ), /next school day, Monday, January 4, show here from five days before/);
  const waiting = await getSnowDay({ DB: fakeDb() }, NOW);
  assert.match(snowDaySection(waiting, TZ), /being worked out/);
  assert.equal(snowDaySection(null, TZ), '');
});

test('before any odds are in, 6 districts show and the rest wait behind a button', () => {
  const rows = DISTRICTS.map((d) => ({ slug: d.slug, name: d.name, mornings: [null] }));
  const html = snowDaySection({ days: ['2027-01-04'], nextSchoolDay: '2027-01-04', ready: true, newest: null, rows }, TZ);
  const [before, after] = html.split('<details class="sd-all">');
  assert.equal((before.match(/<th scope="row">/g) || []).length, 6);
  assert.match(after, /<summary>Show 14 more districts<\/summary>/);
  assert.equal((after.match(/<th scope="row">/g) || []).length, 14);
  assert.ok(!/<details class="sd-all" open/.test(html));
});
