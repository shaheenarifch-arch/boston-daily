import { test } from 'node:test';
import assert from 'node:assert/strict';
import { normalizeObservation, normalizeForecast, normalizeAlerts, bostonAlerts, parseDiscussion, fetchWeather, refreshWeather, groupAlerts, nextPrecip, BOSTON } from '../src/weather.js';
import { weatherBox, alertStrip, alertCard, radarSection } from '../src/reader/weather.js';
import { iconFor, isDaylight, weatherIcon } from '../src/reader/weather-icons.js';

// Shapes copied from live api.weather.gov responses on Dec. 21, 2026.
const future = (h) => new Date(Date.now() + h * 3600000).toISOString();
const OBS = { properties: { timestamp: '2026-12-22T01:20:00+00:00', textDescription: 'Clear', temperature: { value: 5 }, windSpeed: { value: 20.376 }, windGust: { value: 29.628 }, windDirection: { value: 250 }, relativeHumidity: { value: 56.2 }, windChill: { value: 1.04 }, heatIndex: { value: null } } };
const period = (n, name, isDaytime, t, pop, short) => ({ number: n, name, startTime: future(n * 12), endTime: future(n * 12 + 12), isDaytime, temperature: t, temperatureUnit: 'F', probabilityOfPrecipitation: { unitCode: 'wmoUnit:percent', value: pop }, windSpeed: '12 to 15 mph', windDirection: 'W', shortForecast: short, detailedForecast: `${short}, near ${t}.` });
const FORECAST = { properties: { updateTime: '2026-12-21T23:27:46+00:00', periods: [
  period(1, 'Tonight', false, 32, 6, 'Mostly Clear'), period(2, 'Tuesday', true, 41, null, 'Sunny'), period(3, 'Tuesday Night', false, 30, null, 'Clear'),
  period(4, 'Wednesday', true, 44, 10, 'Partly Sunny'), period(5, 'Wednesday Night', false, 45, 70, 'Rain Likely'), period(6, 'Thursday', true, 61, 100, 'Rain'),
  period(7, 'Thursday Night', false, 50, 100, 'Rain'), period(8, 'Christmas Day', true, 48, 60, 'Rain Showers Likely'),
] } };
const alert = (event, areaDesc, UGC, extra = {}) => ({ properties: { id: `urn:${event}:${areaDesc}`, status: 'Actual', messageType: 'Alert', event, severity: 'Severe', areaDesc, geocode: { UGC }, onset: future(28), ends: future(58), headline: `${event} issued`, description: 'Heavy rain may cause flooding.\n\nRivers may rise.', instruction: 'Do not drive through flooded roads.', senderName: 'NWS Boston/Norton MA', ...extra } });
const ALERTS = { features: [
  alert('Wind Advisory', 'Berkshire', ['MAZ001']),
  alert('Flood Watch', 'Western Norfolk; Southeast Middlesex; Suffolk; Eastern Norfolk', ['MAZ013', 'MAZ014', 'MAZ015', 'MAZ016']),
  alert('Flood Watch', 'Western Norfolk; Southeast Middlesex; Suffolk; Eastern Norfolk', ['MAZ013', 'MAZ014', 'MAZ015', 'MAZ016'], { messageType: 'Update' }),
  alert('High Wind Warning', 'Barnstable; Dukes; Nantucket', ['MAZ022', 'MAZ023', 'MAZ024']),
  alert('Test Message', 'Suffolk', ['MAZ015'], { status: 'Test' }),
  alert('Old Warning', 'Suffolk', ['MAZ015'], { ends: '2020-01-01T00:00:00Z' }),
] };
const hourP = (h, t, wind, pop, short) => ({ startTime: future(h), endTime: future(h + 1), isDaytime: true, temperature: t, temperatureUnit: 'F', probabilityOfPrecipitation: { value: pop }, windSpeed: wind, windDirection: 'NW', shortForecast: short });
const HOURLY = { properties: { periods: [hourP(0, 31, '10 mph', 20, 'Cloudy'), hourP(1, 30, '10 to 15 mph', 40, 'Chance Light Snow'), hourP(2, 29, '12 mph', 60, 'Light Snow')] } };
const AFD = `\n000\nFXUS61 KBOX 220004\nAFDBOX\n\nArea Forecast Discussion\nNational Weather Service Boston/Norton MA\n704 PM EST Mon Dec 21 2026\n\n.WHAT HAS CHANGED...\n\nFlood Watch issued for all of Rhode Island and eastern Massachusetts \nstarting predawn Thursday through Christmas morning.\n\n  \n\n.KEY MESSAGES...\n\n- A rather quiet stretch of weather through Wednesday with\n  seasonable temperatures. Gusty northwest winds and a few lake\n  effect snow showers across northwestern MA this afternoon and\n  evening.\n\n- Growing confidence that southern New England could see heavy\n  rain, strong winds, and possibly river and coastal flooding\n  impacts from a storm moving through the Great Lakes around\n  Christmas Day.\n\n- Becoming drier and cooler Christmas Day, but gusty winds  \n  linger in the wake of the cold front.\n\n&&\n\n.DISCUSSION...\nLong technical text.\n`;

