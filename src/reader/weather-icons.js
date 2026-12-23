// Small interface icons for weather conditions (drawn inline, so there is nothing extra to download).
const CLOUD = 'M7 17.5h9.6a3.9 3.9 0 0 0 .5-7.77A5.6 5.6 0 0 0 6.3 10.6 3.5 3.5 0 0 0 7 17.5Z';
const CLOUD_HIGH = 'M7 14.5h9.6a3.9 3.9 0 0 0 .5-7.77A5.6 5.6 0 0 0 6.3 7.6 3.5 3.5 0 0 0 7 14.5Z';
const cloud = (d = CLOUD) => `<path class="wi-cloud" d="${d}"/>`;
const drops = (...xs) => xs.map((x) => `<path class="wi-rain" d="M${x} 17.2l-1.3 3.6"/>`).join('');
const flakes = (...pts) => pts.map(([x, y]) => `<circle class="wi-snow" cx="${x}" cy="${y}" r=".95"/>`).join('');
const SHAPES = {
  sun: '<circle class="wi-sun" cx="12" cy="12" r="4.2"/><path class="wi-ray" d="M12 2.8v2M12 19.2v2M2.8 12h2M19.2 12h2M5.5 5.5l1.4 1.4M17.1 17.1l1.4 1.4M5.5 18.5l1.4-1.4M17.1 6.9l1.4-1.4"/>',
  moon: '<path class="wi-moon" d="M19.5 14.6A8 8 0 0 1 9.4 4.5a8 8 0 1 0 10.1 10.1Z"/>',
  'partly-day': `<circle class="wi-sun" cx="16" cy="7.6" r="3.1"/><path class="wi-ray" d="M16 1.6v1.3M21.9 7.6h-1.3M20.2 3.4l-.9.9M11.8 3.4l.9.9"/>${cloud()}`,
  'partly-night': `<path class="wi-moon" d="M21.6 8.9a5 5 0 0 1-6.3-6.3 5 5 0 1 0 6.3 6.3Z"/>${cloud()}`,
  cloud: cloud('M7 16.5h9.6a3.9 3.9 0 0 0 .5-7.77A5.6 5.6 0 0 0 6.3 9.6 3.5 3.5 0 0 0 7 16.5Z'),
  rain: cloud(CLOUD_HIGH) + drops(8.8, 12.6, 16.4),
  heavy: `${cloud(CLOUD_HIGH)}<path class="wi-rain" d="M8 16.6l-1.8 5M11.6 16.6l-1.8 5M15.2 16.6l-1.8 5M18.8 16.6l-1.8 5"/>`,
  storm: `${cloud(CLOUD_HIGH)}<path class="wi-bolt" d="M12.8 13.2l-2.6 4h3.2l-2 4.2"/>${drops(7.8, 17.8)}`,
  snow: cloud(CLOUD_HIGH) + flakes([8, 17.6], [12, 17.6], [16, 17.6], [10, 20.8], [14, 20.8]),
  mix: cloud(CLOUD_HIGH) + drops(8.8, 15.6) + flakes([12, 18], [18, 19.4]),
  fog: `${cloud(CLOUD_HIGH)}<path class="wi-line" d="M5 17.8h14M7.5 20.8h9"/>`,
  wind: '<path class="wi-line" d="M3 9h11.2a2.6 2.6 0 1 0-2.5-3.3M3 12.8h15.2a2.6 2.6 0 1 1-2.5 3.3M3 16.6h7.6a2.2 2.2 0 1 1-2.1 2.8"/>',
};

/** Icon name for a National Weather Service phrase such as "Chance Rain Showers" or "Mostly Clear". */
export function iconFor(text = '', day = true) {
  const t = String(text ?? '');
  const snow = /snow|flurr|blizzard/i.test(t);
  const ice = /sleet|freezing|ice pellets|wintry/i.test(t);
  const rain = /rain|shower|drizzle/i.test(t.replace(/snow showers?/gi, ''));
  if (/thunder|t-?storm/i.test(t)) return 'storm';
  if (ice && !/freezing fog/i.test(t)) return 'mix';
  if (snow) return rain ? 'mix' : 'snow';
  if (rain) return /heavy/i.test(t) ? 'heavy' : 'rain';
  if (/fog|mist|haze|smoke/i.test(t)) return 'fog';
  if (/mostly cloudy|overcast/i.test(t)) return 'cloud';
  if (/partly|mostly (sunny|clear)|few clouds/i.test(t)) return day ? 'partly-day' : 'partly-night';
  if (/sunny|clear|fair/i.test(t)) return day ? 'sun' : 'moon';
  if (/wind|breez|bluster/i.test(t)) return 'wind';
  return 'cloud';
}

/** Decorative: the condition is always written out next to it, so screen readers skip the icon. */
export function weatherIcon(text, day = true) {
  const name = iconFor(text, day);
  return `<svg class="wi" data-icon="${name}" viewBox="0 0 24 24" aria-hidden="true" focusable="false">${SHAPES[name]}</svg>`;
}

/** Whether the sun is up in Boston, from its height in the sky (accurate to a few minutes). */
export function isDaylight(date = new Date(), lat = 42.3601, lon = -71.0589) {
  const rad = Math.PI / 180;
  const n = date.getTime() / 86400000 + 2440587.5 - 2451545;
  const g = (357.528 + 0.9856003 * n) * rad;
  const lambda = (280.46 + 0.9856474 * n + 1.915 * Math.sin(g) + 0.02 * Math.sin(2 * g)) * rad;
  const tilt = 23.439 * rad;
  const ra = Math.atan2(Math.cos(tilt) * Math.sin(lambda), Math.cos(lambda));
  const dec = Math.asin(Math.sin(tilt) * Math.sin(lambda));
  const hour = (280.46061837 + 360.98564737 * n + lon) * rad - ra;
  const height = Math.asin(Math.sin(lat * rad) * Math.sin(dec) + Math.cos(lat * rad) * Math.cos(dec) * Math.cos(hour));
  return height > -0.833 * rad;
}
