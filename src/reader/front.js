// Front-page building blocks (new look, Jan. 2027): the weather and newsletter strip, story pick helpers,
// "Your town" beside the Massachusetts guides, the 1st Amendment / I Am Jane Doe row and the news desks.
import { esc, sectionPath } from '../util.js';
import { alertStrip } from './weather.js';
import { isDaylight, weatherIcon } from './weather-icons.js';
import { storyStamp } from './components.js';

/** A story has a picture only when its usage rights are recorded. */
export const hasPic = (s) => !!(s?.hero_image_url && s.hero_image_rights);

/**
 * The lead runs with a large photo. When the automatic lead has no picture, the first Local story that does takes
 * its place and the old lead moves to the top of the list. A lead the editor flagged (is_lead_candidate) is never moved.
 */
export function leadWithPicture(lead, top, isLocal) {
  if (!lead || hasPic(lead) || lead.is_lead_candidate) return { lead, top };
  const i = top.findIndex((s) => hasPic(s) && isLocal(s));
  if (i < 0) return { lead, top };
  return { lead: top[i], top: [lead, ...top.slice(0, i), ...top.slice(i + 1)] };
}

/** Takes up to `n` stories that are not placed yet and whose picture is not on the page yet; marks them as placed. */
export function takePictured(list, n, placed, seenImages) {
  const out = [];
  for (const s of list) {
    if (out.length === n) break;
    if (placed.has(s.id) || !hasPic(s) || seenImages.has(s.hero_image_url)) continue;
    if (out.some((x) => x.hero_image_url === s.hero_image_url || x.id === s.id)) continue;
    out.push(s);
  }
  for (const s of out) placed.add(s.id);
  return out;
}

const deg = (f) => `${f}°`;

/** Newsletter form in one line. It signs up for the daily morning edition; /newsletters has every option. */
export function quickSubscribe(id) {
  return `<form class="quick-sub" method="post" action="/subscribe">
      <label for="${esc(id)}"><strong>Morning edition, free</strong> <a href="/newsletters">What you get</a></label>
      <span class="quick-sub-row"><input id="${esc(id)}" type="email" name="email" required placeholder="Your email" autocomplete="email">
      <input type="hidden" name="daily" value="1">
      <input type="text" name="company_site" class="hp" tabindex="-1" autocomplete="off" aria-hidden="true">
      <button class="button" type="submit">Sign up</button></span>
    </form>`;
}

/** Slim strip under the menu: weather now, what is next, any Boston alert, and the newsletter form. */
export function frontStrip(w, tz) {
  const c = w?.current;
  const next = (w?.forecast?.periods || []).filter((p) => p.tempF !== null && p.tempF !== undefined).slice(0, 2);
  const now = c && c.tempF !== null && c.tempF !== undefined
    ? `${weatherIcon(c.text, isDaylight())}<strong class="strip-temp">${esc(deg(c.tempF))}</strong><span>${esc(c.text || 'Now')} in Boston${next.length ? `<span class="strip-next">. ${next.map((p) => `${esc(p.name)} ${esc(deg(p.tempF))}`).join(', ')}</span>` : ''}</span>` : '';
  return `<div class="front-strip bleed">
    <div class="strip-row">
      <p class="strip-wx">${now}<a href="/weather">Radar and forecast</a></p>
      ${quickSubscribe('strip-email')}
    </div>
    ${alertStrip(w, tz)}
  </div>`;
}

/** The newest stories, each with its picture when it has one that is not on the page yet. */
export function latestRow(stories, tz, title = 'Latest', seenImages = new Set()) {
  if (!stories.length) return '';
  const thumb = (s) => {
    if (!hasPic(s) || seenImages.has(s.hero_image_url)) return '';
    seenImages.add(s.hero_image_url);
    return `<a class="latest-pic" href="/story/${esc(s.slug)}" tabindex="-1" aria-hidden="true"><img src="${esc(s.hero_image_url)}" alt="${esc(s.headline)}" width="480" height="270" loading="lazy" decoding="async"></a>`;
  };
  return `<section class="front-latest" aria-labelledby="latest-h">
    <h2 class="front-small-h" id="latest-h">${esc(title)}</h2>
    <ul>${stories.map((s) => `<li>${thumb(s)}<div><a href="/story/${esc(s.slug)}">${esc(s.headline)}</a> ${storyStamp(s, tz)}</div></li>`).join('')}</ul>
  </section>`;
}

export const TOWN_SLUGS = ['hopkinton', 'holliston', 'sherborn', 'millis'];

/** "Your town": each town's page and its living guide. */
export function townsBox(sections, guides) {
  const towns = TOWN_SLUGS.map((slug) => sections.find((s) => s.slug === slug)).filter(Boolean);
  if (!towns.length) return '';
  return `<section class="towns-box" id="towns" aria-labelledby="towns-h">
    <h2 class="front-h" id="towns-h">Your town</h2>
    <p class="front-sub">News, meetings and a living guide for each town.</p>
    <ul>${towns.map((t) => {
      const guide = guides.find((g) => g.group === 'towns' && g.slug.endsWith(`-${t.slug}`));
      return `<li><a class="town-name" href="${esc(sectionPath(t.slug))}">${esc(t.name)}</a>${guide ? `<a class="town-guide" href="/story/${esc(guide.slug)}" aria-label="${esc(guide.label)}: town guide">Town guide</a>` : ''}</li>`;
    }).join('')}</ul>
  </section>`;
}

/** 1st Amendment columns beside the I Am Jane Doe box. */
export function voicesRow(stories, sections) {
  const opinion = sections.find((s) => s.slug === 'opinion');
  const jane = sections.find((s) => s.slug === 'i-am-jane-doe');
  if (!opinion && !jane) return '';
  return `<section class="front-block voices" aria-labelledby="voices-h">
    ${opinion ? `<div class="front-block-head"><h2 class="front-h" id="voices-h"><a href="/section/opinion">${esc(opinion.name)}</a></h2>
      <a class="button button-brick" href="/section/opinion">Have your say</a></div>` : '<h2 class="sr" id="voices-h">Voices</h2>'}
    <div class="voices-grid">
      ${stories.map((s) => `<article><a href="/story/${esc(s.slug)}" tabindex="-1" aria-hidden="true"><img src="${esc(s.hero_image_url)}" alt="${esc(s.headline)}" width="640" height="360" loading="lazy" decoding="async"></a>
        <h3><a href="/story/${esc(s.slug)}">${esc(s.headline)}</a></h3></article>`).join('')}
      ${jane ? `<article class="jane-box"><div><h3><a href="/section/i-am-jane-doe">${esc(jane.name)}</a></h3>
        <p>News updated every day, Jane Doe TV, and a place to comment and share.</p></div>
        <a class="jane-more" href="/section/i-am-jane-doe">Read the page</a></article>` : ''}
    </div>
  </section>`;
}

/** One column of headlines per desk. `desks` is [{ name, href, stories }]. */
export function desksGrid(desks) {
  const list = desks.filter((d) => d.stories.length);
  if (!list.length) return '';
  return `<section class="front-block desks" aria-label="More news">${list.map((d) => `<div>
      <h2 class="desk-h">${d.href ? `<a href="${esc(d.href)}">${esc(d.name)}</a>` : esc(d.name)}</h2>
      <ul>${d.stories.map((s) => `<li><a href="/story/${esc(s.slug)}">${esc(s.headline)}</a></li>`).join('')}</ul>
    </div>`).join('')}</section>`;
}
