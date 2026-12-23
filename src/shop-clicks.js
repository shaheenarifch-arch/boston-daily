/**
 * Counts taps on the Amazon links on Shaheen's websites, so weak buttons and products can be swapped.
 * Each site's Shop Amazon script sends POST /api/shop-click with navigator.sendBeacon (a plain-text JSON
 * body, so the browser needs no CORS preflight): {"site":"needed.men","slot":"card","item":"ridge-wallet"}.
 * slot: card = a product card, best = the "today's best sellers" button, bar = the phone bar.
 * Only a daily total is kept. Nothing about the visitor is stored. Results: newsroom console, Live page.
 * Help: https://developer.mozilla.org/en-US/docs/Web/API/Navigator/sendBeacon
 */
import { isBot } from './analytics.js';
import { SITES, hostMatchesSite, hostOf } from './site-subscribe.js';
import { localDate } from './util.js';

export const SLOTS = ['card', 'best', 'bar'];
const ITEM_RE = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

/** Validate one tap. Returns { site, slot, item }, or null when it should not be counted. */
export function checkClick(body, origin) {
  if (!body || typeof body !== 'object') return null;
  const { site, slot, item } = body;
  if (typeof site !== 'string' || !Object.hasOwn(SITES, site)) return null;
  if (!hostMatchesSite(hostOf(origin), site)) return null; // must come from that site's own pages
  if (!SLOTS.includes(slot)) return null;
  if (typeof item !== 'string' || item.length > 60 || !ITEM_RE.test(item)) return null;
  return { site, slot, item };
}

/** POST /api/shop-click. Always answers 204, so a caller learns nothing about whether it was counted. */
export async function recordShopClick(request, env) {
  const done = new Response(null, { status: 204, headers: { 'cache-control': 'no-store' } });
  if (isBot(request)) return done;
  let click = null;
  try {
    const text = await request.text();
    if (text.length <= 500) click = checkClick(JSON.parse(text), request.headers.get('origin') || '');
  } catch { /* not JSON: ignore */ }
  if (!click) return done;
  const day = localDate(new Date(), env.TIMEZONE || 'America/New_York');
  try {
    await env.DB.prepare(`INSERT INTO shop_clicks (day, site, slot, item, n) VALUES (?, ?, ?, ?, 1)
      ON CONFLICT(day, site, slot, item) DO UPDATE SET n = n + 1`).bind(day, click.site, click.slot, click.item).run();
  } catch (e) { console.error('recordShopClick', e); }
  return done;
}

/** Totals for the last 30 days, busiest first. */
export async function shopClickStats(db, today = new Date(), tz = 'America/New_York') {
  const since = localDate(new Date(today.getTime() - 29 * 86400000), tz);
  const { results } = await db.prepare(`SELECT site, slot, item, SUM(n) AS taps, MAX(day) AS latest
    FROM shop_clicks WHERE day >= ? GROUP BY site, slot, item ORDER BY taps DESC, site, item LIMIT 200`).bind(since).all();
  return { since, rows: results };
}
