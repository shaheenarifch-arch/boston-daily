// "Game day weather" on the /weather page: a score out of 10 and the best time today for outdoor sports
// around Boston, from National Weather Service hour-by-hour forecasts (api.weather.gov, free, no key).
// API help: https://www.weather.gov/documentation/services-web-api
//
// Boston's hourly forecast comes with the main weather data (src/weather.js). The other places
// (MetroWest, Wachusett Mountain, Foxborough) have their own NWS grid, looked up once and kept, and are
// refreshed one place per five-minute run, about every 30 minutes each, in weather_cache ("activity:<place>").

import { normalizeHourly } from './weather.js';

const API = 'https://api.weather.gov';
const USER_AGENT = 'BostonDaily/1.0 (bostondaily.us; editor@bostondaily.us)';
const KEY_PREFIX = 'activity:';
const TZ = 'America/New_York';
export const REFRESH_MINUTES = 30;

export const PLACES = [
  { slug: 'metrowest', name: 'MetroWest', lat: 42.2287, lon: -71.5226 },
  { slug: 'wachusett', name: 'Wachusett Mountain', lat: 42.4889, lon: -71.8865 },
  { slug: 'foxborough', name: 'Foxborough', lat: 42.0909, lon: -71.2643 },
];

// Real photos, free licenses, from Wikimedia Commons. Credit lines show under the cards (the licenses ask for it).
const commons = (path, file, width = 960) => `https://upload.wikimedia.org/wikipedia/commons/thumb/${path}/${file}/${width}px-${file}`;
export const PHOTOS = {
  golf: { src: commons('1/1b', 'Cloudy_Golf_Day.JPG'), alt: 'Golfer walking down a green fairway at a Massachusetts golf course under gray clouds', credit: 'S Yao', license: 'CC BY-SA 3.0', licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0/', page: 'https://commons.wikimedia.org/wiki/File:Cloudy_Golf_Day.JPG' },
  running: { src: commons('8/81', 'Runners_starting_uphill_BM2026.agr.jpg'), alt: 'Runners heading up a hill in Newton during the 2026 Boston Marathon', credit: 'ArnoldReinhold', license: 'CC BY 4.0', licenseUrl: 'https://creativecommons.org/licenses/by/4.0/', page: 'https://commons.wikimedia.org/wiki/File:Runners_starting_uphill_BM2026.agr.jpg' },
  skiing: { src: commons('5/52', 'Wachusett_Mountain_in_winter.gk.jpg'), alt: 'Ski trails on Wachusett Mountain in winter', credit: 'Grendelkhan', license: 'CC BY-SA 3.0', licenseUrl: 'https://creativecommons.org/licenses/by-sa/3.0/', page: 'https://commons.wikimedia.org/wiki/File:Wachusett_Mountain_in_winter.gk.jpg' },
  cycling: { src: commons('2/2c', 'Minuteman_Bikeway_-_Arlington%2C_MA.jpg'), alt: 'The Minuteman Bikeway in Arlington under green trees', credit: 'Daderot', license: 'CC0', licenseUrl: 'https://creativecommons.org/publicdomain/zero/1.0/', page: 'https://commons.wikimedia.org/wiki/File:Minuteman_Bikeway_-_Arlington,_MA.jpg' },
  skating: { src: commons('6/6c', 'Boston_Common_Frog_Pond_-_IMG_8279.JPG'), alt: 'Skaters on the Frog Pond rink on Boston Common in the snow', credit: 'Daderot', license: 'CC0', licenseUrl: 'https://creativecommons.org/publicdomain/zero/1.0/', page: 'https://commons.wikimedia.org/wiki/File:Boston_Common_Frog_Pond_-_IMG_8279.JPG' },
  stadium: { src: commons('a/af', 'Gillette_Stadium_Foxborough.jpg'), alt: 'Gillette Stadium in Foxborough on a clear day', credit: 'Max P', license: 'CC BY 2.0', licenseUrl: 'https://creativecommons.org/licenses/by/2.0/', page: 'https://commons.wikimedia.org/wiki/File:Gillette_Stadium_Foxborough.jpg' },
};

const clamp = (n) => Math.max(0, Math.min(10, n));
const wet = (h) => /rain|shower|drizzle|thunder|storm|sleet|freezing/i.test(h.short);
const snowy = (h) => /snow|flurr|blizzard/i.test(h.short);
/** Wind chill (°F) by the NWS formula; the temperature itself when it is mild or calm. */
export const feelsLike = (t, w) => (t <= 50 && w >= 3 ? Math.round(35.74 + 0.6215 * t - 35.75 * w ** 0.16 + 0.4275 * t * w ** 0.16) : t);

// Each sport's score (0-10) for one forecast hour.
export const SCORERS = {
  golf(h) {
    let s = 10; const t = h.tempF; const w = h.windMph ?? 0;
    if (snowy(h)) return 0;
    s -= t < 40 ? 6 : t < 50 ? 4 : t < 60 ? 2 : t > 90 ? 3 : 0;
    s -= w > 20 ? 4 : w > 12 ? 2 : 0;
    s -= h.pop >= 60 || wet(h) ? 5 : h.pop >= 30 ? 2 : 0;
    return clamp(s);
  },
  running(h) {
    let s = 10; const t = h.tempF; const w = h.windMph ?? 0;
    s -= t < 20 ? 4 : t < 30 ? 2 : t > 80 ? 4 : t > 70 ? 2 : 0;
    s -= w > 20 ? 3 : w > 15 ? 1 : 0;
    s -= h.pop >= 60 ? 3 : h.pop >= 30 ? 1 : 0;
    if (t <= 33 && (snowy(h) || wet(h))) s -= 2; // slippery
    return clamp(s);
  },
  skiing(h) {
    let s = 10; const t = h.tempF; const w = h.windMph ?? 0;
    s -= t > 40 ? 4 : t > 34 ? 2 : t < 0 ? 3 : t < 10 ? 1 : 0;
    s -= w > 25 ? 4 : w > 15 ? 2 : 0;
    if (wet(h) && !snowy(h)) s -= 5;
    return clamp(s);
  },
  cycling(h) {
    let s = 10; const t = h.tempF; const w = h.windMph ?? 0;
    if (snowy(h)) return 0;
    s -= t < 32 ? 5 : t < 45 ? 3 : t < 55 ? 1 : t > 90 ? 3 : 0;
    s -= w > 20 ? 4 : w > 12 ? 2 : 0;
    s -= h.pop >= 50 || wet(h) ? 5 : h.pop >= 25 ? 2 : 0;
    return clamp(s);
  },
  skating(h) {
    let s = 10; const t = h.tempF; const w = h.windMph ?? 0;
    s -= t > 45 ? 4 : t > 38 ? 1 : t < 15 ? 2 : 0;
    s -= w > 20 ? 2 : 0;
    if (wet(h)) s -= 5;
    return clamp(s);
  },
  stadium(h) {
    let s = 10; const f = feelsLike(h.tempF, h.windMph ?? 0);
    s -= f < 20 ? 4 : f < 32 ? 2 : f > 90 ? 3 : 0;
    s -= h.pop >= 50 ? 4 : h.pop >= 30 ? 2 : 0;
    s -= (h.windMph ?? 0) > 25 ? 2 : 0;
    return clamp(s);
  },
};

// Which cards show, and when (months 1-12). Golf, running and cycling show all year.
export const SPORTS = [
  { key: 'golf', name: 'Golf', where: 'Courses around MetroWest', place: 'metrowest', months: null, hours: [8, 18] },
  { key: 'running', name: 'Running', where: 'The Marathon route, Hopkinton to Boston', place: 'metrowest', months: null, hours: [6, 19] },
  { key: 'skiing', name: 'Skiing', where: 'Wachusett Mountain', place: 'wachusett', months: [12, 1, 2, 3], hours: [9, 21] },
  { key: 'skating', name: 'Skating', where: 'Frog Pond, Boston Common', place: 'boston', months: [11, 12, 1, 2, 3], hours: [10, 21] },
  { key: 'cycling', name: 'Cycling', where: 'Minuteman Bikeway and city paths', place: 'boston', months: null, hours: [7, 19] },
  { key: 'stadium', name: 'Game day', where: 'Gillette Stadium, Foxborough', place: 'foxborough', months: [9, 10, 11, 12, 1], hours: [12, 21] },
];

const localParts = (ms, tz = TZ) => {
  const p = Object.fromEntries(new Intl.DateTimeFormat('en-US', { timeZone: tz, hourCycle: 'h23', year: 'numeric', month: 'numeric', day: '2-digit', hour: '2-digit' }).formatToParts(new Date(ms)).map((x) => [x.type, x.value]));
  return { day: `${p.year}-${p.month}-${p.day}`, hour: Number(p.hour), month: Number(p.month) };
};
const hourLabel = (ms, tz = TZ) => new Intl.DateTimeFormat('en-US', { timeZone: tz, hour: 'numeric' }).format(new Date(ms)).replace(':00', '');

export function scoreLabel(score) {
  if (score >= 8) return 'Great';
  if (score >= 6) return 'Good';
  if (score >= 4) return 'Fair';
  return 'Poor';
}

/**
 * The sport's best two hours today (or tomorrow once today's usable hours are mostly gone),
 * inside its playing hours, from an hourly forecast. Score = that window's average, rounded.
 */
export function bestWindow(sport, hourly, now = Date.now(), tz = TZ) {
  const hours = (hourly || []).map((h) => ({ ...h, at: Date.parse(h.start) })).filter((h) => h.at + 3600000 > now);
  if (!hours.length) return null;
  const [open, close] = sport.hours;
  const nowParts = localParts(now, tz);
  const inHours = (h) => { const lp = localParts(h.at, tz); return lp.hour >= open && lp.hour < close; };
  const todayHours = hours.filter((h) => localParts(h.at, tz).day === nowParts.day && inHours(h));
  const useToday = todayHours.length >= 2;
  const firstDay = useToday ? nowParts.day : localParts(hours.find((h) => localParts(h.at, tz).day !== nowParts.day)?.at ?? now, tz).day;
  const pool = useToday ? todayHours : hours.filter((h) => localParts(h.at, tz).day === firstDay && inHours(h));
  if (pool.length < 2) return null;
  const score = SCORERS[sport.key];
  let best = null;
  for (let i = 0; i + 1 < pool.length; i += 1) {
    if (pool[i + 1].at - pool[i].at > 3600000) continue;
    const avg = (score(pool[i]) + score(pool[i + 1])) / 2;
    if (!best || avg > best.avg) best = { avg, from: pool[i], to: pool[i + 1] };
  }
  if (!best) return null;
  const h = best.from;
  const s = Math.round(best.avg);
  return {
    score: s,
    label: scoreLabel(s),
    when: useToday ? 'Today' : 'Tomorrow',
    best: `${hourLabel(best.from.at, tz)} to ${hourLabel(best.to.at + 3600000, tz)}`,
    tempF: h.tempF,
    feelsF: feelsLike(h.tempF, h.windMph ?? 0),
    windMph: h.windMph,
    pop: h.pop,
    short: h.short,
  };
}

/** The cards for this month, each with its photo and best window (null when the forecast is missing). */
export function gameDay(hourlyByPlace, now = Date.now(), tz = TZ) {
  const month = localParts(now, tz).month;
  return SPORTS.filter((s) => !s.months || s.months.includes(month)).map((s) => ({
    ...s,
    photo: PHOTOS[s.key],
    result: bestWindow(s, hourlyByPlace[s.place], now, tz),
  }));
}

async function getJson(url, timeoutMs = 8000) {
  const res = await fetch(url, {
    headers: { 'user-agent': USER_AGENT, accept: 'application/geo+json, application/json' },
    signal: AbortSignal.timeout(timeoutMs),
  });
  if (!res.ok) throw new Error(`NWS ${res.status} for ${url}`);
  return res.json();
}

async function readAll(db) {
  const { results } = await db.prepare(`SELECT key, data FROM weather_cache WHERE key LIKE '${KEY_PREFIX}%'`).all().catch(() => ({ results: [] }));
  const out = {};
  for (const r of results || []) {
    try { out[r.key.slice(KEY_PREFIX.length)] = JSON.parse(r.data); } catch { /* skip a bad row */ }
  }
  return out;
}

/** The five-minute job: refreshes the place with the oldest data, if it is older than REFRESH_MINUTES. */
export async function refreshActivities(db, { fetcher = getJson, now = Date.now() } = {}) {
  const cached = await readAll(db);
  const age = (slug) => (cached[slug]?.fetchedAt ? now - Date.parse(cached[slug].fetchedAt) : Infinity);
  const place = PLACES.filter((p) => age(p.slug) > REFRESH_MINUTES * 60000).sort((a, b) => age(b.slug) - age(a.slug))[0];
  if (!place) return { refreshed: null };
  try {
    let grid = cached[place.slug]?.grid;
    if (!grid) {
      const pt = await fetcher(`${API}/points/${place.lat.toFixed(4)},${place.lon.toFixed(4)}`);
      const url = pt?.properties?.forecastHourly;
      if (!url || !/^https:\/\/api\.weather\.gov\/gridpoints\/[A-Z]{3}\/\d+,\d+\/forecast\/hourly$/.test(url)) throw new Error(`No NWS grid for ${place.slug}`);
      grid = url;
    }
    const hourly = normalizeHourly(await fetcher(grid));
    if (!hourly) throw new Error(`No hourly forecast for ${place.slug}`);
    const row = { grid, fetchedAt: new Date(now).toISOString(), hourly };
    await db.prepare('INSERT INTO weather_cache (key, data, fetched_at) VALUES (?, ?, ?) ON CONFLICT(key) DO UPDATE SET data = excluded.data, fetched_at = excluded.fetched_at')
      .bind(KEY_PREFIX + place.slug, JSON.stringify(row), row.fetchedAt).run();
    return { refreshed: place.slug };
  } catch (err) {
    console.error('activities', place.slug, err?.message || err);
    return { refreshed: null, failed: place.slug };
  }
}

/** For the /weather page: hourly forecasts by place (Boston's from the main weather data). Data older than 6 hours is dropped. */
export async function getActivityForecasts(env, bostonHourly, now = Date.now()) {
  const cached = await readAll(env.DB);
  const out = { boston: bostonHourly || null };
  for (const p of PLACES) {
    const c = cached[p.slug];
    out[p.slug] = c && now - Date.parse(c.fetchedAt) < 6 * 3600000 ? c.hourly : null;
  }
  return out;
}
