// Weather on the reader site: the home-page box and the /weather page.
// Data: National Weather Service (src/weather.js). No ads, products or partner offers here.
import { subscribeBox } from '../newsletter.js';
import { esc, html, formatDateTime, formatClock } from '../util.js';
import { LINKS, bostonAlerts, getWeather, groupAlerts, nextPrecip } from '../weather.js';
import { getSnowDay, inSeason, oddsLabel } from '../snow-day.js';
import { PHOTOS, gameDay, getActivityForecasts } from '../activities.js';
import { layout, loadChrome } from './layout.js';
import { SITE, storyCard, emptyState } from './components.js';
import { isDaylight, weatherIcon } from './weather-icons.js';

const PUBLIC = "('PUBLISHED','UPDATED','CORRECTED')";
const deg = (f) => (f === null || f === undefined ? '–' : `${f}°`);
const KIND_LABEL = { warning: 'Warning', watch: 'Watch', advisory: 'Advisory', statement: 'Statement' };

/** "Thu, Dec 24, 1:00 AM" in Boston time. */
function when(iso, tz) {
  if (!iso) return '';
  return new Intl.DateTimeFormat('en-US', { timeZone: tz, weekday: 'short', month: 'short', day: 'numeric', hour: 'numeric', minute: '2-digit' }).format(new Date(iso));
}

function alertWindow(a, tz) {
  const from = a.onset && Date.parse(a.onset) > Date.now() ? `from ${when(a.onset, tz)}` : 'in effect now';
  return a.ends ? `${from} until ${when(a.ends, tz)}` : from;
}

/** Red strip for warnings and watches that cover Boston (Suffolk County). */
export function alertStrip(w, tz, { link = true } = {}) {
  const list = bostonAlerts(w?.alerts || []);
  if (!list.length) return '';
  return `<div class="wx-strip" role="alert">
    ${list.slice(0, 3).map((a) => `<p><strong>${esc(a.event)}</strong> for Boston, ${esc(alertWindow(a, tz))}.</p>`).join('')}
    ${link ? '<p><a href="/weather#alerts">What it means and what to do →</a></p>' : ''}
  </div>`;
}

const DROP = '<svg class="wx-drop" viewBox="0 0 12 14" aria-hidden="true" focusable="false"><path d="M6 1C4 4 1.8 6.3 1.8 8.9a4.2 4.2 0 0 0 8.4 0C10.2 6.3 8 4 6 1Z"/></svg>';
const popTag = (pop) => (pop === null || pop === undefined ? '' : `<span class="wx-pop${pop >= 50 ? ' wx-pop-high' : ''}">${DROP}${esc(pop)}%<span class="sr"> chance of rain or snow</span></span>`);

