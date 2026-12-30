// Boston weather from the National Weather Service (api.weather.gov): free, public, no API key.
// API help: https://www.weather.gov/documentation/services-web-api
// The NWS asks every caller to send a User-Agent with contact details.
// Data is cached in D1 (weather_cache) and refreshed about every 15 minutes by the five-minute job,
// so reader pages never wait on the NWS and keep showing the last good copy if it is slow or down.

const API = 'https://api.weather.gov';
const USER_AGENT = 'BostonDaily/1.0 (bostondaily.us; editor@bostondaily.us)';
// Boston (42.3601, -71.0589) is NWS Boston/Norton grid BOX 71,101; Logan Airport (KBOS) is the nearest station.
export const BOSTON = {
  forecast: `${API}/gridpoints/BOX/71,101/forecast`,
  hourly: `${API}/gridpoints/BOX/71,101/forecast/hourly`,
  observation: `${API}/stations/KBOS/observations/latest`,
  alerts: `${API}/alerts/active?area=MA`,
  discussions: `${API}/products/types/AFD/locations/BOX`,
  // Suffolk County zone (Boston, Chelsea, Revere, Winthrop) and its forecast zone code.
  zones: ['MAZ015', 'MAC025'],
  county: 'Suffolk',
};
export const REFRESH_MINUTES = 15;
const CACHE_KEY = 'boston';

// Public pages for readers (help links on the weather box and page).
export const LINKS = {
  office: 'https://www.weather.gov/box/',
  forecast: 'https://forecast.weather.gov/MapClick.php?lat=42.3601&lon=-71.0589',
  alerts: 'https://alerts.weather.gov/search?area=MA',
  radar: 'https://radar.weather.gov/station/kbox/standard',
  radarImage: 'https://radar.weather.gov/ridge/standard/KBOX_loop.gif',
  discussion: 'https://forecast.weather.gov/product.php?site=BOX&issuedby=BOX&product=AFD',
  roads: 'https://mass511.com/',
  mema: 'https://www.mass.gov/orgs/massachusetts-emergency-management-agency',
};

async function getJson(url, timeoutMs = 6000) {
  const res = await fetch(url, {
    headers: { 'user-agent': USER_AGENT, accept: 'application/geo+json, application/ld+json, application/json' },
    signal: AbortSignal.timeout(timeoutMs),
  });
  if (!res.ok) throw new Error(`NWS ${res.status} for ${url}`);
  return res.json();
}

const cToF = (c) => (c === null || c === undefined || Number.isNaN(Number(c)) ? null : Math.round(Number(c) * 9 / 5 + 32));
const kmhToMph = (k) => (k === null || k === undefined || Number.isNaN(Number(k)) ? null : Math.round(Number(k) / 1.609344));
const COMPASS = ['N', 'NNE', 'NE', 'ENE', 'E', 'ESE', 'SE', 'SSE', 'S', 'SSW', 'SW', 'WSW', 'W', 'WNW', 'NW', 'NNW'];
const compass = (deg) => (deg === null || deg === undefined ? '' : COMPASS[Math.round(Number(deg) / 22.5) % 16]);

/** Latest Logan Airport observation, in Fahrenheit and mph. */
export function normalizeObservation(json) {
  const p = json?.properties;
  if (!p || p.temperature?.value === null || p.temperature?.value === undefined) return null;
  const feels = p.windChill?.value ?? p.heatIndex?.value ?? null;
  return {
    at: p.timestamp || null,
    text: p.textDescription || '',
    tempF: cToF(p.temperature.value),
    feelsF: feels === null ? null : cToF(feels),
    windMph: kmhToMph(p.windSpeed?.value),
    gustMph: kmhToMph(p.windGust?.value),
    windDir: compass(p.windDirection?.value),
    humidity: p.relativeHumidity?.value === null || p.relativeHumidity?.value === undefined ? null : Math.round(p.relativeHumidity.value),
  };
}

/** The 7-day forecast periods (14 day/night periods). */
export function normalizeForecast(json) {
  const periods = json?.properties?.periods;
  if (!Array.isArray(periods) || !periods.length) return null;
  return {
    updated: json.properties.updateTime || json.properties.generatedAt || null,
    periods: periods.slice(0, 14).map((p) => ({
      name: p.name,
      start: p.startTime,
      isDaytime: !!p.isDaytime,
      tempF: p.temperatureUnit === 'C' ? cToF(p.temperature) : p.temperature,
      pop: p.probabilityOfPrecipitation?.value ?? null,
      wind: [p.windDirection, p.windSpeed].filter(Boolean).join(' '),
      short: p.shortForecast || '',
      detail: p.detailedForecast || '',
    })),
  };
}

