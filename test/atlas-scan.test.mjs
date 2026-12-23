import { test } from 'node:test';
import assert from 'node:assert/strict';
import { atlasScan, scanDomain } from '../src/atlas-scan.js';

const req = (url) => new Request('https://bostondaily.us/api/scan', { method: 'POST', headers: { 'content-type': 'application/json', 'cf-connecting-ip': '203.0.113.9' }, body: JSON.stringify({ url }) });
const atlas = (status, data, seen = {}) => ({ ATLAS: { fetch: async (u, init) => { Object.assign(seen, { u, init }); return Response.json(data, { status }); } } });

test('returns the score and passes the reader address to ATLAS', async () => {
  const seen = {};
  const res = await atlasScan(atlas(200, { scan: { domain: 'lamporia.com', score: 86 } }, seen), req('lamporia.com'));
  assert.deepEqual(await res.json(), { ok: true, domain: 'lamporia.com', score: 86 });
  assert.equal(new URL(seen.u).pathname, '/api/scan');
  assert.equal(seen.init.headers['cf-connecting-ip'], '203.0.113.9');
});

test('bad addresses never reach ATLAS', async () => {
  for (const bad of ['', 'two words', 'javascript:alert(1)', 'localhost', '127.0.0.1']) assert.equal(scanDomain(bad), '', bad);
  assert.equal((await atlasScan({}, req('nope'))).status, 400);
});

test('failures and slow scans always end with a message', async () => {
  assert.equal((await atlasScan({}, req('a.com'))).status, 503);
  assert.equal((await atlasScan(atlas(429, {}), req('a.com'))).status, 429);
  assert.equal((await atlasScan(atlas(422, { error: 'x' }), req('a.com'))).status, 422);
  assert.equal((await atlasScan(atlas(500, {}), req('a.com'))).status, 502);
  assert.equal((await atlasScan({ ATLAS: { fetch: () => new Promise(() => {}) } }, req('a.com'), 20)).status, 504);
});
