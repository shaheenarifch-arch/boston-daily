/**
 * Newsletters: the free daily paper by email and the weekly edition.
 * Sign-ups are stored in D1. Sending uses Resend (https://resend.com) when RESEND_API_KEY and
 * NEWSLETTER_FROM are set; without them sign-ups still work and nothing is sent.
 */
import { esc, html, nowIso, uid, localDate, formatDateLong } from './util.js';
import { layout, loadChrome } from './reader/layout.js';
import { SITE } from './reader/components.js';
import { SECTION_PICKS, sectionPicksProducts } from './section-picks.js';

export const DAILY_NAME = 'Boston Daily';
export const WEEKLY_NAME = 'The Boston Week';
const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
const PUBLIC = "('PUBLISHED','UPDATED','CORRECTED')";

export function subscribeBox({ compact = false } = {}) {
  return `<aside class="module module-newsletter" aria-label="Newsletters">
    <h2 class="module-title">Get the morning edition by email</h2>
    <p class="nl-copy">${compact ? 'Free. Unsubscribe anytime.' : 'The morning edition in your inbox every day, and the week’s best stories every Sunday. Free. Unsubscribe anytime.'}</p>
    <form class="nl-form" method="post" action="/subscribe">
      <label class="sr" for="nl-email${compact ? '-c' : ''}">Email address</label>
      <input id="nl-email${compact ? '-c' : ''}" type="email" name="email" required placeholder="you@example.com" autocomplete="email">
      <label class="check"><input type="checkbox" name="daily" value="1" checked> The morning edition, daily <span class="nl-tag">Free</span></label>
      <label class="check"><input type="checkbox" name="weekly" value="1" checked> ${esc(WEEKLY_NAME)}, every Sunday <span class="nl-tag">Free</span></label>
      <input type="text" name="company_site" class="hp" tabindex="-1" autocomplete="off" aria-hidden="true">
      <button class="button" type="submit">Subscribe</button>
    </form>
  </aside>`;
}

export async function subscribe(env, request) {
  const form = await request.formData();
  const back = (q) => Response.redirect(new URL(`/newsletters?${q}`, request.url), 303);
  if (String(form.get('company_site') || '')) return back('sent=1'); // honeypot
  const email = String(form.get('email') || '').trim().toLowerCase().slice(0, 200);
  if (!EMAIL_RE.test(email)) return back('error=email');
  const daily = form.get('daily') ? 1 : 0;
  const weekly = form.get('weekly') ? 1 : 0;
  if (!daily && !weekly) return back('error=choose');
  const ts = nowIso();
  await env.DB.prepare(`INSERT INTO subscribers (id, email, daily, weekly, status, token, source, created_at, updated_at)
    VALUES (?,?,?,?, 'active', ?, ?, ?, ?)
    ON CONFLICT(email) DO UPDATE SET daily = MAX(daily, excluded.daily), weekly = MAX(weekly, excluded.weekly), status = 'active', updated_at = excluded.updated_at`)
    .bind(uid(), email, daily, weekly, uid().replace(/-/g, ''), (request.headers.get('referer') || '').slice(0, 200), ts, ts).run();
  return back('sent=1');
}

export async function unsubscribe(env, url) {
  const token = url.searchParams.get('token') || '';
  const list = url.searchParams.get('list');
  if (token) {
    if (list === 'daily' || list === 'weekly') {
      await env.DB.prepare(`UPDATE subscribers SET ${list} = 0, updated_at = ? WHERE token = ?`).bind(nowIso(), token).run();
      await env.DB.prepare("UPDATE subscribers SET status = 'unsubscribed' WHERE token = ? AND daily = 0 AND weekly = 0").bind(token).run();
    } else {
      await env.DB.prepare("UPDATE subscribers SET status = 'unsubscribed', daily = 0, weekly = 0, updated_at = ? WHERE token = ?").bind(nowIso(), token).run();
    }
  }
  return newslettersPage(env, new URL('/newsletters?unsubscribed=1', url));
}