/** "10 mph" or "10 to 15 mph" → the higher number (15). */
export const windMph = (text) => {
  const n = String(text || '').match(/\d+/g);
  return n ? Math.max(...n.map(Number)) : null;
};

/** The hour-by-hour forecast (next 48 hours), in °F. */
export function normalizeHourly(json) {
  const periods = json?.properties?.periods;
  if (!Array.isArray(periods) || !periods.length) return null;
  return periods.slice(0, 48).map((p) => ({
    start: p.startTime,
    isDaytime: !!p.isDaytime,
    tempF: p.temperatureUnit === 'C' ? cToF(p.temperature) : p.temperature,
    pop: p.probabilityOfPrecipitation?.value ?? 0,
    windMph: windMph(p.windSpeed),
    windDir: p.windDirection || '',
    short: p.shortForecast || '',
  }));
}

const SEVERITY = { Extreme: 4, Severe: 3, Moderate: 2, Minor: 1, Unknown: 0 };
const kindOf = (event = '') => (/warning/i.test(event) ? 'warning' : /watch/i.test(event) ? 'watch' : /advisory/i.test(event) ? 'advisory' : 'statement');
const KIND_RANK = { warning: 3, watch: 2, advisory: 1, statement: 0 };

/** Active Massachusetts alerts, Boston's first, then most serious first. Cancelled and test messages are dropped. */
export function normalizeAlerts(json, zones = BOSTON.zones, county = BOSTON.county) {
  const features = Array.isArray(json?.features) ? json.features : [];
  const seen = new Set();
  const list = [];
  for (const f of features) {
    const p = f?.properties || {};
    if (p.status && p.status !== 'Actual') continue;
    if (p.messageType === 'Cancel') continue;
    if (p.ends && Date.parse(p.ends) < Date.now()) continue;
    // One entry per event and area (updates repeat the same alert).
    const dedupe = `${p.event}|${p.areaDesc}`;
    if (seen.has(dedupe)) continue;
    seen.add(dedupe);
    const ugc = p.geocode?.UGC || [];
    const allAreas = String(p.areaDesc || '').split(/;\s*/).filter(Boolean);
    // The NWS lists areas and their codes in the same order; codes that start with MA are in Massachusetts.
    // An alert often runs into nearby states: readers see the Massachusetts areas and a note about the rest.
    const inState = allAreas.length === ugc.length ? allAreas.filter((_, i) => String(ugc[i]).startsWith('MA')) : [];
    const areas = inState.length ? inState : allAreas;
    const boston = ugc.some((z) => zones.includes(z)) || areas.some((a) => new RegExp(`\\b${county}\\b`, 'i').test(a));
    list.push({
      id: p.id || f.id || dedupe,
      event: p.event || 'Weather alert',
      kind: kindOf(p.event),
      severity: p.severity || 'Unknown',
      headline: p.headline || '',
      areas,
      otherStates: areas.length < allAreas.length,
      boston,
      onset: p.onset || p.effective || null,
      ends: p.ends || p.expires || null,
      description: String(p.description || '').trim(),
      instruction: String(p.instruction || '').trim(),
      sender: p.senderName || 'National Weather Service',
    });
  }
  return list.sort((a, b) => (b.boston - a.boston) || (KIND_RANK[b.kind] - KIND_RANK[a.kind]) || ((SEVERITY[b.severity] || 0) - (SEVERITY[a.severity] || 0)) || String(a.onset).localeCompare(String(b.onset)));
}

/** One entry per kind of alert (e.g. Flood Watch), in the same order, with each area and time window inside it. */
export function groupAlerts(alerts = []) {
  const groups = new Map();
  for (const a of alerts) {
    if (!groups.has(a.event)) groups.set(a.event, { event: a.event, kind: a.kind, boston: false, otherStates: false, parts: [] });
    const g = groups.get(a.event);
    g.boston = g.boston || a.boston;
    g.otherStates = g.otherStates || !!a.otherStates;
    g.parts.push(a);
  }
  return [...groups.values()];
}

/** The first forecast period with a real chance (30% or more) of rain or snow that has not ended. */
export function nextPrecip(forecast, now = Date.now()) {
  return (forecast?.periods || []).find((p) => (p.pop || 0) >= 30 && Date.parse(p.start) + 12 * 3600000 > now) || null;
}

/** Warnings and watches that cover Boston: these show as the red strip on the home page. */
export function bostonAlerts(alerts = []) {
  return alerts.filter((a) => a.boston && (a.kind === 'warning' || a.kind === 'watch'));
}

/**
 * The forecasters' Area Forecast Discussion, cut to the parts written for the public:
 * "What has changed" and the "Key messages" bullet points about coming storms and fronts.
 */