/** The home-page weather box: now, the next two periods, the days ahead, alerts and a link to /weather. */
export function weatherBox(w, tz) {
  if (!w || (!w.current && !w.forecast)) return '';
  const c = w.current;
  const periods = w.forecast?.periods || [];
  const next = periods.slice(0, 2);
  // The days ahead, each with its high and the low of the night that follows (the panel above has the first two periods).
  const fmt = (iso, opts) => new Intl.DateTimeFormat('en-US', { timeZone: tz, ...opts }).format(new Date(iso));
  const days = periods.map((p, i) => ({ ...p, low: periods[i + 1] && !periods[i + 1].isDaytime ? periods[i + 1].tempF : null }))
    .filter((p, i) => p.isDaytime && i > 1).slice(0, 5);
  const facts = c ? [
    c.feelsF !== null && c.feelsF !== c.tempF ? ['Feels like', deg(c.feelsF)] : null,
    c.windMph !== null ? ['Wind', c.windMph ? `${c.windDir} ${c.windMph} mph`.trim() : 'Calm'] : null,
    c.gustMph ? ['Gusts', `${c.gustMph} mph`] : null,
    c.humidity !== null && c.humidity !== undefined ? ['Humidity', `${c.humidity}%`] : null,
  ].filter(Boolean) : [];
  return `<section class="wx-box" aria-labelledby="wx-h">
    <div class="wx-head">
      <h2 class="col-label" id="wx-h"><a href="/weather">Boston weather</a></h2>
      ${w.fetchedAt ? `<span class="wx-updated">Updated ${esc(formatClock(w.fetchedAt, tz))}</span>` : ''}
    </div>
    <div class="wx-card">
      ${alertStrip(w, tz)}
      <div class="wx-hero">
        ${c ? `<div class="wx-now">
          <div class="wx-now-main">${weatherIcon(c.text, isDaylight())}
            <p class="wx-temp">${esc(deg(c.tempF))}<span>F</span></p>
            <div><p class="wx-cond">${esc(c.text || 'Now')}</p><p class="wx-small">Now at Logan Airport</p></div>
          </div>
          ${facts.length ? `<dl class="wx-facts">${facts.map(([k, v]) => `<div><dt>${esc(k)}</dt><dd>${esc(v)}</dd></div>`).join('')}</dl>` : ''}
        </div>` : ''}
        ${next.length ? `<ul class="wx-next">
          ${next.map((p) => `<li>${weatherIcon(p.short, p.isDaytime)}
            <div><strong>${esc(p.name)}</strong><span>${esc(p.short)}</span></div>
            <div class="wx-next-n"><span class="wx-pt">${p.isDaytime ? 'High' : 'Low'} ${esc(deg(p.tempF))}</span>${popTag(p.pop)}</div></li>`).join('')}
        </ul>` : ''}
      </div>
      ${days.length ? `<ol class="wx-days" aria-label="Days ahead" tabindex="0">
        ${days.map((p) => `<li>
          <p class="wx-dname"><strong>${esc(fmt(p.start, { weekday: 'short' }))}</strong> <span>${esc(fmt(p.start, { month: 'short', day: 'numeric' }))}</span></p>
          <p class="wx-hilo">${weatherIcon(p.short)}<strong><span class="sr">High </span>${esc(deg(p.tempF))}</strong>${p.low !== null ? ` <span><span class="sr">Low </span>${esc(deg(p.low))}</span>` : ''}</p>
          <p class="wx-dcond">${esc(p.short)}</p>
          ${popTag(p.pop)}
        </li>`).join('')}
      </ol>
      <p class="wx-key-note">Bold is the day’s high, then the overnight low. ${DROP} is the chance of rain or snow.</p>` : ''}
    </div>
    <p class="wx-foot"><a href="/weather">Radar, full forecast and weather news →</a> <span>Source: <a href="${esc(LINKS.office)}" target="_blank" rel="noopener">National Weather Service, Boston/Norton</a></span></p>
  </section>`;
}

/** One card per kind of alert; places with different times are listed inside it, Boston's first. */
export function alertCard(g, tz) {
  const paras = (t) => esc(t).split(/\n{2,}/).map((p) => `<p>${p.replace(/\n/g, ' ')}</p>`).join('');
  const many = g.parts.length > 1;
  const details = g.parts.filter((a) => a.description || a.instruction);
  return `<article class="wx-alert wx-${esc(g.kind)}${g.boston ? ' wx-boston' : ''}">
    <p class="wx-alert-kind">${esc(KIND_LABEL[g.kind] || 'Alert')}${g.boston ? ' · Includes Boston' : ''}</p>
    <h3>${esc(g.event)}</h3>
    ${g.parts.map((a) => `<p class="wx-alert-when"><strong>${a.boston && many ? 'Boston area: ' : ''}${esc(a.boston && many ? alertWindow(a, tz) : alertWindow(a, tz).replace(/^./, (x) => x.toUpperCase()))}</strong></p>
    <p class="wx-alert-areas">${esc(a.areas.join(', '))}</p>`).join('')}
    ${g.otherStates ? '<p class="wx-help">Also covers parts of nearby states.</p>' : ''}
    ${details.length ? `<details><summary>Details and what to do</summary>${details.map((a) => `${details.length > 1 ? `<p class="wx-alert-more">${esc(a.boston ? 'Boston area' : a.areas.slice(0, 3).join(', '))}${!a.boston && a.areas.length > 3 ? ' and nearby' : ''}</p>` : ''}${paras(a.description)}${a.instruction ? `<h4>What to do</h4>${paras(a.instruction)}` : ''}`).join('')}</details>` : ''}
  </article>`;
}