export async function newslettersPage(env, url) {
  const chrome = await loadChrome(env);
  const p = url.searchParams;
  const msg = p.get('sent') ? '<p class="notice notice-update">Thanks. You’re subscribed. Look for your first email tomorrow morning.</p>'
    : p.get('unsubscribed') ? '<p class="notice notice-update">You’ve been unsubscribed.</p>'
    : p.get('error') === 'email' ? '<p class="notice notice-correction">Please enter a valid email address.</p>'
    : p.get('error') === 'choose' ? '<p class="notice notice-correction">Choose at least one newsletter.</p>' : '';
  const body = `<div class="page-head"><h1>Newsletters</h1><p class="page-sub">Both are free.</p></div>
    ${msg}
    <div class="columns"><div class="col-main prose">
      <h2>${esc(DAILY_NAME)}, every morning</h2>
      <p>Each day’s edition: the lead story, top headlines from every section, and what to watch today. Arrives around 6 a.m. Boston time.</p>
      <h2>${esc(WEEKLY_NAME)}, every Sunday</h2>
      <p>The week’s most important and most read stories in one email, with sports results and the week ahead.</p>
      <p>We never sell your email address. Every email has a one-click unsubscribe link.</p>
    </div><aside class="col-rail">${subscribeBox()}</aside></div>`;
  return html(layout(env, chrome, { title: 'Newsletters', description: `Subscribe free to ${DAILY_NAME} by email and ${WEEKLY_NAME}.`, canonical: '/newsletters', body }));
}

// ── Sending ──

function emailHtml(site, kind, stories, sub) {
  const title = kind === 'daily' ? `${DAILY_NAME}: ${formatDateLong(new Date().toISOString(), site.tz)}` : `${WEEKLY_NAME}: the week’s top stories`;
  const base = site.url || 'https://bostondaily.us';
  const items = stories.map((s) => `<tr><td style="padding:12px 0;border-bottom:1px solid #dfe3e7">
      <div style="font:600 12px Arial,sans-serif;color:#a8432e">${esc(s.section_name || '')}</div>
      <a href="${base}/story/${esc(s.slug)}" style="font:700 19px Georgia,serif;color:#1b2733;text-decoration:none">${esc(s.headline)}</a>
      ${s.dek ? `<div style="font:15px/1.45 Georgia,serif;color:#4a5663;margin-top:4px">${esc(s.dek)}</div>` : ''}</td></tr>`).join('');
  const unsub = `${base}/unsubscribe?token=${encodeURIComponent(sub.token)}&list=${kind}`;
  return { subject: title, unsub, html: `<!doctype html><html><body style="margin:0;background:#f3f5f6">
    <table width="100%" cellpadding="0" cellspacing="0"><tr><td align="center"><table width="600" cellpadding="0" cellspacing="0" style="background:#fff;padding:24px">
    <tr><td style="text-align:center;border-bottom:3px double #1b2733;padding-bottom:12px"><div style="font:700 34px Georgia,serif;color:#1b2733">${esc(kind === 'daily' ? DAILY_NAME : WEEKLY_NAME)}</div>
    <div style="font:12px Arial,sans-serif;color:#6b7480">${esc(title)}</div></td></tr>
    ${items}
    <tr><td style="padding-top:18px;font:12px Arial,sans-serif;color:#6b7480">You’re receiving this because you subscribed at ${esc(base.replace(/^https?:\/\//, ''))}.
      <a href="${unsub}" style="color:#1d4f73">Unsubscribe</a>${site.mailingAddress ? `<br>${esc(site.name)}, ${esc(site.mailingAddress)}` : ''}</td></tr></table></td></tr></table></body></html>` };
}