export function parseDiscussion(text, issued = null) {
  if (!text) return null;
  const clean = String(text).replace(/\r/g, '');
  const section = (name) => {
    const m = clean.match(new RegExp(`^\\.${name}\\.\\.\\.\\s*\\n([\\s\\S]*?)(?=^\\.[A-Z][A-Z /]+\\.\\.\\.|^&&|$(?![\\s\\S]))`, 'm'));
    return m ? m[1].trim() : '';
  };
  const unwrap = (s) => s.replace(/\s*\n\s*/g, ' ').replace(/\s{2,}/g, ' ').trim();
  const changed = unwrap(section('WHAT HAS CHANGED'));
  const keyBlock = section('KEY MESSAGES');
  const keyMessages = keyBlock
    ? keyBlock.split(/\n\s*-\s+/).map((b) => unwrap(b.replace(/^-\s+/, ''))).filter(Boolean)
    : [];
  // Older discussions have a SYNOPSIS instead of key messages.
  const synopsis = keyMessages.length ? '' : unwrap(section('SYNOPSIS'));
  if (!changed && !keyMessages.length && !synopsis) return null;
  return { issued, changed, keyMessages: keyMessages.slice(0, 6), synopsis };
}

/** Fetches everything; each part falls back to the previous copy if its NWS call fails. */
export async function fetchWeather(previous = null, fetcher = getJson) {
  const [fc, obs, al, afdList, hr] = await Promise.allSettled([
    fetcher(BOSTON.forecast), fetcher(BOSTON.observation), fetcher(BOSTON.alerts), fetcher(BOSTON.discussions), fetcher(BOSTON.hourly),
  ]);
  let discussion = previous?.discussion || null;
  if (afdList.status === 'fulfilled') {
    const latest = afdList.value?.['@graph']?.[0];
    if (latest?.['@id'] && latest['@id'] !== previous?.discussionId) {
      try {
        const product = await fetcher(latest['@id']);
        discussion = parseDiscussion(product?.productText, product?.issuanceTime || latest.issuanceTime) || discussion;
      } catch { /* keep the previous discussion */ }
    }
  }
  const forecast = fc.status === 'fulfilled' ? normalizeForecast(fc.value) : null;
  const current = obs.status === 'fulfilled' ? normalizeObservation(obs.value) : null;
  const hourly = hr.status === 'fulfilled' ? normalizeHourly(hr.value) : null;
  return {
    fetchedAt: new Date().toISOString(),
    forecast: forecast || previous?.forecast || null,
    hourly: hourly || previous?.hourly || null,
    current: current || previous?.current || null,
    alerts: al.status === 'fulfilled' ? normalizeAlerts(al.value) : (previous?.alerts || []),
    alertsOk: al.status === 'fulfilled' || !!previous?.alertsOk,
    discussion,
    discussionId: afdList.status === 'fulfilled' ? (afdList.value?.['@graph']?.[0]?.['@id'] || previous?.discussionId || null) : (previous?.discussionId || null),
  };
}

export async function readWeather(db) {
  const row = await db.prepare('SELECT data, fetched_at FROM weather_cache WHERE key = ?').bind(CACHE_KEY).first().catch(() => null);
  if (!row) return null;
  try { return JSON.parse(row.data); } catch { return null; }
}

const isStale = (w, minutes = REFRESH_MINUTES) => !w?.fetchedAt || Date.now() - Date.parse(w.fetchedAt) > minutes * 60000;

/** Refreshes the cache if it is older than REFRESH_MINUTES (the five-minute job calls this). */
export async function refreshWeather(db, { force = false, fetcher = getJson } = {}) {
  const previous = await readWeather(db);
  if (!force && !isStale(previous)) return previous;
  const next = await fetchWeather(previous, fetcher);
  // Nothing came back and there was no earlier copy: store nothing.
  if (!next.forecast && !next.current && !next.alertsOk) return previous;
  await db.prepare('INSERT INTO weather_cache (key, data, fetched_at) VALUES (?, ?, ?) ON CONFLICT(key) DO UPDATE SET data = excluded.data, fetched_at = excluded.fetched_at')
    .bind(CACHE_KEY, JSON.stringify(next), next.fetchedAt).run();
  return next;
}

/** For reader pages: the cached copy, fetched once if the cache is empty, refreshed in the background if stale. */
export async function getWeather(env, ctx = null) {
  const db = env.DB;
  let w = await readWeather(db);
  if (!w) {
    w = await refreshWeather(db, { force: true }).catch((err) => { console.error('weather', err); return null; });
  } else if (isStale(w, REFRESH_MINUTES * 2) && ctx?.waitUntil) {
    ctx.waitUntil(refreshWeather(db).catch((err) => console.error('weather', err)));
  }
  return w;
}
