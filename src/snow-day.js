// Snow day odds for 20 MetroWest school districts, shown on the /weather page.
// Data: National Weather Service gridpoint forecasts (api.weather.gov): free, public, no API key.
// API help: https://www.weather.gov/documentation/services-web-api
//
// Each district is a point at its town center. The first time a district is refreshed, its NWS grid
// cell is looked up (/points/lat,lon) and kept. Every five-minute job refreshes the few districts
// with the oldest data (FETCH_PER_RUN), so each district is updated about every half hour while
// the job does only a little work at a time. Results are cached in D1 (weather_cache, keys
// "snowday:<slug>"), so reader pages never wait on the NWS.
//
// The odds are a weather-only estimate of a closing or delay on the next school mornings. They
// are not official: districts announce closings themselves.

const API = 'https://api.weather.gov';
const USER_AGENT = 'BostonDaily/1.0 (bostondaily.us; editor@bostondaily.us)';
const KEY_PREFIX = 'snowday:';
export const REFRESH_MINUTES = 30;
export const FETCH_PER_RUN = 3;
const TZ = 'America/New_York';

// Town centers. Mendon-Upton is a regional district: the point sits between the two towns.
export const DISTRICTS = [
  { slug: 'hopkinton', name: 'Hopkinton', lat: 42.2287, lon: -71.5226 },
  { slug: 'ashland', name: 'Ashland', lat: 42.2612, lon: -71.4634 },
  { slug: 'framingham', name: 'Framingham', lat: 42.2793, lon: -71.4162 },
  { slug: 'franklin', name: 'Franklin', lat: 42.0834, lon: -71.3967 },
  { slug: 'grafton', name: 'Grafton', lat: 42.2070, lon: -71.6856 },
  { slug: 'holliston', name: 'Holliston', lat: 42.2001, lon: -71.4245 },
  { slug: 'hudson', name: 'Hudson', lat: 42.3918, lon: -71.5662 },
  { slug: 'marlborough', name: 'Marlborough', lat: 42.3459, lon: -71.5523 },
  { slug: 'medway', name: 'Medway', lat: 42.1418, lon: -71.3967 },
  { slug: 'mendon-upton', name: 'Mendon-Upton', lat: 42.1400, lon: -71.5800 },
  { slug: 'milford', name: 'Milford', lat: 42.1398, lon: -71.5162 },
  { slug: 'natick', name: 'Natick', lat: 42.2834, lon: -71.3495 },
  { slug: 'needham', name: 'Needham', lat: 42.2809, lon: -71.2378 },
  { slug: 'northborough', name: 'Northborough', lat: 42.3195, lon: -71.6412 },
  { slug: 'shrewsbury', name: 'Shrewsbury', lat: 42.2959, lon: -71.7128 },
  { slug: 'southborough', name: 'Southborough', lat: 42.3057, lon: -71.5245 },
  { slug: 'sudbury', name: 'Sudbury', lat: 42.3834, lon: -71.4162 },
  { slug: 'wayland', name: 'Wayland', lat: 42.3626, lon: -71.3614 },
  { slug: 'wellesley', name: 'Wellesley', lat: 42.2968, lon: -71.2924 },
  { slug: 'westborough', name: 'Westborough', lat: 42.2695, lon: -71.6162 },
];

// School vacations and holidays that most Massachusetts districts share (2026-27). No odds are shown
// for these mornings. Some districts differ, so the page tells readers to check their own calendar.
export const NO_SCHOOL = [
  ['2026-12-23', '2027-01-03'], // winter break, back Monday, Jan. 4
  ['2027-01-18', '2027-01-18'], // Martin Luther King Jr. Day
  ['2027-02-15', '2027-02-19'], // February vacation (Presidents' Day week)
  ['2027-04-19', '2027-04-23'], // April vacation (Patriots' Day week)
];

// Snow season: odds show from November through April.
export const inSeason = (now = new Date()) => {
  const m = Number(new Intl.DateTimeFormat('en-US', { timeZone: TZ, month: 'numeric' }).format(now));
  return m >= 11 || m <= 4;
};

async function getJson(url, timeoutMs = 8000) {
  const res = await fetch(url, {
    headers: { 'user-agent': USER_AGENT, accept: 'application/geo+json, application/json' },
    signal: AbortSignal.timeout(timeoutMs),
  });
  if (!res.ok) throw new Error(`NWS ${res.status} for ${url}`);
  return res.json();
}

