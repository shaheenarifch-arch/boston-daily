import { test } from 'node:test';
import assert from 'node:assert/strict';
import { checkClick, recordShopClick, shopClickStats } from '../src/shop-clicks.js';

const good = { site: 'needed.men', slot: 'card', item: 'ridge-wallet' };
const UA = 'Mozilla/5.0 (iPhone; CPU iPhone OS 19_0 like Mac OS X) AppleWebKit/605.1.15 Mobile/15E148 Safari/604.1';
const post = (body, { origin = 'https://needed.men', ua = UA } = {}) => new Request('https://bostondaily.us/api/shop-click', {
  method: 'POST', headers: { origin, 'user-agent': ua, 'content-type': 'text/plain;charset=UTF-8' }, body: typeof body === 'string' ? body : JSON.stringify(body) });
function fakeDb() {
  const rows = [];
  return { rows, prepare: () => ({ bind: (...a) => ({ run: async () => { rows.push(a); }, all: async () => ({ results: [{ bound: a }] }) }) }) };
}

test('counts a tap sent from the site itself, its www host and its Pages preview', () => {
  assert.deepEqual(checkClick(good, 'https://needed.men'), good);
  assert.deepEqual(checkClick(good, 'https://www.needed.men'), good);
  assert.deepEqual(checkClick(good, 'https://my-branch.needed-men.pages.dev'), good);
});
test('ignores other origins, unknown sites, unknown slots and odd item names', () => {
  assert.equal(checkClick(good, 'https://example.com'), null);
  assert.equal(checkClick(good, ''), null);
  assert.equal(checkClick({ ...good, site: 'nope.com' }, 'https://nope.com'), null);
  assert.equal(checkClick({ ...good, site: 'constructor' }, 'https://constructor'), null);
  assert.equal(checkClick({ ...good, slot: 'x' }, 'https://needed.men'), null);
  for (const item of ['', 'A B', '<b>', '-x', 'x-', 'a'.repeat(61), 5, null]) assert.equal(checkClick({ ...good, item }, 'https://needed.men'), null);
  for (const body of [null, 'x', 3, []]) assert.equal(checkClick(body, 'https://needed.men'), null);
});
test('always answers 204 and stores only good taps', async () => {
  const db = fakeDb();
  for (const r of [post(good), post('not json'), post({ ...good, pad: 'x'.repeat(600) }), post(good, { ua: 'Googlebot/2.1' }), post(good, { origin: 'https://evil.com' })]) {
    assert.equal((await recordShopClick(r, { DB: db })).status, 204);
  }
  assert.equal(db.rows.length, 1);
  assert.match(db.rows[0][0], /^\d{4}-\d{2}-\d{2}$/);
  assert.deepEqual(db.rows[0].slice(1), ['needed.men', 'card', 'ridge-wallet']);
});
test('a database error never reaches the visitor', async () => {
  const env = { DB: { prepare: () => { throw new Error('down'); } } };
  assert.equal((await recordShopClick(post(good), env)).status, 204);
});
test('stats cover 30 days including today', async () => {
  const s = await shopClickStats(fakeDb(), new Date('2026-12-30T17:00:00Z'));
  assert.equal(s.since, '2026-12-01');
});
