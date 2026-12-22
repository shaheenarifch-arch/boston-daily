// Weather on the reader site: the home-page box and the /weather page.
// Data: National Weather Service (src/weather.js). No ads, products or partner offers here.
import { esc, html, formatDateTime, formatClock, localDate } from '../util.js';
import { LINKS, bostonAlerts, getWeather } from '../weather.js';
import { layout, loadChrome } from './layout.js';
import { SITE, storyCard, emptyState } from './components.js';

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

/** The home-page weather box: now, the next periods, alerts and a link to /weather. */
export function weatherBox(w, tz) {
  if (!w || (!w.current && !w.forecast)) return '';
  const c = w.current;
  const periods = w.forecast?.periods || [];
  // Today/Tonight first, then the next three daytime periods.
  const first = periods.slice(0, 2);
  const days = periods.slice(2).filter((p) => p.isDaytime).slice(0, 3);
  const nights = Object.fromEntries(periods.filter((p) => !p.isDaytime).map((p) => [localDate(new Date(p.start), tz), p.tempF]));
  return `<section class="wx-box" aria-labelledby="wx-h">
    <div class="wx-head">
      <h2 class="col-label" id="wx-h"><a href="/weather">Boston weather</a></h2>
      ${w.fetchedAt ? `<span class="wx-updated">Updated ${esc(formatClock(w.fetchedAt, tz))}</span>` : ''}
    </div>
    ${alertStrip(w, tz)}
    <div class="wx-grid">
      ${c ? `<div class="wx-now">
        <p class="wx-temp">${esc(deg(c.tempF))}<span>F</span></p>
        <p class="wx-cond">${esc(c.text || 'Now')}</p>
        <p class="wx-small">${c.feelsF !== null && c.feelsF !== c.tempF ? `Feels like ${esc(deg(c.feelsF))} · ` : ''}${c.windMph !== null ? `Wind ${esc(c.windDir)} ${esc(c.windMph)} mph${c.gustMph ? `, gusts ${esc(c.gustMph)}` : ''}` : ''}</p>
        <p class="wx-small">At Logan Airport</p>
      </div>` : ''}
      <ul class="wx-periods">
        ${first.map((p) => `<li><strong>${esc(p.name)}</strong> <span class="wx-pt">${esc(deg(p.tempF))}</span> <span>${esc(p.short)}${p.pop ? `, ${esc(p.pop)}% chance of rain or snow` : ''}</span></li>`).join('')}
      </ul>
      ${days.length ? `<ul class="wx-days">
        ${days.map((p) => `<li><strong>${esc(p.name)}</strong><span class="wx-pt">${esc(deg(p.tempF))}${nights[localDate(new Date(p.start), tz)] !== undefined ? ` / ${esc(deg(nights[localDate(new Date(p.start), tz)]))}` : ''}</span><span>${esc(p.short)}</span>${p.pop ? `<span class="wx-pop">${esc(p.pop)}%</span>` : ''}</li>`).join('')}
      </ul>` : ''}
    </div>
    <p class="wx-foot"><a href="/weather">Full forecast, alerts and weather news →</a> <span>Source: <a href="${esc(LINKS.office)}" target="_blank" rel="noopener">National Weather Service, Boston/Norton</a></span></p>
  </section>`;
}

function alertCard(a, tz) {
  const paras = (t) => esc(t).split(/\n{2,}/).map((p) => `<p>${p.replace(/\n/g, ' ')}</p>`).join('');
  return `<article class="wx-alert wx-${esc(a.kind)}${a.boston ? ' wx-boston' : ''}">
    <p class="wx-alert-kind">${esc(KIND_LABEL[a.kind] || 'Alert')}${a.boston ? ' · Includes Boston' : ''}</p>
    <h3>${esc(a.event)}</h3>
    <p class="wx-alert-when">${esc(alertWindow(a, tz))}</p>
    <p class="wx-alert-areas"><strong>Areas:</strong> ${esc(a.areas.join(', '))}</p>
    ${a.description || a.instruction ? `<details><summary>Details and what to do</summary>${paras(a.description)}${a.instruction ? `<h4>What to do</h4>${paras(a.instruction)}` : ''}</details>` : ''}
  </article>`;
}