/** Interactive radar: the past two hours, now, and the forecast up to 48 hours ahead (public/js/radar.js). */
export function radarSection(w, tz) {
  const next = nextPrecip(w?.forecast);
  const picture = (attr) => `<a href="${esc(LINKS.radar)}" target="_blank" rel="noopener"><img class="wx-radar" ${attr}="${esc(LINKS.radarImage)}" alt="National Weather Service radar loop for southern New England from the Boston (KBOX) radar" width="600" height="550"></a>`;
  const swatch = (colors) => `<i style="background:linear-gradient(90deg,${colors})"></i>`;
  return `<section class="wx-radar-sec" aria-labelledby="wx-radar-h">
    <h2 class="row-title" id="wx-radar-h">Live and future radar</h2>
    <div id="wx-radar" data-tz="${esc(tz)}" data-mode="past">
      <div class="wx-radar-live">
        <p class="wx-radar-status" role="status"></p>
        ${next ? `<p class="wx-radar-next"><strong>Next chance of rain or snow in Boston:</strong> ${esc(next.name)}, ${esc(next.pop)}% (National Weather Service forecast).</p>` : ''}
        <div class="wx-map" role="region" aria-label="Radar map of New England"></div>
        <div class="wx-radar-bar">
          <button type="button" class="wx-play" aria-label="Play the radar" disabled>Play</button>
          <button type="button" class="wx-now-btn" disabled>Now</button>
          <p class="wx-radar-when"><span class="wx-mode">Live</span><span class="wx-time">Loading radar…</span></p>
          <div class="wx-scrub">
            <input class="wx-range" type="range" min="0" max="1" value="0" step="1" aria-label="Radar time" disabled>
            <p class="wx-range-ends"><span>2 hours ago</span><span class="wx-range-end"></span></p>
          </div>
        </div>
        <ul class="wx-legend wx-legend-past" aria-label="Radar colors">
          <li>${swatch('#808cb0,#4a64a0')}Very light</li>
          <li>${swatch('#5fc8d8,#11d518,#095e09')}Light to moderate</li>
          <li>${swatch('#ffe200,#ff8000')}Heavy</li>
          <li>${swatch('#ff0000,#710000')}Very heavy or hail</li>
        </ul>
        <ul class="wx-legend wx-legend-forecast" aria-label="Forecast colors">
          <li>${swatch('#d6efd0,#31984f,#00441b,#ffc000')}Rain</li>
          <li>${swatch('#b5dcea,#2b8cbe,#083a7a')}Snow</li>
          <li>${swatch('#fde0d2,#ef3b2c,#67000d')}Freezing rain</li>
          <li>${swatch('#dadaeb,#807dba,#3f007d')}Sleet</li>
        </ul>
        <p class="wx-help"><strong>How to use it:</strong> press Play or drag the slider. The white part of the bar is real radar from the past two hours. The blue part is a forecast from a NOAA computer model, updated through the day; timing and place can change, so follow the alerts below. Use + and − to zoom. <a href="${esc(LINKS.radar)}" target="_blank" rel="noopener">Full NWS radar</a></p>
      </div>
      <div class="wx-radar-fallback">${picture('data-src')}
        <p class="wx-help">Loop from the NWS radar in Taunton, Mass. A blank map means no rain or snow is showing. <a href="${esc(LINKS.radar)}" target="_blank" rel="noopener">Open the interactive radar</a></p></div>
      <noscript><style>.wx-radar-live{display:none}</style>${picture('src')}</noscript>
    </div>
    <link rel="stylesheet" href="/vendor/leaflet/leaflet.css?v=1.9.4">
    <script src="/vendor/leaflet/leaflet.js?v=1.9.4" defer></script>
    <script src="/js/radar.js?v=1" defer></script>
  </section>`;
}

// ── Snow day odds (src/snow-day.js) ──

const SCHOOL_CLOSINGS = 'https://www.cbsnews.com/boston/tag/school-closings/';
const dayLabel = (day, opts = { weekday: 'short', month: 'short', day: 'numeric' }) => new Intl.DateTimeFormat('en-US', { timeZone: 'UTC', ...opts }).format(new Date(`${day}T12:00:00Z`));
const oddsClass = (o) => (o >= 50 ? 'sd-high' : o >= 30 ? 'sd-mid' : 'sd-low');
const inches = (n) => (n >= 0.5 ? `${n >= 10 ? Math.round(n) : n} in. of snow` : n > 0 ? 'A coating of snow' : 'No snow');

