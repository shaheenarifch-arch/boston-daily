import { test } from 'node:test';
import assert from 'node:assert/strict';
import { GUIDES, publishedGuides, guidesBox, relatedGuides } from '../src/reader/guides.js';

const db = (slugs) => ({ prepare: () => ({ bind: () => ({ all: async () => ({ results: slugs.map((slug) => ({ slug })) }) }) }) });
const all = GUIDES.map((g) => g.slug);

test('only published, in-date guides are shown', async () => {
  assert.equal((await publishedGuides(db(all), '2026-12-21')).length, GUIDES.length);
  assert.equal((await publishedGuides(db(all.slice(0, 2)), '2026-12-21')).length, 2);
  assert.ok(!(await publishedGuides(db(all), '2027-01-16')).some((g) => g.slug.includes('christmas-tree')));
  assert.equal(guidesBox([]), '');
});
test('a story gets four different guides, never itself, closest group first', () => {
  const own = relatedGuides(GUIDES, { slug: 'town-guide-millis', section_slug: 'millis' });
  assert.equal(new Set(own.map((g) => g.slug)).size, 4);
  assert.ok(!own.some((g) => g.slug === 'town-guide-millis'));
  assert.deepEqual(own.slice(0, 2).map((g) => g.group), ['towns', 'towns']);
});
test('across many stories every guide gets links', () => {
  const seen = new Set();
  for (let i = 0; i < 200; i += 1) relatedGuides(GUIDES, { slug: `story-number-${i}`, section_slug: 'world' }).forEach((g) => seen.add(g.slug));
  assert.equal(seen.size, GUIDES.length);
});
