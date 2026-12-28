import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { MOVED, movedTo, eventsListEnd, eventsListStart, archiveEndedEvents } from '../src/redirects.js';

test('events list end dates are read from the address', () => {
  assert.equal(eventsListEnd('boston-events-december-14-20-2026-inman-square'), '2026-12-20');
  assert.equal(eventsListEnd('whats-on-in-boston-december-21-to-27-2026-globetrotters'), '2026-12-27');
  assert.equal(eventsListEnd('whats-on-in-boston-december-28-to-january-3-2027-first-night'), '2027-01-03');
  assert.equal(eventsListEnd('whats-on-in-boston-december-26-2026-to-january-1-2027-bruins'), '2027-01-01');
  assert.equal(eventsListEnd('boston-living-guide-2027'), null);
});
test('events list start dates are read from the address', () => {
  assert.equal(eventsListStart('boston-events-december-14-20-2026-inman-square'), '2026-12-14');
  assert.equal(eventsListStart('whats-on-in-boston-december-28-to-january-3-2027-first-night'), '2026-12-28');
  assert.equal(eventsListStart('whats-on-in-boston-december-26-2026-to-january-1-2027-bruins'), '2026-12-26');
  assert.equal(eventsListStart('boston-living-guide-2027'), null);
});
test('forwarding goes to one kept page, never in a chain', () => {
  for (const to of Object.values(MOVED)) assert.ok(!MOVED[to.replace('/story/', '')], to);
  assert.equal(movedTo('boston-events-december-14-20-2026-x'), '/section/boston-events');
  assert.equal(movedTo('some-other-story'), null);
  assert.equal(movedTo('constructor'), null);
  // Every forwarded address is archived by one of the content updates.
  const sql = ['2026-12-21-merge-repeats.sql', '2026-12-22-archive-chip-preview.sql', '2026-12-24-merge-repeats.sql', '2026-12-24-merge-repeats-2.sql', '2026-12-26-live-fixes.sql', '2026-12-26-superseded.sql', '2026-12-28-superseded.sql'].map((f) => readFileSync(new URL(`../content/${f}`, import.meta.url), 'utf8')).join('\n');
  for (const old of Object.keys(MOVED)) assert.ok(sql.includes(`slug = '${old}'`), old);
  // The update only runs if it is listed in content/index.js.
  const index = readFileSync(new URL('../content/index.js', import.meta.url), 'utf8');
  assert.match(index, /\['2026-12-21-merge-repeats', d20261221mergerepeats\]/);
  assert.match(index, /\['2026-12-22-archive-chip-preview', d20261222archivechippreview\]/);
  assert.match(index, /\['2026-12-24-merge-repeats', d20261224mergerepeats\]/);
  assert.match(index, /\['2026-12-24-merge-repeats-2', d20261224mergerepeats2\]/);
  assert.match(index, /\['2026-12-26-live-fixes', d20261226livefixes\]/);
  assert.match(index, /\['2026-12-26-superseded', d20261226superseded\]/);
  assert.match(index, /\['2026-12-28-superseded', d20261228superseded\]/);
});
test('only lists that have ended are archived', async () => {
  const slugs = ['boston-events-december-14-20-2026-a', 'whats-on-in-boston-december-15-to-21-2026-b', 'boston-event-review'];
  const gone = [];
  await archiveEndedEvents({ prepare: () => ({ all: async () => ({ results: slugs.map((slug) => ({ id: slug, slug })) }) }) }, '2026-12-21', async (db, id, to) => gone.push([id, to]));
  assert.deepEqual(gone, [['boston-events-december-14-20-2026-a', 'ARCHIVED']]);
});