function oddsCell(m, tz) {
  if (!m) return '<td class="sd-cell sd-none">–<span class="sr"> not available yet</span></td>';
  if (!m.complete) return '<td class="sd-cell sd-none">Too early<span class="sd-note">The snow forecast does not reach this morning yet</span></td>';
  const notes = [inches(m.snow)];
  if (m.snow >= 0.5 && m.snowFrom && m.snowTo) notes.push(`${formatClock(m.snowFrom, tz)} to ${formatClock(m.snowTo, tz)}`);
  if (m.ice >= 0.02) notes.push(`ice ${m.ice} in.`);
  if (m.windChillF !== null && m.windChillF <= -15) notes.push(`wind chill ${m.windChillF}°`);
  return `<td class="sd-cell ${oddsClass(m.odds)}"><strong>${esc(m.odds)}%</strong> <span class="sd-label">${esc(oddsLabel(m.odds))}</span><span class="sd-note">${esc(notes.join(', '))}</span></td>`;
}

// Districts shown before the "Show more" button when no odds are in yet; the rest wait behind it.
const SD_PREVIEW = 6;
const sdTable = (rows, days, tz) => `<div class="sd-wrap" tabindex="0"><table class="sd-table">
      <thead><tr><th scope="col">District</th>${days.map((d) => `<th scope="col">${esc(dayLabel(d))}</th>`).join('')}</tr></thead>
      <tbody>${rows.map((r) => `<tr><th scope="row">${esc(r.name)}</th>${r.mornings.map((m) => oddsCell(m, tz)).join('')}</tr>`).join('')}</tbody>
    </table></div>`;

/** Snow day odds for MetroWest districts: top 6 as tiles (or a 6-row table before odds are in), the rest behind a button. */
export function snowDaySection(sd, tz) {
  if (!sd) return '';
  const help = `<details class="sd-how"><summary>How we work out the odds</summary>
    <p>For each district we read the National Weather Service hourly forecast for its town center and look at the snow expected from 3 PM the day before to 9 AM, snow still falling during the 4 to 9 AM drive, freezing rain and ice, and wind chills of 15 below or colder. Snow that stops by 8 PM counts for less, since plows have the night to clear roads.</p>
    <p>The odds cover a closing or a delayed opening. They are an estimate from the weather alone, refreshed about every 30 minutes, and they do not know about a district's buses, hills or past decisions yet. Mornings during the usual Massachusetts school vacations are skipped; check your district's own calendar.</p>
    <p><a href="${esc(LINKS.forecast)}" target="_blank" rel="noopener">NWS forecast</a> · <a href="${esc(SCHOOL_CLOSINGS)}" target="_blank" rel="noopener">Official closings and delays as districts announce them</a> · <a href="${esc(LINKS.roads)}" target="_blank" rel="noopener">Mass511 road conditions</a></p>
  </details>`;
  const head = `<h2 class="row-title" id="sd-h">Snow day odds: MetroWest schools</h2>`;
  if (!sd.days.length) {
    return `<section class="wx-sec sd" id="snow-day" aria-labelledby="sd-h">${head}
      <p class="wx-none">No school mornings in the next five days. Odds for the next school day, ${esc(dayLabel(sd.nextSchoolDay, { weekday: 'long', month: 'long', day: 'numeric' }))}, show here from five days before.</p>${help}</section>`;
  }
  if (!sd.ready) {
    return `<section class="wx-sec sd" id="snow-day" aria-labelledby="sd-h">${head}
      <p class="wx-none">Snow day odds are being worked out from the latest forecast. Check back in about 30 minutes.</p>${help}</section>`;
  }
  const first = sd.rows.map((r) => ({ name: r.name, m: r.mornings[0] })).filter((r) => r.m && r.m.complete).slice(0, 6);
  const tiles = first.length ? `<ul class="sd-tiles" aria-label="Highest odds for ${esc(dayLabel(sd.days[0], { weekday: 'long' }))}">${first.map((r) => `<li class="sd-tile ${oddsClass(r.m.odds)}">
      <span class="sd-tname">${esc(r.name)}</span><span class="sd-todds">${esc(r.m.odds)}%</span><span class="sd-tlabel">${esc(oddsLabel(r.m.odds))} · ${esc(inches(r.m.snow))}</span></li>`).join('')}</ul>` : '';
  return `<section class="wx-sec sd" id="snow-day" aria-labelledby="sd-h">${head}
    <p class="wx-help">Chance of a school closing or delay on ${esc(dayLabel(sd.days[0], { weekday: 'long', month: 'short', day: 'numeric' }))}, from the National Weather Service snow, ice and cold forecast. <strong>Not an official notice:</strong> districts announce closings themselves.${sd.newest ? ` Updated ${esc(formatClock(sd.newest, tz))}.` : ''}</p>
    ${tiles}
    ${tiles ? '' : sdTable(sd.rows.slice(0, SD_PREVIEW), sd.days, tz)}
    ${tiles || sd.rows.length > SD_PREVIEW ? `<details class="sd-all"><summary>${tiles ? `Show all ${esc(sd.rows.length)} districts${sd.days.length > 1 ? ` and ${esc(dayLabel(sd.days[1], { weekday: 'long' }))}` : ''}` : `Show ${esc(sd.rows.length - SD_PREVIEW)} more districts`}</summary>
    ${sdTable(tiles ? sd.rows : sd.rows.slice(SD_PREVIEW), sd.days, tz)}</details>` : ''}
    ${help}
  </section>`;
}

