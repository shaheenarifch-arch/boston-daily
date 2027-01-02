import { test } from 'node:test';
import assert from 'node:assert/strict';
import { submitDesiBooking } from '../src/desi-booking.js';

const good = { rice: 'on', halwa: 'on', quantity: '20 lb rice, 2 lb halwa', name: 'Test Visitor', email: 'Visitor@Example.com', zip: '01748', phone: '' };
const env = (extra = {}) => {
  const rows = [];
  return { rows, DB: { prepare: () => ({ bind: (...a) => ({ run: async () => { rows.push(a); } }) }) }, ...extra };
};
const post = (over = {}, origin = 'https://desi.markets') => {
  const body = new FormData();
  for (const [k, v] of Object.entries({ ...good, ...over })) if (v !== undefined) body.set(k, v);
  return new Request('https://bostondaily.us/api/desi-booking', { method: 'POST', headers: { origin, accept: 'application/json' }, body });
};

test('saves a valid booking and answers the site', async () => {
  const e = env(); const r = await submitDesiBooking(e, post());
  assert.equal(r.status, 200); assert.deepEqual(await r.json(), { success: true });
  assert.equal(r.headers.get('access-control-allow-origin'), 'https://desi.markets');
  assert.equal(e.rows.length, 1); assert.equal(e.rows[0][1], 'BOOKING'); assert.equal(e.rows[0][4], 'visitor@example.com');
  assert.match(e.rows[0][9], /Super Kernel basmati rice, Multani sohan halwa/);
});
test('a Cloudflare preview of the site works; other origins are refused', async () => {
  assert.equal((await submitDesiBooking(env(), post({}, 'https://ramadan.desi-markets.pages.dev'))).status, 200);
  for (const o of ['https://evil.example', 'https://desi.markets.evil.example', '']) {
    const e = env(); assert.equal((await submitDesiBooking(e, post({}, o))).status, 403); assert.equal(e.rows.length, 0);
  }
});
test('each required answer is checked', async () => {
  for (const [over, error] of [[{ rice: undefined, halwa: undefined }, 'items'], [{ quantity: '' }, 'quantity'], [{ name: '' }, 'name'], [{ email: 'nope' }, 'email'], [{ zip: '123' }, 'zip']]) {
    const e = env(); const r = await submitDesiBooking(e, post(over));
    assert.equal(r.status, 400); assert.equal((await r.json()).error, error); assert.equal(e.rows.length, 0);
  }
});
test('a filled honeypot looks accepted but is not saved', async () => {
  const e = env(); assert.equal((await submitDesiBooking(e, post({ company_site: 'x' }))).status, 200); assert.equal(e.rows.length, 0);
});
test('emails the team with the visitor as reply-to and escapes their text', async () => {
  const real = globalThis.fetch; let sent;
  globalThis.fetch = async (u, o) => { sent = JSON.parse(o.body); return new Response('{}'); };
  try { await submitDesiBooking(env({ RESEND_API_KEY: 'k', NEWSLETTER_FROM: 'n@bostondaily.us' }), post({ quantity: '<b>hi</b>' })); } finally { globalThis.fetch = real; }
  assert.deepEqual(sent.to, ['agents@getservices.ai']); assert.equal(sent.reply_to, 'visitor@example.com');
  assert.ok(sent.html.includes('&lt;b&gt;hi'));
});
