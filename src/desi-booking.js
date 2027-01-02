/**
 * Advance booking form on https://desi.markets/ (POST /api/desi-booking).
 * Each booking is saved in `inquiries` (type BOOKING, so it shows in /admin under Ad inquiries) and emailed to
 * DESI_BOOKING_EMAIL (default agents@getservices.ai) with the visitor as reply-to. No payment is taken.
 * Only the site's own pages (and its Cloudflare Pages previews) may post.
 */
import { esc, json, nowIso, uid } from './util.js';
import { hostMatchesSite, hostOf } from './site-subscribe.js';

const SITE = 'desi.markets';
const DEFAULT_TO = 'agents@getservices.ai';
const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

/** Items that can be booked. The keys are the checkbox names in the form. */
export const ITEMS = { rice: 'Super Kernel basmati rice', mangoes: 'Chaunsa mangoes', halwa: 'Multani sohan halwa' };

/** Validate a booking. Returns { ok, spam?, values } or { ok:false, error }. */
export function checkBooking(get) {
  if (get('company_site')) return { ok: true, spam: true };
  const v = {
    items: Object.keys(ITEMS).filter((k) => get(k)).map((k) => ITEMS[k]),
    quantity: get('quantity', 300), name: get('name', 120), email: get('email', 200).toLowerCase(),
    zip: get('zip', 10), phone: get('phone', 40),
  };
  if (!v.items.length) return { ok: false, error: 'items' };
  if (!v.quantity) return { ok: false, error: 'quantity' };
  if (!v.name) return { ok: false, error: 'name' };
  if (!EMAIL_RE.test(v.email)) return { ok: false, error: 'email' };
  if (!/^\d{5}$/.test(v.zip)) return { ok: false, error: 'zip' };
  return { ok: true, values: v };
}

/** POST /api/desi-booking */
export async function submitDesiBooking(env, request, ctx) {
  const origin = request.headers.get('origin') || '';
  if (!hostMatchesSite(hostOf(origin), SITE)) return json({ success: false, error: 'wrong_origin' }, 403);
  const headers = { 'access-control-allow-origin': origin, vary: 'Origin' };
  let form;
  try { form = await request.formData(); } catch { return json({ success: false, error: 'bad_request' }, 400, headers); }
  const c = checkBooking((k, max = 300) => String(form.get(k) || '').trim().slice(0, max));
  if (!c.ok) return json({ success: false, error: c.error }, 400, headers);
  if (c.spam) return json({ success: true }, 200, headers);

  const v = c.values;
  const items = v.items.join(', ');
  await env.DB.prepare('INSERT INTO inquiries (id, type, company, name, email, website, package, budget, dates, message, status, created_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)')
    .bind(uid(), 'BOOKING', 'Desi Markets advance booking', v.name, v.email, null, items, '', '',
      `Items: ${items}\nQuantity: ${v.quantity}\nZIP code: ${v.zip}\nPhone: ${v.phone || '-'}`, 'new', nowIso()).run();

  if (env.RESEND_API_KEY && env.NEWSLETTER_FROM) {
    const lines = [['Items', items], ['Quantity', v.quantity], ['Name', v.name], ['Email', v.email], ['ZIP code', v.zip], ['Phone', v.phone]];
    const notify = fetch('https://api.resend.com/emails', {
      method: 'POST', headers: { authorization: `Bearer ${env.RESEND_API_KEY}`, 'content-type': 'application/json' },
      body: JSON.stringify({
        from: env.NEWSLETTER_FROM, to: [env.DESI_BOOKING_EMAIL || DEFAULT_TO], reply_to: v.email, subject: `Advance booking: ${items}`,
        html: `<p>New advance booking from Desi Markets. Reply to this email to answer the customer.</p><table>${lines.map(([k, x]) => `<tr><td valign="top"><b>${k}</b></td><td style="white-space:pre-wrap">${esc(x || '-')}</td></tr>`).join('')}</table>`,
      }),
    }).then((res) => { if (!res.ok) console.error('desi booking notify', res.status); }).catch((e) => console.error('desi booking notify', e));
    ctx?.waitUntil?.(notify);
  }
  return json({ success: true }, 200, headers);
}