// ── The /weather page (redesign, Dec. 30, 2026): photo hero, hour-by-hour strip, snow day tiles,
// 7-day tiles, game day sports scores, radar, alerts and forecasters' notes as cards, weather news. ──

const HERO_NIGHT = { src: '/img/weather/zakim-bridge-night.jpg', alt: 'Boston skyline from the Zakim Bridge at night', credit: 'Shaheen Arif, Boston Daily', width: 1800, height: 1014 };
const firstSentence = (t = '') => (String(t).match(/^[^.]+\./) || [String(t)])[0].trim();
const dayName = (iso, tz) => new Intl.DateTimeFormat('en-US', { timeZone: tz, weekday: 'short' }).format(new Date(iso));
const hourName = (iso, tz) => new Intl.DateTimeFormat('en-US', { timeZone: tz, hour: 'numeric' }).format(new Date(iso));
const SCORE_CLASS = { Great: 'gd-great', Good: 'gd-good', Fair: 'gd-fair', Poor: 'gd-poor' };

/** The big top panel: temperature now over a real photo, Boston alerts as pills and four quick facts. */
export function heroSection(w, tz, { snowTop = 0 } = {}) {
  const c = w?.current;
  const periods = w?.forecast?.periods || [];
  const p0 = periods[0];
  const snowNow = /snow|flurr/i.test(`${c?.text || ''} ${p0?.short || ''}`);
  // Snowy weather shows Boston Common in the snow; any other weather, the city at night.
  const photo = snowNow
    ? { ...PHOTOS.skating, src: PHOTOS.skating.src.replace('/960px-', '/1280px-'), credit: `${PHOTOS.skating.credit}, Wikimedia Commons (${PHOTOS.skating.license})`, width: 1280, height: 960 }
    : HERO_NIGHT;
  const high = periods.find((p) => p.isDaytime)?.tempF;
  const low = periods.find((p) => !p.isDaytime)?.tempF;
  const next = nextPrecip(w?.forecast);
  const facts = [
    c && c.feelsF !== null ? ['Feels like', deg(c.feelsF)] : null,
    c && c.windMph !== null ? ['Wind', c.windMph ? `${c.windDir} ${c.windMph} mph` : 'Calm'] : null,
    high !== undefined || low !== undefined ? ['High / low', `${deg(high)} / ${deg(low)}`] : null,
    next ? ['Rain or snow', `${next.pop}% ${next.name}`] : ['Rain or snow', 'None in sight'],
  ].filter(Boolean);
  const alerts = bostonAlerts(w?.alerts || []).slice(0, 2);
  return `<section class="wxr-hero" aria-labelledby="wxr-now">
    <img class="wxr-hero-img" src="${esc(photo.src)}" alt="${esc(photo.alt)}" width="${esc(photo.width)}" height="${esc(photo.height)}" fetchpriority="high">
    <div class="wxr-hero-in">
      <div class="wxr-hero-main">
        ${alerts.map((a) => `<a class="wxr-pill wxr-pill-${esc(a.kind)}" href="#alerts">${esc(a.event)} · ${esc(alertWindow(a, tz))}</a>`).join('')}
        ${snowTop >= 30 ? `<a class="wxr-pill wxr-pill-snow" href="#snow-day">Snow day odds up to ${esc(snowTop)}%</a>` : ''}
        <h2 class="sr" id="wxr-now">Boston weather now</h2>
        ${c ? `<p class="wxr-temp">${esc(deg(c.tempF))}<span class="sr"> Fahrenheit</span></p>
        <p class="wxr-cond">${weatherIcon(c.text, isDaylight())}${esc(c.text || 'Now')}</p>` : `<p class="wxr-cond">${esc(p0?.short || 'Forecast')}</p>`}
        ${p0 ? `<p class="wxr-sum"><strong>${esc(p0.name)}:</strong> ${esc(firstSentence(p0.detail || p0.short))}</p>` : ''}
      </div>
      ${facts.length ? `<dl class="wxr-facts">${facts.map(([k, v]) => `<div><dt>${esc(k)}</dt><dd>${esc(v)}</dd></div>`).join('')}</dl>` : ''}
    </div>
    <p class="wxr-credit">Photo: ${esc(photo.credit)}${photo.page ? ` · <a href="${esc(photo.page)}" target="_blank" rel="noopener">source</a>` : ''} · Now at Logan Airport${w?.fetchedAt ? `, updated ${esc(formatClock(w.fetchedAt, tz))}` : ''}</p>
  </section>`;
}

