import { test } from 'node:test';
import assert from 'node:assert/strict';
import { submitClassInquiry, submitListingRequest } from '../src/class-inquiry.js';

const good = { name: 'Test Visitor', email: 'Visitor@Example.com', area: 'la', class_type: 'intro', days: 'Saturdays', message: 'First time', adult: 'yes', consent: 'yes' };
const env = (extra = {}) => {
  const rows = [];
  return { rows, DB: { prepare: () => ({ bind: (...a) => ({ run: async () => { rows.push(a); } }) }) }, ...extra };
};
const post = (over = {}, origin = 'https://firearmsafety.us') => {
  const body = new FormData();
  for (const [k, v] of Object.entries({ ...good, ...over })) if (v !== undefined) body.set(k, v);
  return new Request('https://bostondaily.us/api/class-inquiry', { method: 'POST', headers: { origin, accept: 'application/json' }, body });
};

test('saves a valid enquiry and answers the site', async () => {
  const e = env(); const r = await submitClassInquiry(e, post());
  assert.equal(r.status, 200); assert.deepEqual(await r.json(), { success: true });
  assert.equal(r.headers.get('access-control-allow-origin'), 'https://firearmsafety.us');
  assert.equal(e.rows.length, 1); assert.equal(e.rows[0][1], 'CLASS'); assert.equal(e.rows[0][4], 'visitor@example.com');
  assert.match(e.rows[0][9], /Los Angeles County/);
});
test('a Cloudflare preview of the site works; other origins are refused', async () => {
  assert.equal((await submitClassInquiry(env(), post({}, 'https://class-form.firearmsafety-us.pages.dev'))).status, 200);
  for (const o of ['https://evil.example', 'https://firearmsafety.us.evil.example', '']) {
    const e = env(); assert.equal((await submitClassInquiry(e, post({}, o))).status, 403); assert.equal(e.rows.length, 0);
  }
});
test('each required answer is checked', async () => {
  for (const [k, v] of [['name', ''], ['email', 'nope'], ['area', 'mars'], ['class_type', 'x'], ['adult', undefined], ['consent', undefined]]) {
    const e = env(); const r = await submitClassInquiry(e, post({ [k]: v }));
    assert.equal(r.status, 400); assert.equal((await r.json()).error, k); assert.equal(e.rows.length, 0);
  }
});
test('a filled honeypot looks accepted but is not saved', async () => {
  const e = env(); assert.equal((await submitClassInquiry(e, post({ company_site: 'x' }))).status, 200); assert.equal(e.rows.length, 0);
});
test('emails the team with the visitor as reply-to and escapes their text', async () => {
  const real = globalThis.fetch; let sent;
  globalThis.fetch = async (u, o) => { sent = JSON.parse(o.body); return new Response('{}'); };
  try { await submitClassInquiry(env({ RESEND_API_KEY: 'k', NEWSLETTER_FROM: 'n@bostondaily.us' }), post({ message: '<b>hi</b>' })); } finally { globalThis.fetch = real; }
  assert.deepEqual(sent.to, ['agents@getservices.ai']); assert.equal(sent.reply_to, 'visitor@example.com');
  assert.ok(sent.html.includes('&lt;b&gt;hi')); 
});

const biz = { company: 'Test Academy', name: 'Pat', email: 'Pat@Example.com', website: 'example.com', business_type: 'instructor', area: 'oc', certification: 'NRA Pistol Instructor', message: '', consent: 'yes' };
const postBiz = (over = {}, accept = 'application/json') => {
  const body = new FormData();
  for (const [k, v] of Object.entries({ ...biz, ...over })) if (v !== undefined) body.set(k, v);
  return new Request('https://bostondaily.us/api/listing-request', { method: 'POST', headers: { origin: 'https://firearmsafety.us', accept }, body });
};
test('saves a listing request with a full website address', async () => {
  const e = env(); const r = await submitListingRequest(e, postBiz());
  assert.equal(r.status, 200); assert.equal(e.rows[0][1], 'LISTING'); assert.equal(e.rows[0][2], 'Test Academy'); assert.equal(e.rows[0][5], 'https://example.com');
});
test('each required listing answer is checked', async () => {
  for (const [k, v] of [['company', ''], ['name', ''], ['email', 'x'], ['website', 'javascript:alert(1)'], ['business_type', 'x'], ['area', 'x'], ['certification', ''], ['consent', undefined]]) {
    const e = env(); const r = await submitListingRequest(e, postBiz({ [k]: v }));
    assert.equal(r.status, 400, k); assert.equal((await r.json()).error, k); assert.equal(e.rows.length, 0);
  }
});
test('without the script the visitor gets a readable page, not JSON', async () => {
  const ok = await submitListingRequest(env(), postBiz({}, 'text/html'));
  assert.match(ok.headers.get('content-type'), /html/); assert.match(await ok.text(), /That has been sent/);
  const bad = await submitListingRequest(env(), postBiz({ company: '' }, 'text/html'));
  assert.equal(bad.status, 400); assert.match(await bad.text(), /did not go through/);
});