/** /weather: alerts, weather systems, 7-day forecast, radar and weather news. */
export async function weatherPage(env, ctx = null) {
  const db = env.DB;
  const site = SITE(env);
  const tz = site.tz;
  const chrome = await loadChrome(env);
  const [w, { results: news }] = await Promise.all([
    getWeather(env, ctx),
    db.prepare(`SELECT s.id, s.slug, s.lane, s.type, s.section_slug, s.headline, s.dek, substr(s.body, 1, 600) AS body, s.hero_image_url, s.hero_image_rights,
        s.disclosure_label, s.published_at, s.last_updated_at, s.corrected_at, sec.name AS section_name
      FROM stories s JOIN sections sec ON sec.slug = s.section_slug
      WHERE s.lane = 'newsroom' AND s.status IN ${PUBLIC} AND s.section_slug = 'weather'
      ORDER BY COALESCE(s.corrected_at, s.last_updated_at, s.published_at) DESC LIMIT 12`).all(),
  ]);
  const seenImages = new Set();
  const alerts = w?.alerts || [];
  const periods = w?.forecast?.periods || [];
  const d = w?.discussion;
  const c = w?.current;

  const body = `
  <div class="page-head"><h1>Boston Weather</h1>
    <p class="page-sub">Alerts, the week's forecast and weather news for Boston and Massachusetts, from the National Weather Service office in Norton, Mass.${w?.fetchedAt ? ` Updated ${esc(formatDateTime(w.fetchedAt, tz))}; refreshed about every 15 minutes.` : ''}</p></div>
  ${alertStrip(w, tz, { link: false })}
  <div class="wx-page">
    <div class="wx-main">
      <section class="wx-sec" id="alerts" aria-labelledby="wx-alerts-h">
        <h2 class="row-title" id="wx-alerts-h">Weather alerts in Massachusetts</h2>
        <p class="wx-help">A <strong>warning</strong> means dangerous weather is happening or about to: act now. A <strong>watch</strong> means it could happen: get ready. An <strong>advisory</strong> means weather that is a nuisance but can still be risky. <a href="https://www.weather.gov/safety/" target="_blank" rel="noopener">NWS safety tips</a></p>
        ${!w ? emptyState('Weather alerts could not be loaded just now. Check the National Weather Service directly.', `<p><a class="button" href="${esc(LINKS.alerts)}" target="_blank" rel="noopener">Massachusetts alerts at weather.gov</a></p>`)
          : alerts.length ? alerts.map((a) => alertCard(a, tz)).join('')
          : `<p class="wx-none">No weather alerts are in effect for Massachusetts right now.</p>`}
      </section>

      ${d ? `<section class="wx-sec" aria-labelledby="wx-sys-h">
        <h2 class="row-title" id="wx-sys-h">Weather systems: what forecasters are watching</h2>
        ${d.changed ? `<p class="wx-changed"><strong>What has changed:</strong> ${esc(d.changed)}</p>` : ''}
        ${d.keyMessages.length ? `<ul class="wx-key">${d.keyMessages.map((m) => `<li>${esc(m)}</li>`).join('')}</ul>` : ''}
        ${d.synopsis ? `<p>${esc(d.synopsis)}</p>` : ''}
        <p class="wx-help">From the NWS Boston/Norton forecasters' discussion${d.issued ? `, issued ${esc(formatDateTime(d.issued, tz))}` : ''}. <a href="${esc(LINKS.discussion)}" target="_blank" rel="noopener">Read the full forecast discussion</a></p>
      </section>` : ''}

      <section class="wx-sec" aria-labelledby="wx-fc-h">
        <h2 class="row-title" id="wx-fc-h">7-day forecast for Boston</h2>
        ${c ? `<p class="wx-nowline"><strong>Now at Logan Airport:</strong> ${esc(deg(c.tempF))}F, ${esc(c.text || '')}${c.feelsF !== null && c.feelsF !== c.tempF ? `, feels like ${esc(deg(c.feelsF))}` : ''}${c.windMph !== null ? `. Wind ${esc(c.windDir)} ${esc(c.windMph)} mph${c.gustMph ? `, gusts ${esc(c.gustMph)} mph` : ''}` : ''}${c.humidity !== null ? `. Humidity ${esc(c.humidity)}%` : ''}.</p>` : ''}
        ${periods.length ? `<ol class="wx-week">${periods.map((p) => `<li class="${p.isDaytime ? 'wx-day' : 'wx-night'}">
          <p class="wx-pname">${esc(p.name)}</p>
          <p class="wx-ptemp">${p.isDaytime ? 'High' : 'Low'} ${esc(deg(p.tempF))}${p.pop ? ` · ${esc(p.pop)}% chance of rain or snow` : ''}</p>
          <p>${esc(p.detail || p.short)}</p>
        </li>`).join('')}</ol>`
          : emptyState('The forecast could not be loaded just now.', `<p><a class="button" href="${esc(LINKS.forecast)}" target="_blank" rel="noopener">Boston forecast at weather.gov</a></p>`)}
      </section>

      <section class="wx-sec" aria-labelledby="wx-news-h">
        <h2 class="row-title" id="wx-news-h">Weather news</h2>
        ${news.length ? `<div class="row-cards">${news.map((s) => storyCard(s, { size: 'm', tz, seenImages, showSection: false })).join('')}</div>`
          : '<p class="wx-none">Weather stories from Boston Daily will appear here, newest first.</p>'}
      </section>
    </div>

    <aside class="wx-rail">
      <section class="wx-sec" aria-labelledby="wx-radar-h">
        <h2 class="col-label" id="wx-radar-h">Radar</h2>
        <a href="${esc(LINKS.radar)}" target="_blank" rel="noopener"><img class="wx-radar" src="${esc(LINKS.radarImage)}" alt="Live National Weather Service radar loop for southern New England from the Boston (KBOX) radar" width="600" height="550" loading="lazy" decoding="async"></a>
        <p class="wx-help">Live loop from the NWS radar in Taunton, Mass. Green and blue show light rain or snow; orange and red show heavy rain. <a href="${esc(LINKS.radar)}" target="_blank" rel="noopener">Open the interactive radar</a></p>
      </section>
      <section class="wx-sec wx-links" aria-labelledby="wx-links-h">
        <h2 class="col-label" id="wx-links-h">Helpful links</h2>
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
    </aside>
  </div>`;

  return html(layout(env, chrome, {
    title: 'Boston Weather: Alerts, Forecast and Weather News',
    description: 'Boston weather today: National Weather Service alerts for Massachusetts, the 7-day Boston forecast, radar and weather news from Boston Daily.',
    canonical: '/weather',
    active: 'weather',
    body,
  }));
}
