import { eventsListStart, eventsListEnd } from './redirects.js';

/**
 * Stale stories stay live at their own address (and in past editions), but they leave today's front page,
 * today's edition, the Latest updates and Most read lists, and the "More in" row under a story.
 *
 * A story is stale for the front page when:
 * 1. FRONT_UNTIL gives it a last day and that day has passed (holiday schedules, deadlines, storm timing);
 * 2. it is a weekly events list whose last day has passed, or a newer list has started;
 * 3. it is a Boston weather forecast (address starts with "boston-weather-") and a newer forecast is published.
 *
 * To keep a dated story off the front page after its day, add its address here with the last day (YYYY-MM-DD,
 * Boston time) it should still show.
 */
export const FRONT_UNTIL = {
  // Christmas Eve and Christmas Day T schedules, parking, trash and closures.
  'whats-open-closed-christmas-boston-2026-mbta-schedule-parking-meters-trash-libraries': '2026-12-25',
  'whats-open-closed-thanksgiving-2026-massachusetts-blue-laws': '2026-11-26',
  // Christmas Eve storm timing.
  'boston-weather-christmas-eve-storm-timing-wind-advisory-flood-watch-december-24-25-2026-next-storm-december-28': '2026-12-25',
  // Health Connector sign-up deadline for Jan. 1 coverage.
  'massachusetts-health-connector-deadline-december-23-2026-coverage-january-1-2027': '2026-12-23',
  // New Year's Eve and Day: the ball drop, First Night, the Winter Classic, brunch hours and the storm outages.
  'times-square-ball-drop-2027-how-to-watch-from-boston-tv-channels-free-stream-start-times': '2026-12-31',
  'first-night-boston-2027-copley-square-50th-schedule-fireworks-parade-road-closures-parking-free-mbta': '2026-12-31',
  'nhl-winter-classic-2027-avalanche-mammoth-start-time-tv-how-to-watch-december-31': '2026-12-31',
  'new-years-day-brunch-boston-2027-restaurants-open-january-1-hours': '2027-01-01',
  'massachusetts-power-outages-after-noreaster-december-30-2026-national-grid-timeline-north-shore-warming-centers': '2026-12-30',
  'massachusetts-power-outages-new-years-eve-december-31-2026-boxford-andover-north-andover-national-grid': '2027-01-01',
};

const WEATHER_PREFIX = 'boston-weather-';

/** Slugs and dates the stale rules compare against: every live events list and weather forecast. */
export async function loadFrontContext(db) {
  const { results } = await db.prepare(
    `SELECT slug, published_at FROM stories WHERE lane = 'newsroom' AND status IN ('PUBLISHED','UPDATED','CORRECTED')
     AND (slug LIKE 'whats-on-in-boston-%' OR slug LIKE 'boston-events-%' OR slug LIKE '${WEATHER_PREFIX}%')`,
  ).all();
  return frontContext(results || []);
}

/** Pure part of loadFrontContext (for tests). */
export function frontContext(rows) {
  const listStarts = rows.map((r) => eventsListStart(r.slug)).filter(Boolean);
  const weather = rows.filter((r) => r.slug.startsWith(WEATHER_PREFIX) && r.published_at);
  const newestWeather = weather.sort((a, b) => String(b.published_at).localeCompare(String(a.published_at)))[0]?.slug || null;
  return { listStarts, newestWeather };
}

/** true when the story should no longer show on today's front page, edition or story-list modules. */
export function staleForFront(story, ctx, today) {
  const slug = story?.slug || '';
  const until = Object.hasOwn(FRONT_UNTIL, slug) ? FRONT_UNTIL[slug] : null;
  if (until && until < today) return true;
  const end = eventsListEnd(slug);
  if (end) {
    if (end < today) return true;
    const start = eventsListStart(slug);
    if ((ctx?.listStarts || []).some((s) => s > start && s <= today)) return true;
  }
  if (slug.startsWith(WEATHER_PREFIX) && ctx?.newestWeather && ctx.newestWeather !== slug) return true;
  return false;
}

/** Filter a list of stories down to the ones still current for the front page. */
export function currentForFront(stories, ctx, today) {
  return (stories || []).filter((s) => !staleForFront(s, ctx, today));
}
