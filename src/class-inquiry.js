/**
 * Class enquiries from FirearmSafety.us (POST /api/class-inquiry).
 * The form on https://firearmsafety.us/choose-a-class/ posts here. Each enquiry is saved in `inquiries`
 * (type CLASS, so it shows in /admin under Ad inquiries) and emailed to CLASS_INQUIRY_EMAIL.
 * Only the site's own pages (and its Cloudflare Pages previews) may post.
 */
import { esc, json, nowIso, uid } from './util.js';
import { hostMatchesSite, hostOf } from './site-subscribe.js';

const SITE = 'firearmsafety.us';
const DEFAULT_TO = 'agents@getservices.ai';
const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

/** Allowed choices. The keys are the option values in the form. */
export const AREAS = { la: 'Los Angeles County', oc: 'Orange County', socal: 'Elsewhere in Southern California' };
export const CLASSES = {
  intro: 'Intro to firearm safety', pistol: 'Basic pistol', private: 'Private lesson',
  women: "Women's class", unsure: 'Not sure yet',
};

/** Validate a form. Returns { ok, spam?, values } or { ok:false, error }. */
export function checkClassInquiry(get) {
  if (get('company_site')) return { ok: true, spam: true };
  const values = {
    name: get('name', 120), email: get('email', 200).toLowerCase(),
    area: AREAS[get('area', 20)], classType: CLASSES[get('class_type', 20)],
    days: get('days', 120), message: get('message', 1000),
  };
  if (!values.name) return { ok: false, error: 'name' };
  if (!EMAIL_RE.test(values.email)) return { ok: false, error: 'email' };
  if (!values.area) return { ok: false, error: 'area' };
  if (!values.classType) return { ok: false, error: 'class_type' };
  if (get('adult') !== 'yes') return { ok: false, error: 'adult' };
  if (get('consent') !== 'yes') return { ok: false, error: 'consent' };
  return { ok: true, values };
}

/** POST /api/class-inquiry */
export async function submitClassInquiry(env, request, ctx) {
  const origin = request.headers.get('origin') || '';
  if (!hostMatchesSite(hostOf(origin), SITE)) return json({ success: false, error: 'wrong_origin' }, 403);
  const headers = { 'access-control-allow-origin': origin, vary: 'Origin' };
  let form;
  try { form = await request.formData(); } catch { return json({ success: false, error: 'bad_request' }, 400, headers); }
  const c = checkClassInquiry((k, max = 300) => String(form.get(k) || '').trim().slice(0, max));
  if (!c.ok) return json({ success: false, error: c.error }, 400, headers);
  if (c.spam) return json({ success: true }, 200, headers);

  const v = c.values;
  const message = `Area: ${v.area}\nClass: ${v.classType}\nConfirmed 18 or older: yes\nAgreed to be introduced to instructors: yes\n\n${v.message}`.trim();
  await env.DB.prepare('INSERT INTO inquiries (id, type, company, name, email, website, package, budget, dates, message, status, created_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)')
    .bind(uid(), 'CLASS', 'FirearmSafety.us class enquiry', v.name, v.email, null, v.classType, '', v.days, message, 'new', nowIso()).run();

  if (env.RESEND_API_KEY && env.NEWSLETTER_FROM) {
    const lines = [['Name', v.name], ['Email', v.email], ['Area', v.area], ['Class', v.classType], ['Days', v.days], ['Message', v.message]];
    const notify = fetch('https://api.resend.com/emails', {
      method: 'POST', headers: { authorization: `Bearer ${env.RESEND_API_KEY}`, 'content-type': 'application/json' },
      body: JSON.stringify({
        from: env.NEWSLETTER_FROM, to: [env.CLASS_INQUIRY_EMAIL || DEFAULT_TO], reply_to: v.email,
        subject: `Class enquiry: ${v.classType}, ${v.area}`,
        html: `<p>New class enquiry from FirearmSafety.us. Reply to this email to answer the visitor.</p><table>${lines.map(([k, x]) => `<tr><td valign="top"><b>${k}</b></td><td style="white-space:pre-wrap">${esc(x || '-')}</td></tr>`).join('')}</table>`,
      }),
    }).then((r) => { if (!r.ok) console.error('class inquiry notify', r.status); }).catch((e) => console.error('class inquiry notify', e));
    ctx?.waitUntil?.(notify);
  }
  return json({ success: true }, 200, headers);
}