// ── Time helpers (Boston local time) ──

/** Minutes that local time in `tz` is ahead of UTC at `date` (negative in the US). */
function tzOffsetMinutes(date, tz = TZ) {
  const parts = Object.fromEntries(new Intl.DateTimeFormat('en-US', {
    timeZone: tz, hourCycle: 'h23', year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit', second: '2-digit',
  }).formatToParts(date).map((p) => [p.type, p.value]));
  const asUtc = Date.UTC(+parts.year, +parts.month - 1, +parts.day, +parts.hour, +parts.minute, +parts.second);
  return Math.round((asUtc - date.getTime()) / 60000);
}

/** UTC milliseconds for a local date ("2027-01-04") and hour in Boston. */
export function localTime(day, hour, tz = TZ) {
  const [y, m, d] = day.split('-').map(Number);
  const guess = Date.UTC(y, m - 1, d, hour);
  const first = guess - tzOffsetMinutes(new Date(guess), tz) * 60000;
  // A second pass fixes the hour around daylight-saving changes.
  return guess - tzOffsetMinutes(new Date(first), tz) * 60000;
}

const localDay = (ms, tz = TZ) => new Intl.DateTimeFormat('en-CA', { timeZone: tz, year: 'numeric', month: '2-digit', day: '2-digit' }).format(new Date(ms));
const addDays = (day, n) => {
  const [y, m, d] = day.split('-').map(Number);
  return new Date(Date.UTC(y, m - 1, d + n)).toISOString().slice(0, 10);
};
const isWeekend = (day) => { const w = new Date(`${day}T12:00:00Z`).getUTCDay(); return w === 0 || w === 6; };
export const isNoSchool = (day) => isWeekend(day) || NO_SCHOOL.some(([a, b]) => day >= a && day <= b);

/**
 * The next school mornings to give odds for: school days whose morning (7 AM) has not passed,
 * within the next five days (the NWS snow forecast reaches about that far). At most two.
 */
export function schoolMornings(now = Date.now(), tz = TZ) {
  const out = [];
  let day = localDay(now, tz);
  for (let i = 0; i < 6 && out.length < 2; i += 1, day = addDays(day, 1)) {
    if (isNoSchool(day)) continue;
    if (localTime(day, 7, tz) <= now) continue;
    out.push(day);
  }
  return out;
}

/** The next school day on or after today, even if it is more than five days away (for the page note). */
export function nextSchoolDay(now = Date.now(), tz = TZ) {
  let day = localDay(now, tz);
  if (localTime(day, 7, tz) <= now) day = addDays(day, 1);
  for (let i = 0; i < 30 && isNoSchool(day); i += 1) day = addDays(day, 1);
  return day;
}

// ── NWS gridpoint data ──

/** "2027-01-04T06:00:00+00:00/PT6H" → [startMs, endMs]. */
export function parseValidTime(validTime) {
  const [start, dur] = String(validTime || '').split('/');
  const s = Date.parse(start);
  const m = /^P(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?)?$/.exec(dur || '');
  if (Number.isNaN(s) || !m) return null;
  const ms = ((+(m[1] || 0) * 24 + +(m[2] || 0)) * 60 + +(m[3] || 0)) * 60000;
  return ms > 0 ? [s, s + ms] : null;
}

const toInches = (v, uom) => (/mm$/.test(uom || '') ? v / 25.4 : /m$/.test(uom || '') ? v / 0.0254 : /in$/.test(uom || '') ? v : v / 25.4);
const toF = (v, uom) => (/degF$/.test(uom || '') ? v : v * 9 / 5 + 32);

/** A layer (e.g. snowfallAmount) as [{ start, end, value }] in inches or °F. */
export function series(layer, kind) {
  const values = Array.isArray(layer?.values) ? layer.values : [];
  const out = [];
  for (const v of values) {
    const t = parseValidTime(v.validTime);
    if (!t || v.value === null || v.value === undefined || Number.isNaN(Number(v.value))) continue;
    const n = Number(v.value);
    out.push({ start: t[0], end: t[1], value: kind === 'temp' ? toF(n, layer.uom) : toInches(n, layer.uom) });
  }
  return out;
}

/** Amount (inches) falling between from and to, sharing each forecast block out by the hour. */
export function amountBetween(s, from, to) {
  let total = 0;
  for (const p of s) {
    const overlap = Math.min(p.end, to) - Math.max(p.start, from);
    if (overlap > 0) total += p.value * overlap / (p.end - p.start);
  }
  return total;
}