/** The next 12 hours as a swipeable strip. */
export function hourlySection(w, tz, now = Date.now()) {
  const hours = (w?.hourly || []).filter((h) => Date.parse(h.start) + 3600000 > now).slice(0, 12);
  if (!hours.length) return '';
  return `<section class="wxr-card" aria-labelledby="wxr-hr-h">
    <h2 class="wxr-h" id="wxr-hr-h">Next 12 hours</h2>
    <ol class="wxr-hours" tabindex="0" aria-label="Hour by hour">${hours.map((h, i) => `<li${i === 0 ? ' class="wxr-hnow"' : ''}>
      <span class="wxr-hname">${i === 0 ? 'Now' : esc(hourName(h.start, tz))}</span>
      ${weatherIcon(h.short, h.isDaytime)}
      <span class="wxr-htemp">${esc(deg(h.tempF))}</span>
      <span class="wxr-hpop">${h.pop >= 10 ? `${esc(h.pop)}%<span class="sr"> chance of rain or snow</span>` : '<span class="sr">dry</span>'}</span>
      <span class="sr">${esc(h.short)}</span>
    </li>`).join('')}</ol>
  </section>`;
}

/** The week as tiles: each day's high with the night's low, icon and chance of rain or snow. */
export function weekSection(w, tz) {
  const periods = w?.forecast?.periods || [];
  if (!periods.length) return '';
  const tiles = [];
  periods.forEach((p, i) => {
    if (p.isDaytime) tiles.push({ name: i === 0 ? 'Today' : dayName(p.start, tz), short: p.short, hi: p.tempF, lo: periods[i + 1] && !periods[i + 1].isDaytime ? periods[i + 1].tempF : null, pop: Math.max(p.pop || 0, periods[i + 1]?.pop || 0), day: true, detail: p.detail });
    else if (i === 0) tiles.push({ name: 'Tonight', short: p.short, hi: null, lo: p.tempF, pop: p.pop || 0, day: false, detail: p.detail });
  });
  return `<section class="wxr-card" aria-labelledby="wxr-wk-h">
    <h2 class="wxr-h" id="wxr-wk-h">7 days</h2>
    <ol class="wxr-week" tabindex="0">${tiles.slice(0, 7).map((t) => `<li title="${esc(t.detail || t.short)}">
      <span class="wxr-dname">${esc(t.name)}</span>
      ${weatherIcon(t.short, t.day)}
      <span class="wxr-dshort">${esc(t.short)}</span>
      <span class="wxr-dtemps">${t.hi !== null ? `<strong><span class="sr">High </span>${esc(deg(t.hi))}</strong>` : ''}${t.lo !== null ? ` <span><span class="sr">Low </span>${esc(deg(t.lo))}</span>` : ''}</span>
      <span class="wxr-hpop">${t.pop >= 10 ? `${esc(t.pop)}%<span class="sr"> chance of rain or snow</span>` : ''}</span>
    </li>`).join('')}</ol>
    <p class="wxr-note">Bold is the high, then the low. The percent is the chance of rain or snow. <a href="${esc(LINKS.forecast)}" target="_blank" rel="noopener">Full NWS forecast</a></p>
  </section>`;
}

