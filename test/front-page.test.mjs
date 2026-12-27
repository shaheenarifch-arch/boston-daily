import { test } from 'node:test';
import assert from 'node:assert/strict';
import { FRONT_UNTIL, frontContext, staleForFront, currentForFront } from '../src/front-page.js';

const rows = [
  { slug: 'whats-on-in-boston-december-24-to-30-2026-holiday-lights', published_at: '2026-12-24T11:00:00Z' },
  { slug: 'whats-on-in-boston-december-26-2026-to-january-1-2027-bruins-shen-yun', published_at: '2026-12-26T11:00:00Z' },
  { slug: 'whats-on-in-boston-december-27-2026-to-january-2-2027-frog-pond', published_at: '2026-12-27T12:50:00Z' },
  { slug: 'boston-weather-noreaster-monday-december-28-2026-flood-watch', published_at: '2026-12-26T11:00:00Z' },
  { slug: 'boston-weather-high-wind-warning-monday-december-28-2026', published_at: '2026-12-27T12:50:00Z' },
];
const ctx = frontContext(rows);
const stale = (slug, today = '2026-12-27') => staleForFront({ slug }, ctx, today);

test('a story with a passed last day leaves the front page, and shows until then', () => {
  const slug = 'whats-open-closed-christmas-boston-2026-mbta-schedule-parking-meters-trash-libraries';
  assert.equal(FRONT_UNTIL[slug], '2026-12-25');
  assert.equal(stale(slug, '2026-12-25'), false);
  assert.equal(stale(slug, '2026-12-26'), true);
});
test('an events list leaves once a newer list has started', () => {
  assert.equal(stale('whats-on-in-boston-december-24-to-30-2026-holiday-lights'), true);
  assert.equal(stale('whats-on-in-boston-december-26-2026-to-january-1-2027-bruins-shen-yun'), true);
  assert.equal(stale('whats-on-in-boston-december-27-2026-to-january-2-2027-frog-pond'), false);
  // The day before the newest list starts, the Dec. 26 list is still the current one.
  assert.equal(stale('whats-on-in-boston-december-26-2026-to-january-1-2027-bruins-shen-yun', '2026-12-26'), false);
});
test('an events list leaves after its last day even with no newer list', () => {
  assert.equal(staleForFront({ slug: 'boston-events-december-14-20-2026-inman' }, frontContext([]), '2026-12-21'), true);
  assert.equal(staleForFront({ slug: 'boston-events-december-14-20-2026-inman' }, frontContext([]), '2026-12-20'), false);
});
test('only the newest Boston weather forecast stays on the front page', () => {
  assert.equal(stale('boston-weather-noreaster-monday-december-28-2026-flood-watch'), true);
  assert.equal(stale('boston-weather-high-wind-warning-monday-december-28-2026'), false);
});
test('ordinary stories are never dropped', () => {
  const list = [{ slug: 'eleven-bills-conference-committee-healey-energy-bill' }, { slug: 'boston-living-guide-2027' }, { slug: 'constructor' }];
  assert.deepEqual(currentForFront(list, ctx, '2026-12-27'), list);
  assert.deepEqual(currentForFront(undefined, ctx, '2026-12-27'), []);
});
