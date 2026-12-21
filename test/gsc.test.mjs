import test from 'node:test';
import assert from 'node:assert/strict';
import { generateKeyPairSync } from 'node:crypto';
import { connectSearchConsole, verificationFile } from '../src/gsc.js';

const { privateKey } = generateKeyPairSync('rsa', { modulusLength: 2048 });
const KEY = JSON.stringify({ client_email: 'bot@example.iam.gserviceaccount.com', private_key: privateKey.export({ type: 'pkcs8', format: 'pem' }) });
const fakeDb = () => { let body = null; return { prepare: () => ({ bind: (b) => ({ run: async () => { body = b; } }), first: async () => (body ? { body } : null) }) }; };
const run = async (env, reply) => {
  const calls = []; const real = globalThis.fetch;
  globalThis.fetch = async (url, init) => { calls.push(`${init.method} ${url}`); return reply(String(url), calls); };
  try { return { result: await connectSearchConsole(env), calls }; } finally { globalThis.fetch = real; }
};
const good = (url) => (url.includes('oauth2') ? Response.json({ access_token: 't' }) : url.endsWith('/token') ? Response.json({ token: 'google12cfc68677988bb4.html' })
  : url.includes('/webmasters/') ? new Response(null, { status: 204 }) : Response.json({ id: 'x' }));

test('connect saves the ownership file before asking Google to check it, then adds the property', async () => {
  const DB = fakeDb(); let fileAtCheck = null;
  const { calls } = await run({ DB, GSC_SITE: 'https://bostondaily.us/', GSC_SERVICE_ACCOUNT: KEY }, async (url) => { if (url.includes('webResource')) fileAtCheck = await verificationFile(DB); return good(url); });
  assert.equal(fileAtCheck, 'google12cfc68677988bb4.html');
  assert.deepEqual(calls.slice(1), ['POST https://www.googleapis.com/siteVerification/v1/token', 'POST https://www.googleapis.com/siteVerification/v1/webResource?verificationMethod=FILE',
    'PUT https://www.googleapis.com/webmasters/v3/sites/https%3A%2F%2Fbostondaily.us%2F']);
});
test('a failed ownership check is reported and the property is not added', async () => {
  const env = { DB: fakeDb(), GSC_SITE: 'https://bostondaily.us/', GSC_SERVICE_ACCOUNT: KEY };
  await assert.rejects(run(env, (url) => (url.includes('webmasters') ? assert.fail('should stop') : url.includes('webResource') ? Response.json({ error: { message: 'token not found' } }, { status: 400 }) : good(url))), /could not confirm ownership: token not found/);
});
test('a broken key or domain property gives a clear message', async () => {
  await assert.rejects(connectSearchConsole({ GSC_SITE: 'https://bostondaily.us/', GSC_SERVICE_ACCOUNT: 'oops' }), /whole downloaded file/);
  await assert.rejects(connectSearchConsole({ GSC_SITE: 'sc-domain:bostondaily.us', GSC_SERVICE_ACCOUNT: KEY }), /URL properties/);
});
