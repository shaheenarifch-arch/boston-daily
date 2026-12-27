import { test } from 'node:test';
import assert from 'node:assert/strict';
import { pickWeekly, pickDaily, editionEmailHtml, weeklyEmailHtml, weeklyVideo, subjectHeadline } from '../src/newsletter.js';

// Shaped like the Dec 20, 2026 weekly that went out with four overlapping "What's on" guides.
const s = (slug, headline, section_slug, parent_slug, extra = {}) => ({
  slug, headline, section_slug, parent_slug, section_name: section_slug, dek: `${headline} dek`,
  priority: 0, is_lead_candidate: 0, view_count: 0, published_at: '2026-12-15T10:00:00Z', ...extra,
});
const ROWS = [
  s('heat', 'Boston How-To: Getting help with heating bills this winter', 'boston-how-to', 'local', { view_count: 90, hero_image_url: 'https://img/heat.jpg', hero_image_rights: 'licensed' }),
  s('wo-14', 'What’s on in Boston, Monday, Dec. 14 to Sunday, Dec. 20', 'boston-events', 'local', { published_at: '2026-12-14T10:00:00Z', view_count: 80 }),
  s('wo-17', 'What’s on in Boston, Thursday, Dec. 17 to Wednesday, Dec. 23', 'boston-events', 'local', { published_at: '2026-12-17T10:00:00Z', view_count: 70 }),
  s('wo-13', 'What’s on in Boston, Sunday, Dec. 13 to Saturday, Dec. 19', 'boston-events', 'local', { published_at: '2026-12-13T10:00:00Z', view_count: 60 }),
  s('wo-16', 'What’s on in Boston, Wednesday, Dec. 16 to Tuesday, Dec. 22', 'boston-events', 'local', { published_at: '2026-12-16T10:00:00Z', view_count: 50 }),
  s('move-over', 'MA Laws Explained: The Move Over Law', 'ma-laws', 'local', { view_count: 40, hero_image_url: 'https://img/move.jpg', hero_image_rights: 'licensed' }),
  s('move-over-2', 'MA Laws Explained: The Move Over Law!', 'ma-laws', 'local', { view_count: 1 }),
  s('bills', 'Happy Hour, Duplexes and a Plastic Bag Ban', 'policy', 'us-politics', { view_count: 30 }),
  s('armed', 'Armed Services Chairman says Trump should accept Iran limits', 'congress', 'us-politics', { view_count: 25 }),
  s('headstart', 'Trump Administration drops Head Start class-size rules', 'policy', 'us-politics', { view_count: 20 }),
  s('col', 'A column', 'columns', 'opinion', { view_count: 999 }),
  s('jd', 'Jane Doe update', 'i-am-jane-doe', null, { view_count: 999 }),
];

test('only the newest What’s on guide is kept', () => {
  const w = pickWeekly(ROWS);
  assert.equal(w.events.slug, 'wo-17');
  const all = [w.lead, ...w.local, ...w.beyond].map((x) => x.slug);
  for (const old of ['wo-14', 'wo-13', 'wo-16']) assert.ok(!all.includes(old), old);
});

test('lead is the top local story with a photo; repeats dropped; national capped at 2', () => {
  const w = pickWeekly(ROWS);
  assert.equal(w.lead.slug, 'heat');
  assert.deepEqual(w.local.map((x) => x.slug), ['move-over']);
  assert.equal(w.beyond.length, 2);
  assert.deepEqual(w.beyond.map((x) => x.slug), ['bills', 'armed']);
});

test('opinion and Jane Doe stories stay out of the story lists', () => {
  const w = pickWeekly(ROWS);
  const all = [w.lead, w.events, ...w.local, ...w.beyond].map((x) => x.slug);
  assert.ok(!all.includes('col') && !all.includes('jd'));
});