test('observation converts to Fahrenheit, mph and a compass direction', () => {
  const o = normalizeObservation(OBS);
  assert.deepEqual([o.tempF, o.feelsF, o.windMph, o.gustMph, o.windDir, o.humidity, o.text], [41, 34, 13, 18, 'WSW', 56, 'Clear']);
  assert.equal(normalizeObservation({ properties: { temperature: { value: null } } }), null);
});

test('forecast keeps up to 14 periods with rain chance and wind', () => {
  const f = normalizeForecast(FORECAST);
  assert.equal(f.periods.length, 8);
  assert.deepEqual([f.periods[0].name, f.periods[0].tempF, f.periods[0].pop, f.periods[0].wind], ['Tonight', 32, 6, 'W 12 to 15 mph']);
  assert.equal(normalizeForecast({ properties: { periods: [] } }), null);
});

test('alerts: Boston first, then warnings before watches; updates, tests and ended alerts dropped', () => {
  const a = normalizeAlerts(ALERTS);
  assert.deepEqual(a.map((x) => x.event), ['Flood Watch', 'High Wind Warning', 'Wind Advisory']);
  assert.equal(a[0].boston, true);
  assert.deepEqual(bostonAlerts(a).map((x) => x.event), ['Flood Watch']);
  assert.deepEqual(bostonAlerts(normalizeAlerts({ features: [alert('Wind Advisory', 'Suffolk', ['MAZ015'])] })), [], 'advisories never make the red strip');
});

test('forecast discussion: what has changed and the key messages, unwrapped', () => {
  const d = parseDiscussion(AFD, '2026-12-22T00:04:00+00:00');
  assert.match(d.changed, /^Flood Watch issued for all of Rhode Island and eastern Massachusetts starting predawn Thursday/);
  assert.equal(d.keyMessages.length, 3);
  assert.match(d.keyMessages[1], /^Growing confidence that southern New England could see heavy rain, strong winds/);
  assert.ok(!d.keyMessages.some((m) => /\n|Long technical/.test(m)));
  assert.equal(parseDiscussion(''), null);
  assert.equal(parseDiscussion('.SYNOPSIS...\nHigh pressure builds\nin.\n\n&&').synopsis, 'High pressure builds in.');
});

test('fetchWeather uses the NWS endpoints and keeps the last good copy when a call fails', async () => {
  const calls = [];
  const ok = async (url) => {
    calls.push(url);
    if (url === BOSTON.forecast) return FORECAST;
    if (url === BOSTON.observation) return OBS;
    if (url === BOSTON.alerts) return ALERTS;
    if (url === BOSTON.discussions) return { '@graph': [{ '@id': 'https://api.weather.gov/products/abc', issuanceTime: '2026-12-22T00:04:00+00:00' }] };
    if (url === BOSTON.hourly) return HOURLY;
    if (url.endsWith('/products/abc')) return { productText: AFD, issuanceTime: '2026-12-22T00:04:00+00:00' };
    throw new Error(url);
  };
  const w = await fetchWeather(null, ok);
  assert.equal(calls.length, 6);
  assert.equal(w.hourly.length, 3);
  assert.deepEqual([w.hourly[1].tempF, w.hourly[1].windMph, w.hourly[1].pop], [30, 15, 40]);
  assert.equal(w.current.tempF, 41);
  assert.equal(w.alerts.length, 3);
  assert.equal(w.discussion.keyMessages.length, 3);
  const down = async () => { throw new Error('NWS down'); };
  const kept = await fetchWeather(w, down);
  assert.deepEqual([kept.current.tempF, kept.forecast.periods.length, kept.alerts.length, kept.discussion.keyMessages.length, kept.hourly.length], [41, 8, 3, 3, 3]);
});

test('refreshWeather stores once and skips a fresh cache', async () => {
  let stored = null;
  const db = { prepare: (sql) => ({ bind: (...args) => ({
    first: async () => (stored ? { data: stored, fetched_at: '' } : null),
    run: async () => { if (/INSERT INTO weather_cache/.test(sql)) stored = args[1]; return {}; },
  }) }) };
  let n = 0;
  const fetcher = async (url) => { n += 1; if (url === BOSTON.forecast) return FORECAST; if (url === BOSTON.alerts) return ALERTS; throw new Error('x'); };
  await refreshWeather(db, { fetcher });
  assert.ok(stored);
  const before = n;
  await refreshWeather(db, { fetcher });
  assert.equal(n, before, 'fresh cache: no NWS calls');
});

