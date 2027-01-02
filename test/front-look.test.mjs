import { test } from 'node:test';
import assert from 'node:assert/strict';
import { leadWithPicture, takePictured, frontStrip, latestRow, townsBox, voicesRow, desksGrid, quickSubscribe } from '../src/reader/front.js';

const pic = (id, extra = {}) => ({ id, slug: id, headline: `Story ${id}`, hero_image_url: `https://img.example/${id}.jpg`, hero_image_rights: 'CC BY', section_slug: 'local', ...extra });
const plain = (id, extra = {}) => ({ id, slug: id, headline: `Story ${id}`, section_slug: 'local', ...extra });
const isLocal = (s) => s.section_slug === 'local';
const sections = [
  { slug: 'hopkinton', name: 'Hopkinton', parent_slug: 'local' }, { slug: 'millis', name: 'Millis', parent_slug: 'local' },
  { slug: 'opinion', name: 'Opinions' }, { slug: 'i-am-jane-doe', name: 'I Am Jane Doe' },
];

test('a lead without a picture gives way to the first Local story with one; nothing is lost', () => {
  const r = leadWithPicture(plain('a'), [pic('us', { section_slug: 'us' }), plain('b'), pic('c')], isLocal);
  assert.equal(r.lead.id, 'c');
  assert.deepEqual(r.top.map((s) => s.id), ['a', 'us', 'b']);
});
test('an editor-flagged lead, a pictured lead and a page with no pictures keep their lead', () => {
  const top = [pic('c')];
  assert.equal(leadWithPicture(plain('a', { is_lead_candidate: 1 }), top, isLocal).lead.id, 'a');
  assert.equal(leadWithPicture(pic('a'), top, isLocal).lead.id, 'a');
  assert.equal(leadWithPicture(plain('a'), [plain('b')], isLocal).lead.id, 'a');
  assert.equal(leadWithPicture(undefined, [], isLocal).lead, undefined);
});
test('picture rows never repeat a story or a photo, and skip photos without recorded rights', () => {
  const placed = new Set(['a']);
  const seen = new Set(['https://img.example/b.jpg']);
  const same = pic('d', { hero_image_url: 'https://img.example/c.jpg' });
  const noRights = pic('e', { hero_image_rights: null });
  assert.deepEqual(takePictured([pic('a'), pic('b'), pic('c'), same, noRights, pic('f')], 3, placed, seen).map((s) => s.id), ['c', 'f']);
  assert.ok(placed.has('c') && placed.has('f'));
});
test('the strip shows the weather when it is cached and still has the forecast link and sign-up when it is not', () => {
  const w = { current: { tempF: 36, text: 'Cloudy' }, forecast: { periods: [{ name: 'Tonight', tempF: 30 }, { name: 'Saturday', tempF: 40 }] }, alerts: [] };
  const html = frontStrip(w, 'America/New_York');
  assert.match(html, /36°/); assert.match(html, /Tonight 30°, Saturday 40°/);
  const empty = frontStrip(null, 'America/New_York');
  assert.match(empty, /href="\/weather"/); assert.match(empty, /action="\/subscribe"/); assert.ok(!/undefined|null/.test(empty));
  assert.ok(!frontStrip({ current: { tempF: 1, text: '<b>x' } }, 'America/New_York').includes('<b>x'));
});
test('the quick sign-up posts the daily edition with the spam trap', () => {
  const f = quickSubscribe('x');
  assert.match(f, /name="daily" value="1"/); assert.match(f, /name="company_site"/); assert.match(f, /<label for="x">/);
});
test('towns link to their page and guide; empty modules render nothing; headlines are escaped', () => {
  const html = townsBox(sections, [{ group: 'towns', slug: 'town-guide-hopkinton', label: 'Living in Hopkinton' }]);
  assert.match(html, /\/section\/hopkinton/); assert.match(html, /\/story\/town-guide-hopkinton/);
  assert.equal((html.match(/<li>/g) || []).length, 2);
  assert.equal(townsBox([], []), ''); assert.equal(latestRow([], 'UTC'), ''); assert.equal(desksGrid([{ name: 'x', stories: [] }]), ''); assert.equal(voicesRow([], []), '');
  assert.ok(!desksGrid([{ name: 'N', stories: [plain('z', { headline: '<script>x' })] }]).includes('<script>x'));
  assert.match(voicesRow([pic('o')], sections), /I Am Jane Doe/);
});
test('pictures on the front page always carry alt text', () => {
  const html = voicesRow([pic('o')], sections);
  assert.match(html, /alt="Story o"/);
  assert.ok(!/alt=""/.test(html));
});
test('Latest shows each story picture once and skips a photo already on the page', () => {
  const html = latestRow([pic('a'), pic('b'), plain('c'), pic('d', { hero_image_url: 'https://img.example/a.jpg' })], 'UTC', 'Latest', new Set(['https://img.example/b.jpg']));
  assert.equal((html.match(/<img /g) || []).length, 1);
  assert.match(html, /alt="Story a"/);
  assert.equal((html.match(/<li>/g) || []).length, 4);
});