const minBetween = (s, from, to) => {
  const v = s.filter((p) => p.end > from && p.start < to).map((p) => p.value);
  return v.length ? Math.min(...v) : null;
};

/** Hours (ms) when meaningful snow (0.1 in. an hour or more) falls between from and to. */
function snowHours(s, from, to) {
  const hits = s.filter((p) => p.end > from && p.start < to && p.value / ((p.end - p.start) / 3600000) >= 0.1);
  if (!hits.length) return null;
  return { start: Math.max(from, Math.min(...hits.map((p) => p.start))), end: Math.min(to, Math.max(...hits.map((p) => p.end))) };
}

// Inches of snow from 3 PM the day before to 9 AM → base odds (%), straight lines between points.
const SNOW_CURVE = [[0, 1], [1, 4], [2, 10], [3, 18], [4, 30], [6, 50], [8, 68], [12, 85], [18, 92]];
function curve(x) {
  if (x <= SNOW_CURVE[0][0]) return SNOW_CURVE[0][1];
  for (let i = 1; i < SNOW_CURVE.length; i += 1) {
    const [x1, y1] = SNOW_CURVE[i];
    const [x0, y0] = SNOW_CURVE[i - 1];
    if (x <= x1) return y0 + (y1 - y0) * (x - x0) / (x1 - x0);
  }
  return SNOW_CURVE[SNOW_CURVE.length - 1][1];
}

/**
 * Odds (1-95%) of a closing or delay, from the weather alone:
 * snow from 3 PM the day before to 9 AM, snow still falling in the 4-9 AM drive, ice, and bitter cold.
 * Snow that stops by 8 PM gives plows the night, so it counts for less.
 */
export function scoreMorning({ snow = 0, morningSnow = 0, ice = 0, windChill = null, snowEndsBy8pm = false }) {
  let odds = curve(snow);
  if (morningSnow >= 1) odds += 12; else if (morningSnow >= 0.3) odds += 6;
  if (snow >= 1 && snowEndsBy8pm) odds -= 12;
  if (ice >= 0.25) odds += 45; else if (ice >= 0.1) odds += 25; else if (ice >= 0.02) odds += 10;
  if (windChill !== null && windChill <= -25) odds = Math.max(odds, 45);
  else if (windChill !== null && windChill <= -15) odds += 10;
  return Math.round(Math.min(95, Math.max(1, odds)));
}

export function oddsLabel(odds) {
  if (odds >= 70) return 'Very likely';
  if (odds >= 50) return 'Likely';
  if (odds >= 30) return 'Possible';
  if (odds >= 10) return 'Unlikely';
  return 'Very unlikely';
}

/** One school morning for one district, from its gridpoint forecast. */
export function morningForecast(props, day, tz = TZ) {
  const snowS = series(props?.snowfallAmount, 'amount');
  const iceS = series(props?.iceAccumulation, 'amount');
  const chillS = series(props?.windChill, 'temp');
  const tempS = series(props?.temperature, 'temp');
  const from = localTime(addDays(day, -1), 15, tz);
  const to = localTime(day, 9, tz);
  const snow = amountBetween(snowS, from, to);
  const morningSnow = amountBetween(snowS, localTime(day, 4, tz), to);
  const ice = amountBetween(iceS, from, to);
  const windChill = minBetween(chillS, localTime(day, 5, tz), to);
  const low = minBetween(tempS, localTime(day, 5, tz), to);
  // When the snow falls (for the page), looking a few hours past 9 AM so a storm's end is shown.
  const hours = snowHours(snowS, from, to + 6 * 3600000);
  const snowEndsBy8pm = !!hours && hours.end <= localTime(addDays(day, -1), 20, tz);
  const covered = snowS.some((p) => p.start <= from) && snowS.some((p) => p.end >= to);
  const round1 = (n) => Math.round(n * 10) / 10;
  return {
    day,
    odds: scoreMorning({ snow, morningSnow, ice, windChill, snowEndsBy8pm }),
    snow: round1(snow),
    morningSnow: round1(morningSnow),
    ice: Math.round(ice * 100) / 100,
    windChillF: windChill === null ? null : Math.round(windChill),
    lowF: low === null ? null : Math.round(low),
    snowFrom: hours ? new Date(hours.start).toISOString() : null,
    snowTo: hours ? new Date(hours.end).toISOString() : null,
    // False when the forecast does not yet reach the whole window (shown as "too early").
    complete: covered,
  };
}

