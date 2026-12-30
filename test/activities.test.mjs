import { test } from 'node:test';
import assert from 'node:assert/strict';
import { SCORERS, SPORTS, PHOTOS, PLACES, bestWindow, gameDay, feelsLike, scoreLabel, refreshActivities, getActivityForecasts } from '../src/activities.js';
import { heroSection, hourlySection, weekSection, gameDaySection } from '../src/reader/weather.js';

const TZ = 'America/New_York';
// Wed, Jan. 6, 2027, 9 AM in Boston (14:00 UTC).
const NOW = Date.parse('2027-01-06T14:00:00Z');
const hourAt = (utcIso, tempF, windMph, pop, short = 'Sunny') => ({ start: utcIso, isDaytime: true, tempF, windMph, windDir: 'W', pop, short });
// 9 AM to 9 PM Boston time, warming to 46° at 1-2 PM, windy late.
const DAY = Array.from({ length: 13 }, (_, i) => {
  const t = [30, 33, 37, 39, 45, 46, 44, 40, 36, 33, 31, 30, 29][i];
  return hourAt(new Date(Date.parse('2027-01-06T14:00:00Z') + i * 3600000).toISOString(), t, i > 8 ? 22 : 8, i === 10 ? 40 : 0);
});

test('each sport scores an hour from 0 to 10, and snow stops golf and cycling', () => {
  for (const s of SPORTS) {
    const v = SCORERS[s.key](hourAt('2027-07-01T16:00:00Z', 65, 5, 0));
    assert.ok(v >= 0 && v <= 10, s.key);
  }
  assert.equal(SCORERS.golf(hourAt('x', 70, 5, 0)), 10);
  assert.equal(SCORERS.golf(hourAt('x', 34, 5, 50, 'Snow Likely')), 0);
  assert.equal(SCORERS.cycling(hourAt('x', 34, 5, 50, 'Light Snow')), 0);
  assert.ok(SCORERS.skiing(hourAt('x', 25, 5, 50, 'Snow')) > SCORERS.skiing(hourAt('x', 45, 5, 60, 'Rain')));
  assert.ok(SCORERS.stadium(hourAt('x', 20, 20, 0)) < SCORERS.stadium(hourAt('x', 55, 5, 0)));
  assert.equal(feelsLike(20, 20), 4);
  assert.equal(feelsLike(60, 20), 60);
  assert.deepEqual([9, 7, 5, 1].map(scoreLabel), ['Great', 'Good', 'Fair', 'Poor']);
});

test('best window: the best two hours today, inside the sport\'s hours', () => {
  const golf = SPORTS.find((s) => s.key === 'golf');
  const r = bestWindow(golf, DAY, NOW, TZ);
  assert.equal(r.when, 'Today');
  assert.equal(r.best, '1 PM to 3 PM');
  assert.equal(r.tempF, 45);
  assert.equal(r.score, 6);
  // After 6 PM golf hours are over: tomorrow's window is used.
  const tomorrow = DAY.map((h) => ({ ...h, start: new Date(Date.parse(h.start) + 86400000).toISOString() }));
  const evening = bestWindow(golf, [...DAY, ...tomorrow], Date.parse('2027-01-06T23:30:00Z'), TZ);
  assert.equal(evening.when, 'Tomorrow');
  assert.equal(bestWindow(golf, [], NOW, TZ), null);
});

