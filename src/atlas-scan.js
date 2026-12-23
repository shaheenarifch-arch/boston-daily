import { json, errorJson } from './util.js';

// Free AI-visibility scan on /advertise. Calls the ATLAS Worker (atlas-api-v2, POST /api/scan) through a
// service binding, so a scan no longer depends on the IOP server.
// Help: https://developers.cloudflare.com/workers/runtime-apis/bindings/service-bindings/
const SCAN_TIMEOUT_MS = 40000;

export function scanDomain(input) {
  const raw = String(input ?? '').trim().slice(0, 300);
  if (!raw || /\s/.test(raw)) return '';
  try {
    const u = new URL(/^https?:\/\//i.test(raw) ? raw : `https://${raw}`);
    return /^https?:$/.test(u.protocol) && /^[a-z0-9.-]+\.[a-z][a-z0-9-]+$/i.test(u.hostname) ? raw : '';
  } catch { return ''; }
}

export async function atlasScan(env, request, timeoutMs = SCAN_TIMEOUT_MS) {
  let body;
  try { body = await request.json(); } catch { return errorJson('Body must be JSON', 400); }
  const site = scanDomain(body?.url);
  if (!site) return errorJson('Enter a website address, like yourdomain.com.', 400);
  if (!env.ATLAS) return errorJson('The scanner is unavailable right now. Please try again later.', 503);

  // The reader's own address goes along, so the ATLAS hourly limit counts per reader and not for the whole site.
  const ip = request.headers.get('cf-connecting-ip') || '';
  const headers = { 'content-type': 'application/json' };
  if (ip) { headers['cf-connecting-ip'] = ip; headers['x-forwarded-for'] = ip; }

  let timer;
  try {
    const work = (async () => {
      const res = await env.ATLAS.fetch('https://atlas-api-v2/api/scan', { method: 'POST', headers, body: JSON.stringify({ url: site }) });
      return { status: res.status, data: await res.json() };
    })();
    const limit = new Promise((_, reject) => { timer = setTimeout(() => reject(new Error('timeout')), timeoutMs); });
    const { status, data } = await Promise.race([work, limit]);
    if (status === 429) return errorJson('You have run a lot of free scans. Please try again in an hour.', 429);
    if (status === 422) return errorJson(data?.error || 'We could not load that website. Check the address.', 422);
    if (status !== 200 || !Number.isFinite(data?.scan?.score)) throw new Error(`ATLAS returned ${status}`);
    return json({ ok: true, domain: data.scan.domain || site, score: data.scan.score });
  } catch (err) {
    console.error('atlas scan', err?.message || err);
    return err?.message === 'timeout'
      ? errorJson('That website is taking too long to scan. Please try again.', 504)
      : errorJson('The scan did not finish. Please try again.', 502);
  } finally { clearTimeout(timer); }
}