test('home box shows now, the next days, the Boston alert strip and help links', () => {
  const w = { fetchedAt: '2026-12-22T01:30:00.000Z', current: normalizeObservation(OBS), forecast: normalizeForecast(FORECAST), alerts: normalizeAlerts(ALERTS) };
  const box = weatherBox(w, 'America/New_York');
  assert.match(box, /Boston weather/);
  assert.match(box, /41°/);
  assert.match(box, /Flood Watch<\/strong> for Boston/);
  assert.match(box, /href="\/weather"/);
  assert.match(box, /National Weather Service/);
  assert.ok(!/High Wind Warning/.test(box), 'Cape alerts are not shown as Boston alerts');
  assert.equal(alertStrip({ alerts: [] }, 'America/New_York'), '');
  assert.equal(weatherBox(null, 'America/New_York'), '');
  const evil = { ...w, current: { ...w.current, text: '<script>x</script>' } };
  assert.ok(!weatherBox(evil, 'America/New_York').includes('<script>x'));
});

test('alerts list only Massachusetts areas and group repeats of the same alert', () => {
  const a = normalizeAlerts({ features: [
    alert('Flood Watch', 'Northern Litchfield; Northern Berkshire; Western Ulster', ['CTZ001', 'MAZ001', 'NYZ057'], { ends: future(55) }),
    alert('Flood Watch', 'Suffolk; Newport', ['MAZ015', 'RIZ007']),
    alert('High Wind Watch', 'Barnstable; Block Island', ['MAZ022', 'RIZ008']),
  ] });
  assert.deepEqual(a.map((x) => x.areas), [['Suffolk'], ['Northern Berkshire'], ['Barnstable']]);
  const g = groupAlerts(a);
  assert.deepEqual(g.map((x) => [x.event, x.parts.length, x.boston]), [['Flood Watch', 2, true], ['High Wind Watch', 1, false]]);
  const card = alertCard(g[0], 'America/New_York');
  assert.equal(card.match(/<h3>/g).length, 1);
  assert.match(card, /Boston area: from/);
  assert.match(card, /Also covers parts of nearby states/);
  assert.ok(!/Litchfield|Ulster|Newport/.test(card));
  assert.ok(card.indexOf('Suffolk') < card.indexOf('Northern Berkshire'));
  // If areas and codes do not line up, show every area rather than hide one.
  assert.deepEqual(normalizeAlerts({ features: [alert('Flood Watch', 'Suffolk; Newport', ['MAZ015'])] })[0].areas, ['Suffolk', 'Newport']);
});

test('radar section: next chance of rain, controls, legend and a fallback picture', () => {
  const f = normalizeForecast(FORECAST);
  assert.equal(nextPrecip(f).name, 'Wednesday Night');
  assert.equal(nextPrecip({ periods: [] }), null);
  const html = radarSection({ forecast: f }, 'America/New_York');
  for (const re of [/Wednesday Night, 70%/, /class="wx-play"/, /type="range"/, /Freezing rain/, /\/js\/radar\.js/, /KBOX_loop\.gif/, /<noscript>/]) assert.match(html, re);
  assert.match(radarSection(null, 'America/New_York'), /wx-map/);
});

test('home box: days ahead pair each high with the next night\'s low, and skip the two periods in the panel', () => {
  const w = { current: null, forecast: normalizeForecast(FORECAST), alerts: [] };
  const days = weatherBox(w, 'America/New_York').split('class="wx-days"')[1];
  assert.equal(days.match(/<li>/g).length, 3);
  assert.match(days, /High <\/span>61°<\/strong> <span><span class="sr">Low <\/span>50°/);
  assert.equal(days.match(/>Low </g).length, 2, 'the last day has no night yet, so no low');
  const fromToday = { ...w, forecast: { periods: w.forecast.periods.slice(1) } };
  assert.equal(weatherBox(fromToday, 'America/New_York').split('class="wx-days"')[1].match(/<li>/g).length, 3);
  assert.match(weatherBox({ ...w, forecast: null, current: normalizeObservation(OBS) }, 'America/New_York'), /41°/);
});

test('weather icons match the NWS wording, day and night', () => {
  const cases = { Sunny: 'sun', 'Mostly Sunny': 'partly-day', 'Mostly Cloudy': 'cloud', 'Heavy Rain': 'heavy', 'Chance Rain Showers': 'rain', 'Snow Showers Likely': 'snow', 'Rain And Snow': 'mix', 'Freezing Rain': 'mix', 'Showers And Thunderstorms': 'storm', 'Patchy Fog': 'fog', 'Freezing Fog': 'fog', Windy: 'wind', '': 'cloud' };
  for (const [text, icon] of Object.entries(cases)) assert.equal(iconFor(text), icon, text);
  assert.equal(iconFor('Clear', false), 'moon');
  assert.equal(iconFor('Mostly Clear', false), 'partly-night');
  assert.match(weatherIcon('Rain'), /aria-hidden="true"/);
  // Shape colors (.wi-rain, .wi-snow) must not land on the whole icon.
  assert.match(weatherIcon('Rain'), /<svg class="wi" data-icon="rain"/);
  // Boston sunrise is about 7:10 a.m. and sunset about 4:16 p.m. on Dec. 22.
  assert.deepEqual(['07:00', '07:20', '16:05', '16:30'].map((t) => isDaylight(new Date(`2026-12-22T${t}:00-05:00`))), [false, true, true, false]);
});