/** Looks up a district's NWS grid cell. */
async function gridFor(d, fetcher) {
  const p = await fetcher(`${API}/points/${d.lat.toFixed(4)},${d.lon.toFixed(4)}`);
  const url = p?.properties?.forecastGridData;
  if (!url || !/^https:\/\/api\.weather\.gov\/gridpoints\/[A-Z]{3}\/\d+,\d+$/.test(url)) throw new Error(`No NWS grid for ${d.slug}`);
  return url;
}

/** Fetches one district; keeps the previous copy's grid so the lookup happens once. */
export async function fetchDistrict(d, previous = null, fetcher = getJson, now = Date.now()) {
  const grid = previous?.grid || await gridFor(d, fetcher);
  const data = await fetcher(grid);
  const props = data?.properties;
  if (!props?.snowfallAmount) throw new Error(`No snow forecast for ${d.slug}`);
  return {
    slug: d.slug,
    grid,
    fetchedAt: new Date(now).toISOString(),
    updated: props.updateTime || null,
    mornings: schoolMornings(now).map((day) => morningForecast(props, day)),
  };
}

async function readAll(db) {
  const { results } = await db.prepare(`SELECT key, data FROM weather_cache WHERE key LIKE '${KEY_PREFIX}%'`).all().catch(() => ({ results: [] }));
  const out = {};
  for (const r of results || []) {
    try { out[r.key.slice(KEY_PREFIX.length)] = JSON.parse(r.data); } catch { /* skip a bad row */ }
  }
  return out;
}

/**
 * The five-minute job: refreshes the FETCH_PER_RUN districts with the oldest data (never fetched
 * first), if they are older than REFRESH_MINUTES. A failed district keeps its last good copy.
 * Outside snow season nothing is fetched.
 */
export async function refreshSnowDay(db, { fetcher = getJson, now = Date.now(), force = false } = {}) {
  if (!force && !inSeason(new Date(now))) return { refreshed: [], skipped: 'out of season' };
  // Weekends and school vacations: no mornings to give odds for, so no calls.
  if (!force && !schoolMornings(now).length) return { refreshed: [], skipped: 'no school mornings ahead' };
  const cached = await readAll(db);
  const age = (slug) => (cached[slug]?.fetchedAt ? now - Date.parse(cached[slug].fetchedAt) : Infinity);
  const due = DISTRICTS.filter((d) => force || age(d.slug) > REFRESH_MINUTES * 60000)
    .sort((a, b) => age(b.slug) - age(a.slug))
    .slice(0, FETCH_PER_RUN);
  const refreshed = [];
  const failed = [];
  for (const d of due) {
    try {
      const next = await fetchDistrict(d, cached[d.slug], fetcher, now);
      await db.prepare('INSERT INTO weather_cache (key, data, fetched_at) VALUES (?, ?, ?) ON CONFLICT(key) DO UPDATE SET data = excluded.data, fetched_at = excluded.fetched_at')
        .bind(KEY_PREFIX + d.slug, JSON.stringify(next), next.fetchedAt).run();
      refreshed.push(d.slug);
    } catch (err) {
      failed.push(d.slug);
      console.error('snow day', d.slug, err?.message || err);
    }
  }
  return { refreshed, failed };
}

/**
 * For the /weather page: every district with its mornings, highest odds first.
 * Mornings that have already passed since the data was fetched are dropped.
 */
export async function getSnowDay(env, now = Date.now()) {
  const cached = await readAll(env.DB);
  const days = schoolMornings(now);
  const rows = DISTRICTS.map((d) => {
    const c = cached[d.slug];
    const fresh = c && now - Date.parse(c.fetchedAt) < 6 * 3600000;
    const mornings = fresh ? days.map((day) => (c.mornings || []).find((m) => m.day === day) || null) : days.map(() => null);
    return { ...d, fetchedAt: c?.fetchedAt || null, mornings };
  });
  const top = (r) => Math.max(-1, ...r.mornings.map((m) => (m ? m.odds : -1)));
  rows.sort((a, b) => top(b) - top(a) || a.name.localeCompare(b.name));
  const times = rows.map((r) => r.fetchedAt).filter(Boolean).sort();
  return {
    days,
    nextSchoolDay: nextSchoolDay(now),
    rows,
    oldest: times[0] || null,
    newest: times[times.length - 1] || null,
    ready: rows.some((r) => r.mornings.some(Boolean)),
  };
}