/** Game day weather: a card per sport with a real photo, a score out of 10 and the best two hours. */
export function gameDaySection(cards) {
  if (!cards?.length) return '';
  const credits = cards.map((c) => c.photo).filter(Boolean);
  return `<section class="wxr-game" aria-labelledby="wxr-gd-h">
    <div class="wxr-game-head"><h2 class="wxr-h wxr-h-big" id="wxr-gd-h">Game day weather</h2>
      <p>A score out of 10 and the best two hours to go, from the National Weather Service hourly forecast.</p></div>
    <div class="wxr-gd-grid">${cards.map((c) => {
      const r = c.result;
      return `<article class="wxr-gd ${r ? SCORE_CLASS[r.label] : 'gd-none'}">
        <div class="wxr-gd-photo">${c.photo ? `<img src="${esc(c.photo.src)}" alt="${esc(c.photo.alt)}" width="960" height="640" loading="lazy" decoding="async">` : ''}
          ${r ? `<p class="wxr-gd-score"><strong>${esc(r.score)}</strong>/10 <span>${esc(r.label)}</span></p>` : ''}</div>
        <div class="wxr-gd-body">
          <h3>${esc(c.name)}</h3>
          <p class="wxr-gd-where">${esc(c.where)}</p>
          ${r ? `<p class="wxr-gd-best">${r.score >= 4 ? `Best: ${esc(r.best)} ${esc(r.when.toLowerCase())}` : `${esc(r.when)}: not a good day for it`}</p>
          <p class="wxr-gd-stats">${esc(deg(r.tempF))}${r.feelsF !== r.tempF ? `, feels ${esc(deg(r.feelsF))}` : ''} · Wind ${esc(r.windMph ?? '–')} mph · ${esc(r.pop || 0)}% rain or snow</p>`
            : '<p class="wxr-gd-stats">Forecast loading. Check back in a few minutes.</p>'}
        </div>
      </article>`;
    }).join('')}</div>
    <details class="wxr-how"><summary>How the scores work, and photo credits</summary>
      <p>Each hour gets a score out of 10 for that sport: temperature, wind, wind chill and the chance of rain or snow all count, weighted for what matters most (wind for golf and cycling, slush for skiing, cold for fans in the stands). The card shows the best two hours in that sport's usual hours. Courses, slopes and rinks set their own opening times, so check with them before you go.</p>
      <p>Photos: ${credits.map((p) => `<a href="${esc(p.page)}" target="_blank" rel="noopener">${esc(p.credit)}</a> (<a href="${esc(p.licenseUrl)}" target="_blank" rel="noopener license">${esc(p.license)}</a>)`).join(', ')}, via Wikimedia Commons, resized.</p>
    </details>
  </section>`;
}

/** Forecasters' notes as one card: the first key message, the rest folded away. */
function forecastersCard(d, tz) {
  if (!d) return '';
  const first = d.keyMessages[0] || d.changed || d.synopsis;
  const rest = d.keyMessages.slice(1);
  return `<section class="wxr-card wxr-notes" aria-labelledby="wx-sys-h">
    <p class="wxr-kicker">Forecasters are watching</p>
    <h2 class="wxr-h" id="wx-sys-h">Weather systems</h2>
    <p>${esc(first)}</p>
    ${rest.length || (d.changed && d.keyMessages.length) ? `<details><summary>More from the forecasters</summary>
      ${d.changed && d.keyMessages.length ? `<p><strong>What has changed:</strong> ${esc(d.changed)}</p>` : ''}
      ${rest.length ? `<ul>${rest.map((m) => `<li>${esc(m)}</li>`).join('')}</ul>` : ''}
    </details>` : ''}
    <p class="wxr-note">NWS Boston/Norton${d.issued ? `, ${esc(formatDateTime(d.issued, tz))}` : ''}. <a href="${esc(LINKS.discussion)}" target="_blank" rel="noopener">Full discussion</a></p>
  </section>`;
}