// ── The Boston Week (weekly) ──
// One lead story, one "This week in Boston" guide, 4–5 Boston & MA stories, at most 2 from beyond Boston,
// one Special Pick and one community box. Only stories published in the last 7 days; repeats and
// overlapping "What's on" guides are dropped. Pure selection below is unit-tested in test/newsletter.test.mjs.
const WEEKLY_LOCAL_MAX = 5;
const WEEKLY_BEYOND_MAX = 2;
const NOT_IN_WEEKLY = new Set(['opinion', 'i-am-jane-doe', 'uk']); // promoted in their own box, or not for US readers
const EVENTS_RE = /^what[’']s on in boston/i;

const normKey = (h) => String(h || '').toLowerCase().replace(/[^a-z0-9 ]+/g, ' ').replace(/\s+/g, ' ').trim().slice(0, 70);
const weeklyScore = (s) => (s.is_lead_candidate ? 1000 : 0) + (s.priority || 0) * 10 + (s.view_count || 0);
const isLocal = (s) => s.section_slug === 'local' || s.parent_slug === 'local';
const isEvents = (s) => s.section_slug === 'boston-events' || EVENTS_RE.test(s.headline || '');
const hasImage = (s) => !!(s.hero_image_url && s.hero_image_rights);

/** Picks the weekly line-up from last week's stories. Returns { lead, events, local, beyond }. */
export function pickWeekly(rows) {
  const seen = new Set();
  const pool = [];
  for (const s of [...rows].sort((a, b) => weeklyScore(b) - weeklyScore(a))) {
    if (NOT_IN_WEEKLY.has(s.section_slug) || NOT_IN_WEEKLY.has(s.parent_slug)) continue;
    const k = normKey(s.headline);
    if (!k || seen.has(k)) continue;
    seen.add(k);
    pool.push(s);
  }
  // Only the newest "What's on" guide: the older ones cover days that have already passed.
  const events = pool.filter((s) => isLocal(s) && isEvents(s)).sort((a, b) => String(b.published_at).localeCompare(String(a.published_at)))[0] || null;
  const local = pool.filter((s) => isLocal(s) && !isEvents(s));
  const lead = local.find(hasImage) || local[0] || null;
  return {
    lead,
    events,
    local: local.filter((s) => s !== lead).slice(0, WEEKLY_LOCAL_MAX),
    beyond: pool.filter((s) => !isLocal(s)).slice(0, WEEKLY_BEYOND_MAX),
  };
}

async function weeklyStories(db) {
  const since = new Date(Date.now() - 7 * 86400000).toISOString();
  const { results } = await db.prepare(`SELECT s.slug, s.headline, s.dek, s.section_slug, s.hero_image_url, s.hero_image_rights, s.hero_image_credit,
      s.priority, s.is_lead_candidate, s.view_count, s.published_at, sec.name AS section_name, sec.parent_slug
    FROM stories s JOIN sections sec ON sec.slug = s.section_slug
    WHERE s.lane = 'newsroom' AND s.status IN ${PUBLIC} AND s.published_at >= ? ORDER BY s.published_at DESC LIMIT 200`).bind(since).all();
  return results;
}

/** One Special Pick for the weekly: the first Lifestyle pick with a live product, else BusinessBuy. */
async function weeklyPick(db) {
  try {
    const byId = await sectionPicksProducts(db, 'lifestyle');
    for (const i of SECTION_PICKS.lifestyle || []) {
      const p = i.product && byId.get(i.product);
      if (p && p.image_url) return { name: p.name, desc: p.description || p.merchant_name, image: p.image_url, href: `/go/p/${p.id}`, cta: 'See offer' };
    }
  } catch (e) { console.error('weekly pick', e.message); }
  const h = (SECTION_PICKS.business || [])[0]?.house;
  return h ? { name: h.name, desc: h.desc, image: h.image, href: h.url, cta: h.cta } : null;
}

export async function weeklyContent(db) {
  const picked = pickWeekly(await weeklyStories(db));
  return { ...picked, pick: await weeklyPick(db) };
}

const abs = (base, u) => (/^https?:\/\//i.test(u || '') ? u : `${base}${u && u.startsWith('/') ? '' : '/'}${u || ''}`);

export function weeklyEmailHtml(site, content, sub, now = new Date()) {
  const base = site.url || 'https://bostondaily.us';
  const { lead, events, local, beyond, pick } = content;
  const date = formatDateLong(now.toISOString(), site.tz);
  const usedImages = new Set();
  const img = (s, w, h) => {
    if (!hasImage(s) || usedImages.has(s.hero_image_url)) return '';
    usedImages.add(s.hero_image_url);
    return `<img src="${esc(abs(base, s.hero_image_url))}" alt="${esc(s.headline)}" width="${w}" ${h ? `height="${h}"` : ''} style="display:block;width:${w}px;max-width:100%;${h ? `height:${h}px;object-fit:cover;` : 'height:auto;'}border:0">`;
  };
  const link = (s) => `${base}/story/${esc(s.slug)}?utm_source=newsletter&amp;utm_medium=email&amp;utm_campaign=weekly`;
  const kicker = (t, color = '#a8432e') => `<div style="font:700 11px Arial,sans-serif;letter-spacing:.08em;text-transform:uppercase;color:${color};margin-bottom:6px">${esc(t)}</div>`;
  // Colour palette: Boston red, harbour teal, navy, warm paper. Each section gets its own bar colour.
  const C = { red: '#c8102e', teal: '#00777a', navy: '#1d3557', paper: '#f4efe6', sky: '#e8f1f8', ink: '#1b2733' };
  const heading = (t, bg) => `<tr><td style="padding:26px 0 0"><div style="background:${bg};color:#ffffff;font:700 12px Arial,sans-serif;letter-spacing:.1em;text-transform:uppercase;padding:9px 12px">${esc(t)}</div></td></tr>`;
  const row = (s) => `<tr><td style="padding:14px 0;border-bottom:1px solid #dfe3e7"><table width="100%" cellpadding="0" cellspacing="0"><tr>
      <td valign="top" style="padding-right:14px">${kicker(s.section_name || '')}
        <a href="${link(s)}" style="font:700 18px/1.3 Georgia,serif;color:#1b2733;text-decoration:none">${esc(s.headline)}</a>
        ${s.dek ? `<div style="font:15px/1.45 Georgia,serif;color:#4a5663;margin-top:5px">${esc(s.dek)}</div>` : ''}</td>
      ${(() => { const i = img(s, 120, 90); return i ? `<td width="120" valign="top"><a href="${link(s)}">${i}</a></td>` : ''; })()}</tr></table></td></tr>`;

  // "Boston How-To: Getting help…" reads badly in a sentence; drop a leading "Section name:" prefix.
  const short = (s) => { const h = String(s.headline || ''); const p = `${s.section_name || ''}:`; return p.length > 1 && h.startsWith(p) ? h.slice(p.length).trim() : h; };
  const alsoInside = local.slice(0, 2).map(short);
  const note = lead
    ? `This week’s top Boston story: ${short(lead)}.${alsoInside.length ? ` Also inside: ${alsoInside.join('; ')}.` : ''}${events ? ' Plus one guide to everything worth doing in Boston this week.' : ''}`
    : 'Here are this week’s Boston and Massachusetts stories.';

  const parts = [];
  parts.push(`<tr><td><table width="100%" cellpadding="0" cellspacing="0"><tr>
      <td><div style="display:inline-block;background:${C.red};color:#ffffff;font:700 15px/1.1 Georgia,serif;padding:9px 12px">${esc(site.name)}</div></td>
      <td align="right" style="font:700 13px Arial,sans-serif;color:${C.ink}">${esc(date)}</td></tr></table></td></tr>`);
  parts.push(`<tr><td style="padding-top:14px"><div style="background:${C.paper};text-align:center;padding:22px 12px;border-bottom:4px solid ${C.red}">
      <div style="font:700 34px Georgia,serif;color:${C.ink}">${esc(WEEKLY_NAME)}</div>
      <div style="font:13px Arial,sans-serif;color:#4a5663;margin-top:6px">The week’s best Boston and Massachusetts stories, every Sunday</div></div></td></tr>`);
  parts.push(`<tr><td style="padding:20px 0 6px"><table cellpadding="0" cellspacing="0"><tr>
      <td width="56" valign="top"><img src="${esc(abs(base, '/img/shaheen-arif.jpg'))}" alt="${esc(site.editorName)}" width="48" height="48" style="display:block;width:48px;height:48px;border-radius:24px;object-fit:cover;border:0"></td>
      <td valign="middle"><div style="font:700 14px Arial,sans-serif;color:${C.ink}">${esc(site.editorName)}</div><div style="font:13px Arial,sans-serif;color:${C.teal}">Editor, ${esc(site.name)}</div></td></tr></table>
      <div style="font:16px/1.55 Georgia,serif;color:${C.ink};margin-top:12px">${esc(note)}</div></td></tr>`);
  if (lead) {
    const i = img(lead, 552, 0);
    parts.push(`<tr><td style="padding:18px 0 20px;border-bottom:1px solid #dfe3e7">
      ${i ? `<a href="${link(lead)}">${i}</a>${lead.hero_image_credit ? `<div style="font:11px Arial,sans-serif;color:#6b7480;margin-top:4px">${esc(lead.hero_image_credit)}</div>` : ''}` : ''}
      <div style="margin-top:12px">${kicker(`Lead story · ${lead.section_name || 'Local'}`, C.red)}</div>
      <a href="${link(lead)}" style="font:700 26px/1.25 Georgia,serif;color:#1b2733;text-decoration:none">${esc(lead.headline)}</a>
      ${lead.dek ? `<div style="font:16px/1.5 Georgia,serif;color:#4a5663;margin-top:8px">${esc(lead.dek)}</div>` : ''}
      <div style="margin-top:12px"><a href="${link(lead)}" style="display:inline-block;background:${C.red};color:#ffffff;font:700 14px Arial,sans-serif;text-decoration:none;padding:9px 16px">Read the story →</a></div></td></tr>`);
  }
  if (events) { parts.push(heading('This week in Boston', C.teal)); parts.push(row(events)); }
  if (local.length) { parts.push(heading('Boston & Massachusetts', C.red)); local.forEach((s) => parts.push(row(s))); }
  if (beyond.length) { parts.push(heading('Beyond Boston', C.navy)); beyond.forEach((s) => parts.push(row(s))); }
  if (pick) {
    parts.push(`<tr><td style="padding:22px 0 0"><table width="100%" cellpadding="0" cellspacing="0" style="background:${C.paper};border-left:4px solid ${C.teal}"><tr>
      <td width="110" style="padding:12px"><a href="${esc(abs(base, pick.href))}"><img src="${esc(abs(base, pick.image))}" alt="${esc(pick.name)}" width="96" style="display:block;width:96px;height:auto;border:0"></a></td>
      <td style="padding:12px 12px 12px 0">${kicker('Special Pick · Sponsored', '#6b7480')}
        <a href="${esc(abs(base, pick.href))}" style="font:700 16px Georgia,serif;color:#1b2733;text-decoration:none">${esc(pick.name)}</a>
        ${pick.desc ? `<div style="font:13px/1.4 Arial,sans-serif;color:#4a5663;margin-top:4px">${esc(pick.desc)}</div>` : ''}
        <div style="font:11px Arial,sans-serif;color:#6b7480;margin-top:6px">Affiliate or sponsored link; we may earn a commission. <a href="${base}/standards" style="color:#1d4f73">How we label advertising</a></div></td></tr></table></td></tr>`);
  }
  parts.push(`<tr><td style="padding:22px 0 0"><table width="100%" cellpadding="0" cellspacing="0" style="background:${C.sky};border-left:4px solid ${C.navy}"><tr><td style="padding:14px">
      ${kicker('Your voice', C.navy)}
      <div style="font:15px/1.5 Georgia,serif;color:#1b2733">Have something to say? Post it on the <a href="${base}/section/opinion" style="color:#1d4f73;font-weight:700">1st Amendment Page</a>, or follow the <a href="${base}/section/i-am-jane-doe" style="color:#1d4f73;font-weight:700">I Am Jane Doe</a> coverage.</div>
    </td></tr></table></td></tr>`);
  const unsub = `${base}/unsubscribe?token=${encodeURIComponent(sub.token)}&list=weekly`;
  parts.push(`<tr><td style="padding:24px 0 0"><div style="background:${C.navy};text-align:center;padding:24px 16px">
      <div style="font:700 21px Georgia,serif;color:#ffffff">Forwarded this? Get The Boston Week free</div>
      <div style="font:14px Arial,sans-serif;color:#d6e2ee;margin:6px 0 14px">Boston’s week in one email, every Sunday. Unsubscribe anytime.</div>
      <a href="${base}/newsletters" style="display:inline-block;background:#ffffff;color:${C.navy};font:700 14px Arial,sans-serif;text-decoration:none;padding:10px 22px;border-radius:20px">Subscribe free</a></div></td></tr>`);
  parts.push(`<tr><td style="padding:20px 0 4px;text-align:center;font:14px/1.5 Georgia,serif;color:#4a5663">Got a Boston tip or a correction? Email <a href="mailto:${esc(site.editorEmail)}" style="color:#1d4f73">${esc(site.editorEmail)}</a>.</td></tr>`);

  // Dark footer, full width under the white body (like The Economist's).
  const fl = (href, text) => `<a href="${href}" style="color:#ffffff;text-decoration:underline">${text}</a>`;
  const rule = '<tr><td style="padding:0 24px"><div style="border-top:1px solid #3a4652;font-size:0;line-height:0">&nbsp;</div></td></tr>';
  const footer = `<table width="600" cellpadding="0" cellspacing="0" style="background:#1b2733;max-width:600px">
    <tr><td style="padding:24px 24px 18px;text-align:center">
      <div style="font:700 22px Georgia,serif;color:#ffffff">${esc(site.name)}</div>
      <div style="font:13px Arial,sans-serif;color:#c9d1d9;margin-top:4px">Boston and Massachusetts news, every morning and every Sunday</div>
      <div style="font:14px Arial,sans-serif;margin-top:14px">${fl(`${base}/?utm_source=newsletter&amp;utm_medium=email&amp;utm_campaign=weekly`, 'Read online')} &nbsp;·&nbsp; ${fl(`${base}/newsletters`, 'Manage newsletters')}</div></td></tr>
    ${rule}
    <tr><td style="padding:18px 24px;text-align:center;font:14px/1.6 Arial,sans-serif;color:#ffffff">
      ${fl(unsub, 'Unsubscribe')} &nbsp;&nbsp; ${fl(`${base}/contact`, 'Contact us')} &nbsp;&nbsp; ${fl(`${base}/newsletters`, 'Update your details')}
      <div style="font:13px/1.5 Arial,sans-serif;color:#c9d1d9;margin-top:10px">This email was sent${sub.email ? ` to ${esc(sub.email)}` : ''} because you signed up for ${esc(WEEKLY_NAME)} at ${esc(base.replace(/^https?:\/\//, ''))}.</div></td></tr>
    ${rule}
    <tr><td style="padding:18px 24px 26px;text-align:center;font:13px/1.6 Arial,sans-serif;color:#c9d1d9">
      ${site.mailingAddress ? `<div>${esc(site.name)}, ${esc(site.mailingAddress)}</div>` : ''}
      <div style="margin:8px 0">${fl(`${base}/privacy`, 'Privacy Policy')} &nbsp;&nbsp; ${fl(`${base}/terms`, 'Terms')} &nbsp;&nbsp; ${fl(`${base}/standards`, 'Our standards')}</div>
      <div>Copyright © ${now.getUTCFullYear()} ${esc(site.name)}, ${esc(site.tagline || 'a GetServices.ai publication')}. All rights reserved.</div></td></tr>
  </table>`;

  const subject = lead ? `${WEEKLY_NAME}: ${lead.headline}` : `${WEEKLY_NAME}: the week’s top stories`;
  return { subject, unsub, html: `<!doctype html><html><body style="margin:0;background:#f3f5f6">
    <table width="100%" cellpadding="0" cellspacing="0"><tr><td align="center"><table width="600" cellpadding="0" cellspacing="0" style="background:#fff;padding:24px;max-width:600px">
    ${parts.join('\n')}
    </table>
    ${footer}
    </td></tr></table></body></html>` };
}

/** Sends one weekly email to a single address (editor test). Nothing is recorded as a send. */
export async function sendWeeklyTest(env, to) {
  if (!EMAIL_RE.test(to || '')) return { ok: false, error: 'Enter a valid email address.' };
  const content = await weeklyContent(env.DB);
  const m = weeklyEmailHtml(SITE(env), content, { token: 'test' });
  if (!env.RESEND_API_KEY || !env.NEWSLETTER_FROM) return { ok: false, error: 'Email is not configured (RESEND_API_KEY / NEWSLETTER_FROM).' };
  const res = await fetch('https://api.resend.com/emails', {
    method: 'POST', headers: { authorization: `Bearer ${env.RESEND_API_KEY}`, 'content-type': 'application/json' },
    body: JSON.stringify({ from: env.NEWSLETTER_FROM, to: [to], subject: `[TEST] ${m.subject}`, html: m.html }),
  });
  return res.ok ? { ok: true, to, subject: m.subject } : { ok: false, error: `Resend ${res.status}: ${(await res.text()).slice(0, 200)}` };
}

async function storiesFor(db, kind) {
  const since = new Date(Date.now() - (kind === 'daily' ? 1 : 7) * 86400000).toISOString();
  const order = kind === 'daily' ? 's.is_lead_candidate DESC, s.priority DESC, s.published_at DESC' : 's.view_count DESC, s.priority DESC, s.published_at DESC';
  const { results } = await db.prepare(`SELECT s.slug, s.headline, s.dek, sec.name AS section_name FROM stories s JOIN sections sec ON sec.slug = s.section_slug
    WHERE s.lane = 'newsroom' AND s.status IN ${PUBLIC} AND s.published_at >= ? ORDER BY ${order} LIMIT ?`).bind(since, kind === 'daily' ? 12 : 15).all();
  return results;
}

/** Send one newsletter kind once per day. Returns a short status string. */
export async function sendNewsletter(env, kind) {
  const db = env.DB;
  const site = SITE(env);
  const today = localDate(new Date(), site.tz);
  const already = await db.prepare('SELECT id FROM newsletter_sends WHERE kind = ? AND send_date = ?').bind(kind, today).first();
  if (already) return `${kind}: already sent today`;
  const weekly = kind === 'weekly' ? await weeklyContent(db) : null;
  const stories = weekly ? [weekly.lead, weekly.events, ...weekly.local, ...weekly.beyond].filter(Boolean) : await storiesFor(db, kind);
  const { results: subs } = await db.prepare(`SELECT email, token FROM subscribers WHERE status = 'active' AND ${kind} = 1`).all();
  const record = (status, n, note) => db.prepare('INSERT OR IGNORE INTO newsletter_sends (id, kind, send_date, recipients, status, note, created_at) VALUES (?,?,?,?,?,?,?)')
    .bind(uid(), kind, today, n, status, note, nowIso()).run();
  if (!stories.length) { await record('skipped', 0, 'No new stories'); return `${kind}: no stories`; }
  if (!env.RESEND_API_KEY || !env.NEWSLETTER_FROM) return `${kind}: email not configured (${subs.length} subscribers waiting)`;
  let sent = 0;
  for (let i = 0; i < subs.length; i += 100) {
    const batch = subs.slice(i, i + 100).map((sub) => {
      const m = weekly ? weeklyEmailHtml(site, weekly, sub) : emailHtml(site, kind, stories, sub);
      return { from: env.NEWSLETTER_FROM, to: [sub.email], subject: m.subject, html: m.html,
        headers: { 'List-Unsubscribe': `<${m.unsub}>`, 'List-Unsubscribe-Post': 'List-Unsubscribe=One-Click' } };
    });
    const res = await fetch('https://api.resend.com/emails/batch', {
      method: 'POST', headers: { authorization: `Bearer ${env.RESEND_API_KEY}`, 'content-type': 'application/json' }, body: JSON.stringify(batch),
    });
    if (res.ok) sent += batch.length; else console.error('Newsletter batch failed', res.status, await res.text());
  }
  await db.prepare(`UPDATE subscribers SET last_${kind}_at = ? WHERE status = 'active' AND ${kind} = 1`).bind(nowIso()).run();
  await record(sent === subs.length ? 'sent' : 'partial', sent, null);
  return `${kind}: sent ${sent}/${subs.length}`;
}