test('game day cards follow the season and carry a real photo with credit', () => {
  const winter = gameDay({ boston: DAY, metrowest: DAY, wachusett: DAY, foxborough: DAY }, NOW, TZ).map((c) => c.key);
  assert.deepEqual(winter, ['golf', 'running', 'skiing', 'skating', 'cycling', 'stadium']);
  const summer = gameDay({}, Date.parse('2027-07-06T14:00:00Z'), TZ).map((c) => c.key);
  assert.deepEqual(summer, ['golf', 'running', 'cycling']);
  for (const p of Object.values(PHOTOS)) {
    assert.match(p.src, /^https:\/\/upload\.wikimedia\.org\/wikipedia\/commons\/thumb\/[0-9a-f]\/[0-9a-f]{2}\/[^/]+\/960px-[^/]+$/);
    assert.ok(p.credit && p.license && p.licenseUrl.startsWith('https://creativecommons.org/') && p.alt.length > 10);
  }
  const html = gameDaySection(gameDay({ metrowest: DAY }, NOW, TZ));
  assert.match(html, /Game day weather/);
  assert.match(html, /<strong>6<\/strong>\/10 <span>Good<\/span>/);
  assert.match(html, /Best: 1 PM to 3 PM today/);
  assert.match(html, /Forecast loading/, 'places without data say so');
  assert.match(html, /S Yao<\/a> \(<a href="https:\/\/creativecommons\.org\/licenses\/by-sa\/3\.0\/"/);
  assert.equal((html.match(/<img /g) || []).length, 6);
});

test('refreshActivities fetches one place per run, looks up its grid once and keeps old data on failure', async () => {
  const rows = new Map();
  const db = { prepare: (sql) => ({
    all: async () => ({ results: [...rows].map(([key, data]) => ({ key, data })) }),
    bind: (...a) => ({ run: async () => { rows.set(a[0], a[1]); return {}; } }),
  }) };
  const calls = [];
  const hourly = { properties: { periods: [{ startTime: '2027-01-06T14:00:00+00:00', isDaytime: true, temperature: 30, temperatureUnit: 'F', probabilityOfPrecipitation: { value: 0 }, windSpeed: '5 mph', windDirection: 'W', shortForecast: 'Sunny' }] } };
  const fetcher = async (url) => {
    calls.push(url);
    if (url.includes('/points/')) return { properties: { forecastHourly: 'https://api.weather.gov/gridpoints/BOX/10,20/forecast/hourly' } };
    return hourly;
  };
  for (let i = 0; i < PLACES.length; i += 1) assert.ok((await refreshActivities(db, { fetcher, now: NOW + i })).refreshed);
  assert.equal(rows.size, PLACES.length);
  assert.equal(calls.length, PLACES.length * 2);
  assert.equal((await refreshActivities(db, { fetcher, now: NOW + 60000 })).refreshed, null, 'nothing due');
  await refreshActivities(db, { fetcher, now: NOW + 40 * 60000 });
  assert.equal(calls.length, PLACES.length * 2 + 1, 'grid lookup kept');
  const bad = await refreshActivities(db, { fetcher: async () => { throw new Error('down'); }, now: NOW + 80 * 60000 });
  assert.ok(bad.failed);
  const f = await getActivityForecasts({ DB: db }, [1], NOW + 81 * 60000);
  assert.deepEqual(Object.keys(f), ['boston', 'metrowest', 'wachusett', 'foxborough']);
  assert.ok(f.metrowest.length === 1 && f.boston[0] === 1);
  const evil = await refreshActivities({ prepare: () => ({ all: async () => ({ results: [] }), bind: () => ({ run: async () => ({}) }) }) },
    { fetcher: async () => ({ properties: { forecastHourly: 'https://evil.example/x' } }), now: NOW });
  assert.ok(evil.failed, 'only NWS grid addresses are used');
});

test('page parts: hero, hour strip and week tiles from the forecast, safe text', () => {
  const w = {
    fetchedAt: '2027-01-06T13:50:00Z',
    current: { tempF: 28, feelsF: 19, text: 'Light Snow', windMph: 12, windDir: 'NE', humidity: 80 },
    forecast: { periods: [
      { name: 'Today', start: '2027-01-06T12:00:00-05:00', isDaytime: true, tempF: 31, pop: 80, short: 'Snow', detail: 'Snow, mainly before 1pm. High near 31.' },
      { name: 'Tonight', start: '2027-01-06T18:00:00-05:00', isDaytime: false, tempF: 22, pop: 20, short: 'Mostly Cloudy', detail: 'Mostly cloudy.' },
      { name: 'Thursday', start: '2027-01-07T06:00:00-05:00', isDaytime: true, tempF: 35, pop: 0, short: 'Sunny', detail: 'Sunny.' },
    ] },
    hourly: DAY,
    alerts: [{ id: 'a', event: 'Winter Weather Advisory', kind: 'advisory', boston: true, areas: ['Suffolk'], onset: null, ends: '2027-01-06T20:00:00Z' },
      { id: 'b', event: 'Winter Storm Warning', kind: 'warning', boston: true, areas: ['Suffolk'], onset: null, ends: '2027-01-07T12:00:00Z' }],
  };
  const hero = heroSection(w, TZ, { snowTop: 61 });
  for (const re of [/28°/, /Light Snow/, /Feels like/, /19°/, /NE 12 mph/, /31° \/ 22°/, /Winter Storm Warning/, /Snow day odds up to 61%/, /Snow, mainly before 1pm\./, /Frog_Pond/, /Daderot/]) assert.match(hero, re);
  assert.ok(!/Winter Weather Advisory/.test(hero), 'only warnings and watches become pills');
  const night = heroSection({ ...w, current: { ...w.current, text: 'Clear' }, forecast: { periods: w.forecast.periods.slice(1) } }, TZ);
  assert.match(night, /zakim-bridge-night\.jpg/);
  assert.match(night, /Shaheen Arif, Boston Daily/);
  const hours = hourlySection(w, TZ, NOW);
  assert.equal((hours.match(/<li/g) || []).length, 12);
  assert.match(hours, />Now</);
  const week = weekSection(w, TZ);
  assert.match(week, /Today<\/span>/);
  assert.match(week, /High <\/span>31°<\/strong> <span><span class="sr">Low <\/span>22°/);
  assert.equal(hourlySection({ hourly: [] }, TZ), '');
  const evil = heroSection({ ...w, current: { ...w.current, text: '<script>x</script>' } }, TZ);
  assert.ok(!evil.includes('<script>x'));
});