/** /weather: the redesigned page. */
export async function weatherPage(env, ctx = null) {
  const db = env.DB;
  const site = SITE(env);
  const tz = site.tz;
  const chrome = await loadChrome(env);
  const [w, { results: news }, snowDay] = await Promise.all([
    getWeather(env, ctx),
    db.prepare(`SELECT s.id, s.slug, s.lane, s.type, s.section_slug, s.headline, s.dek, substr(s.body, 1, 600) AS body, s.hero_image_url, s.hero_image_rights,
        s.disclosure_label, s.published_at, s.last_updated_at, s.corrected_at, sec.name AS section_name
      FROM stories s JOIN sections sec ON sec.slug = s.section_slug
      WHERE s.lane = 'newsroom' AND s.status IN ${PUBLIC} AND s.section_slug = 'weather'
      ORDER BY COALESCE(s.corrected_at, s.last_updated_at, s.published_at) DESC LIMIT 12`).all(),
    // Snow day odds show from November through April.
    inSeason() ? getSnowDay(env).catch((err) => { console.error('snow day', err); return null; }) : null,
  ]);
  const activityHourly = await getActivityForecasts(env, w?.hourly).catch((err) => { console.error('activities', err); return { boston: w?.hourly || null }; });
  const sdTop = Math.max(0, ...(snowDay?.rows || []).flatMap((r) => r.mornings.map((m) => (m?.complete ? m.odds : 0))));
  const seenImages = new Set();
  const alerts = w?.alerts || [];

  const body = `
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@600;700;800&amp;display=swap">
  <div class="wxr">
  <div class="wxr-top"><h1>Boston Weather</h1>
    <p>Alerts, the hour-by-hour and 7-day forecast, snow day odds, game day scores, radar and weather news, from the National Weather Service office in Norton, Mass.</p></div>
  ${w ? heroSection(w, tz, { snowTop: sdTop }) : emptyState('The weather could not be loaded just now. Check the National Weather Service directly.', `<p><a class="button" href="${esc(LINKS.forecast)}" target="_blank" rel="noopener">Boston forecast at weather.gov</a></p>`)}
  ${hourlySection(w, tz)}
  ${snowDay ? `<div class="wxr-card wxr-dark">${snowDaySection(snowDay, tz)}</div>` : ''}
  ${weekSection(w, tz)}
  ${gameDaySection(gameDay(activityHourly))}
  <div class="wxr-card">${radarSection(w, tz)}</div>
  <div class="wxr-duo">
    <section class="wxr-card wxr-alerts" id="alerts" aria-labelledby="wx-alerts-h">
      <p class="wxr-kicker">Massachusetts</p>
      <h2 class="wxr-h" id="wx-alerts-h">Weather alerts</h2>
      ${!w ? `<p class="wx-none"><a href="${esc(LINKS.alerts)}" target="_blank" rel="noopener">Massachusetts alerts at weather.gov</a></p>`
        : alerts.length ? groupAlerts(alerts).map((g) => alertCard(g, tz)).join('')
        : '<p class="wxr-ok">No weather alerts are in effect for Massachusetts right now.</p>'}
      <details class="wxr-how"><summary>Warning, watch or advisory?</summary><p>A <strong>warning</strong> means dangerous weather is happening or about to: act now. A <strong>watch</strong> means it could happen: get ready. An <strong>advisory</strong> means weather that is a nuisance but can still be risky. <a href="https://www.weather.gov/safety/" target="_blank" rel="noopener">NWS safety tips</a></p></details>
    </section>
    ${forecastersCard(w?.discussion, tz)}
  </div>
  <section class="wxr-news" aria-labelledby="wx-news-h">
    <h2 class="wxr-h wxr-h-big" id="wx-news-h">Weather news</h2>
    ${news.length ? `<div class="row-cards">${news.map((s) => storyCard(s, { size: 'm', tz, seenImages, showSection: false })).join('')}</div>`
      : '<p class="wx-none">Weather stories from Boston Daily will appear here, newest first.</p>'}
  </section>
  <div class="wxr-duo">
    <section class="wxr-card wx-links" aria-labelledby="wx-links-h">
      <h2 class="wxr-h" id="wx-links-h">Helpful links</h2>
      <ul>
        <li><a href="${esc(LINKS.office)}" target="_blank" rel="noopener">NWS Boston/Norton office</a></li>
        <li><a href="${esc(LINKS.forecast)}" target="_blank" rel="noopener">Hour-by-hour Boston forecast</a></li>
        <li><a href="${esc(LINKS.alerts)}" target="_blank" rel="noopener">All Massachusetts alerts</a></li>
        <li><a href="${esc(LINKS.roads)}" target="_blank" rel="noopener">Mass511 road conditions</a></li>
        <li><a href="https://www.mbta.com/alerts" target="_blank" rel="noopener">MBTA service alerts</a></li>
        <li><a href="${esc(LINKS.mema)}" target="_blank" rel="noopener">Massachusetts Emergency Management Agency</a></li>
      </ul>
      <p class="wx-help">In an emergency, call 911. To report a power outage, contact your electric company (Eversource or National Grid).</p>
    </section>
    <div class="wxr-card">${subscribeBox({ local: true })}</div>
  </div>
  </div>`;

  return html(layout(env, chrome, {
    title: 'Boston Weather: Alerts, Forecast and Weather News',
    description: 'Boston weather today: National Weather Service alerts for Massachusetts, hour-by-hour and 7-day forecasts, snow day odds, game day scores, radar and weather news.',
    canonical: '/weather',
    active: 'weather',
    body,
  }));
}