test('email has editor note, lead photo, sections, community box, subscribe and unsubscribe', () => {
  const site = { name: 'Boston Daily', url: 'https://bostondaily.us', tz: 'America/New_York', editorName: 'Shaheen Arif', editorEmail: 'editor@bostondaily.us', mailingAddress: '' };
  const w = { ...pickWeekly(ROWS), pick: { name: 'BusinessBuy', desc: 'x', image: 'https://businessbuy.site/a.webp', href: 'https://businessbuy.site/', cta: 'Visit' } };
  const m = weeklyEmailHtml(site, w, { token: 'tok', email: 'reader@example.com' }, new Date('2026-12-20T15:00:00Z'));
  assert.equal(m.subject, 'The Boston Week: Boston How-To: Getting help with heating bills this winter');
  assert.match(m.html, /Shaheen Arif<\/div><div[^>]*>Editor, Boston Daily/);
  assert.match(m.html, /\/img\/shaheen-arif\.jpg/);
  assert.match(m.html, /https:\/\/img\/heat\.jpg/);
  assert.equal(m.html.match(/https:\/\/img\/heat\.jpg/g).length, 1, 'photo used once');
  for (const h of ['This week in Boston', 'Boston &amp; Massachusetts', 'Beyond Boston', 'Special Pick', '/section/opinion', '/section/i-am-jane-doe', '>Subscribe<', 'list=weekly', 'Contact us', 'Privacy Policy', 'Read online', 'sent to reader@example.com', 'Copyright ©']) assert.ok(m.html.includes(h), h);
  for (const old of ['Dec. 14 to', 'Dec. 13 to', 'Dec. 16 to']) assert.ok(!m.html.includes(old), old);
  assert.ok(m.html.includes('Dec. 17 to Wednesday'));
  assert.ok(!/color:\s*#(ff0|ffff00|ffd|fc0|f5c)/i.test(m.html), 'no yellow text');
});

test('"Also popular" lists viewed local stories that are not already in the email', () => {
  const more = Array.from({ length: 8 }, (_, i) => s(`x${i}`, `Local story number ${i}`, 'local', null, { priority: 9 - i, view_count: i }));
  const w = pickWeekly([...ROWS, ...more]);
  const shown = [w.lead, w.events, ...w.local, ...w.beyond].map((x) => x.slug);
  assert.ok(w.popular.length >= 2 && w.popular.length <= 4);
  for (const p of w.popular) { assert.ok(!shown.includes(p.slug), p.slug); assert.ok(p.view_count > 0); }
});

test('video block shows a still, names the channel and links to our page; no clip means no block', async () => {
  const site = { name: 'Boston Daily', url: 'https://bostondaily.us', tz: 'America/New_York', editorName: 'Shaheen Arif', editorEmail: 'e@x.us' };
  const db = (rows) => ({ prepare: () => ({ bind: () => ({ all: async () => ({ results: rows }) }) }) });
  const clip = [{ video_id: 'abc123', title: 'A report', channel: 'NBC News' }];
  assert.match((await weeklyVideo(db(clip), async () => ({ ok: true }))).image, /abc123\/maxresdefault\.jpg$/);
  const video = await weeklyVideo(db(clip), async () => { throw new Error('offline'); });
  assert.match(video.image, /abc123\/mqdefault\.jpg$/);
  assert.equal(await weeklyVideo(db([])), null);
  const m = weeklyEmailHtml(site, { ...pickWeekly(ROWS), video }, { token: 't' });
  for (const h of ['>Video<', 'Report by NBC News', 'The Cornell case', '/section/i-am-jane-doe?utm', '>Watch the report</a>']) assert.ok(m.html.includes(h), h);
  assert.ok(!weeklyEmailHtml(site, pickWeekly(ROWS), { token: 't' }).html.includes('>Video<'));
});

test('subject drops the section name and stays short', () => {
  const site = { name: 'Boston Daily', url: 'https://bostondaily.us', tz: 'America/New_York', editorName: 'E', editorEmail: 'e@x.us' };
  const lead = { ...ROWS[0], section_name: 'Boston How-To', headline: 'Boston How-To: Getting help with heating bills this winter, including the new $680 oil benefit' };
  const m = weeklyEmailHtml(site, { lead, events: null, local: [], beyond: [] }, { token: 't' });
  assert.equal(m.subject, 'The Boston Week: Getting help with heating bills this winter');
  assert.equal(subjectHeadline('Short headline'), 'Short headline');
  const cut = subjectHeadline('City Watchdog Says Bidding Mistakes Added $1.16 Million to a Boston Schools Food Contract. Wu Disputes It');
  assert.ok(cut.endsWith('…') && cut.length <= 61, cut);
});

const SITE = { name: 'Boston Daily', url: 'https://bostondaily.us', tz: 'America/New_York', editorName: 'Shaheen Arif', editorEmail: 'editor@bostondaily.us', mailingAddress: '' };
const NOW = new Date('2026-12-20T09:50:00Z');
const fresh = (slug, section, parent, extra = {}) => s(slug, `Headline ${slug}`, section, parent, { published_at: '2026-12-19T14:00:00Z', ...extra });

test('daily: last 24 hours only, local lead, events guide and popular from the week', () => {
  const d = pickDaily([...ROWS, fresh('new-local', 'local', null, { hero_image_url: 'https://img/n.jpg', hero_image_rights: 'licensed' }), fresh('new-us', 'policy', 'us-politics', { priority: 9 })], NOW);
  assert.equal(d.lead.slug, 'new-local');
  assert.deepEqual(d.local, []);
  assert.deepEqual(d.beyond.map((x) => x.slug), ['new-us']);
  assert.equal(d.events.slug, 'wo-17');
  assert.ok(d.popular.some((x) => x.slug === 'heat'));
  assert.ok(!d.popular.some((x) => x.slug === 'new-local'));
});

test('daily: a national story leads when nothing local is new, and is not called a Boston story', () => {
  const d = pickDaily([...ROWS, fresh('new-us', 'policy', 'us-politics')], NOW);
  assert.equal(d.lead.slug, 'new-us');
  assert.deepEqual(d.beyond, []);
  assert.match(editionEmailHtml(SITE, 'daily', d, { token: 't' }, NOW).html, /Today’s top story: /);
  assert.equal(pickDaily(ROWS, NOW).lead, null, 'no new story: nothing to send');
});

test('daily email uses the approved layout with its own name, links and unsubscribe, and no address line', () => {
  const d = pickDaily([...ROWS, fresh('new-local', 'local', null, { hero_image_url: 'https://img/n.jpg', hero_image_rights: 'licensed' })], NOW);
  const m = editionEmailHtml(SITE, 'daily', d, { token: 'tok', email: 'reader@example.com' }, NOW);
  assert.equal(m.subject, 'Boston Daily: Headline new-local');
  assert.match(m.unsub, /list=daily$/);
  for (const h of ['every morning', '/section/local?utm', 'Powered by <strong>GetServices.ai', 'https://img/n.jpg', 'utm_campaign=daily', 'signed up for Boston Daily at', 'Sunday, December 20, 2026']) assert.ok(m.html.includes(h), h);
  for (const h of ['Boston Week', 'list=weekly', 'utm_campaign=weekly', 'Special Pick', 'Constitution Ct']) assert.ok(!m.html.includes(h), h);
});

test('the editor note never shows a cut-off headline', () => {
  const lead = { ...ROWS[0], headline: 'Can You Buy It at a Drive-Thru in Massachusetts? What the New State Rules Require of Every Store', section_name: 'Local' };
  const local = [{ ...ROWS[5], headline: 'One Very Long Headline Without Any Comma That Keeps Going Well Past The Usual Limit For A Short Note Today' }];
  const note = editionEmailHtml(SITE, 'daily', { lead, events: null, local, beyond: [] }, { token: 't' }, NOW).html.match(/Today’s top Boston story: [^<]*/)[0];
  assert.match(note, /Massachusetts\? Also inside: One Very Long .* Today\./);
  assert.ok(!note.includes('…'));
});
