// Old story addresses that now lead somewhere else. Used only when the old story is no longer published,
// so putting a story back online also switches its forwarding off.
// Why 301: https://developers.google.com/search/docs/crawling-indexing/301-redirects
const story = (slug) => `/story/${slug}`;
export const MOVED = {
  'hopkinton-public-schools-joins-national-lawsuit-against-social-media-companies-over-studen': story('hopkinton-public-schools-join-social-media-lawsuit-december-2026'),
  'hopkinton-schools-propose-74-million-budget-for-fy28-pause-high-school-heating-project-for': story('hopkinton-school-committee-proposes-74-million-fy2028-budget-charleswood-school-e-waste-december-2026'),
  'boston-how-to-heating-help-heap-2026-2027-income-limits-680-oil-relief': story('massachusetts-heap-home-heating-assistance-2026-2027'),
  'nvidia-board-reinstates-jensen-huang-ceo-eleven-days-after-resignation': story('nvidia-reinstates-jensen-huang-ceo-after-trump-intervention'),
  'supreme-court-rnc-v-mi-familia-vota-arizona-proof-of-citizenship-voting-law-argument-december-8-2026': story('supreme-court-rnc-v-mi-familia-vota-argument-december-8-2026-arizona-proof-of-citizenship-voter-rolls-justices-split'),
  'trump-5000-dividend-checks-midterms-cost-congress': story('trump-5000-checks-promise-cost-congress-explainer'),
  'house-vote-ai-chip-export-controls-china-december-21-2026-overwatch-chip-security-match-act': story('house-passes-export-controls-modernization-act-331-0-december-21-2026-ai-chips-china-trump-desk'),
  'mit-spinout-concerto-biosciences-kchip-microbes-75-million-combinations-eczema': story('concerto-biosciences-mit-kchip-microbe-combinations-machine-learning-startup'),
  'boston-weather-flood-watch-christmas-eve-storm-december-23-25-2026-rain-totals-wind-gusts': story('boston-weather-christmas-eve-storm-timing-wind-advisory-flood-watch-december-24-25-2026-next-storm-december-28'),
  'boston-weather-wind-advisory-flood-watch-coastal-flood-advisory-christmas-eve-december-24-2026': story('boston-weather-christmas-eve-storm-timing-wind-advisory-flood-watch-december-24-25-2026-next-storm-december-28'),
  'boston-christmas-eve-storm-2026-heavy-rain-2-4-inches-wind-gusts-55-mph-flooding': story('boston-weather-christmas-eve-storm-timing-wind-advisory-flood-watch-december-24-25-2026-next-storm-december-28'),
  'celtics-host-heat-christmas-day-december-25-2026-td-garden-tatum-giannis-10-game-win-streak': '/section/nba',
  'boston-weather-christmas-day-storm-ends-river-flooding-next-storm-monday-december-28-2026': story('boston-weather-noreaster-monday-december-28-2026-flood-watch-high-wind-watch-gusts-60-mph'),
  'whats-on-in-boston-december-25-to-31-2026-first-night-50th-new-years-eve-fireworks-snowport-celtics': story('whats-on-in-boston-december-26-2026-to-january-1-2027-bruins-shen-yun-celtics-first-night'),
  'massachusetts-marijuana-drive-thru-rules-cannabis-control-commission-what-retailers-must-do-age-checks-2026': '/section/local',
  'boston-weather-high-wind-warning-monday-december-28-2026-gusts-65-mph-coastal-flood-watch-rain-2-to-3-inches': story('boston-weather-monday-december-28-2026-high-wind-warning-coastal-flood-warning-heavy-rain-forecast-new-years'),
  'patriots-at-jets-december-27-2026-preview-devito-questionable-maye-henderson-out-kickoff-1-pm-cbs': story('patriots-lose-to-jets-34-0-metlife-stadium-december-27-2026-devito-klubnik-worst-loss-since-1993'),
  'whats-on-in-boston-december-27-2026-to-january-2-2027-frog-pond-first-night-skating-l-street-plunge-disney-on-ice-pbr': story('whats-on-in-boston-december-28-2026-to-january-3-2027-celtics-cavaliers-bruins-oilers-first-night-patriots-broncos'),
};
export const EVENTS_HOME = '/section/boston-events';

const MONTHS = ['january', 'february', 'march', 'april', 'may', 'june', 'july', 'august', 'september', 'october', 'november', 'december'];
// Matches "december-21-to-27-2026", "december-14-20-2026", "december-28-to-january-3-2027"
// and lists that cross the new year with both years, "december-26-2026-to-january-1-2027".
const LIST = new RegExp(`^(?:whats-on-in-boston|boston-events)-(${MONTHS.join('|')})-(\\d{1,2})-(?:(\\d{4})-)?(?:to-)?(?:(${MONTHS.join('|')})-)?(\\d{1,2})-(\\d{4})(?:-|$)`);

/** Last day (YYYY-MM-DD) covered by a weekly events list, read from its address; null for any other story. */
export function eventsListEnd(slug) {
  const m = LIST.exec(slug);
  if (!m) return null;
  const month = MONTHS.indexOf(m[4] || m[1]) + 1;
  return `${m[6]}-${String(month).padStart(2, '0')}-${m[5].padStart(2, '0')}`;
}

/** First day (YYYY-MM-DD) covered by a weekly events list, read from its address; null for any other story. */
export function eventsListStart(slug) {
  const m = LIST.exec(slug);
  if (!m) return null;
  const month = MONTHS.indexOf(m[1]) + 1;
  // A list that starts in December and ends in January starts in the year before its last day.
  const year = m[3] || (m[4] && MONTHS.indexOf(m[4]) < MONTHS.indexOf(m[1]) ? String(Number(m[6]) - 1) : m[6]);
  return `${year}-${String(month).padStart(2, '0')}-${m[2].padStart(2, '0')}`;
}

/** Where a story that is no longer published should lead, or null. */
export function movedTo(slug) {
  return (Object.hasOwn(MOVED, slug) && MOVED[slug]) || (eventsListEnd(slug) ? EVENTS_HOME : null);
}

/** Daily: archive weekly events lists whose last day has passed. Their addresses then lead to the events page. */
export async function archiveEndedEvents(db, today, transition) {
  const { results } = await db.prepare("SELECT id, slug FROM stories WHERE section_slug = 'boston-events' AND status IN ('PUBLISHED','UPDATED','CORRECTED')").all();
  const ended = results.filter((s) => { const end = eventsListEnd(s.slug); return end && end < today; });
  for (const s of ended) {
    try { await transition(db, s.id, 'ARCHIVED', { name: 'system:events' }, 'This events list has ended. Its address now leads to the Boston Events page.'); }
    catch (e) { console.error('archiveEndedEvents', s.slug, e.message); }
  }
  return ended.length;
}
