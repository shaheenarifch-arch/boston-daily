import test from 'node:test';
import assert from 'node:assert/strict';
import { recordVisit, isReaderClick } from '../src/analytics.js';
import { outbound } from '../src/reader/pages.js';

const CHROME = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36';
const NAV = { 'user-agent': CHROME, 'sec-fetch-mode': 'navigate', 'sec-fetch-dest': 'document' };
const fakeDb = () => {
  const writes = [];
  const stmt = (sql) => ({ bind: (...args) => ({ sql, args, run: async () => { writes.push(sql); }, first: async () => ({ id: 'p1', url: 'https://shop.example/x' }) }) });
  return { writes, prepare: stmt, batch: async (list) => list.forEach((s) => writes.push(s.sql)) };
};
const visit = async (headers) => {
  const DB = fakeDb(); const jobs = [];
  const res = recordVisit(new Request('https://bostondaily.us/api/visit', { method: 'POST', headers }), { DB }, { waitUntil: (p) => jobs.push(p) });
  await Promise.all(jobs);
  assert.equal(res.status, 204);
  return DB.writes.length;
};
const click = (headers) => isReaderClick(new Request('https://bostondaily.us/go/p/p1', { headers }));

test('a browser beacon from our own page is counted', async () => {
  assert.equal(await visit({ 'user-agent': CHROME, origin: 'https://bostondaily.us' }), 2);
});
test('bots, other sites and requests with no origin are not counted as visits', async () => {
  assert.equal(await visit({ 'user-agent': 'Googlebot/2.1', origin: 'https://bostondaily.us' }), 0);
  assert.equal(await visit({ 'user-agent': CHROME, origin: 'https://elsewhere.example' }), 0);
  assert.equal(await visit({ 'user-agent': CHROME }), 0);
});
test('only browser navigations count as clicks', () => {
  assert.equal(click(NAV), true);
  assert.equal(click({ 'user-agent': CHROME }), false);
  assert.equal(click({ ...NAV, 'user-agent': 'Mozilla/5.0 (compatible; bingbot/2.0)' }), false);
  assert.equal(click({ ...NAV, 'sec-purpose': 'prefetch;prerender' }), false);
});
test('the partner link still redirects when the click is not counted', async () => {
  for (const [count, writes] of [[true, 2], [false, 0]]) {
    const DB = fakeDb(); const jobs = [];
    const res = await outbound({ DB }, 'p', 'p1', { waitUntil: (p) => jobs.push(p) }, new URL('https://bostondaily.us/go/p/p1?po=home'), count);
    await Promise.all(jobs);
    assert.equal(res.status, 302);
    assert.equal(res.headers.get('location'), 'https://shop.example/x');
    assert.equal(DB.writes.length, writes);
  }
});
