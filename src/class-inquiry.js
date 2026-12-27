/**
 * Forms on FirearmSafety.us:
 *  - class enquiries (POST /api/class-inquiry) from https://firearmsafety.us/choose-a-class/
 *  - listing requests from instructors and ranges (POST /api/listing-request) from /list-your-business/
 * Each one is saved in `inquiries` (type CLASS or LISTING, so it shows in /admin under Ad inquiries) and
 * emailed to CLASS_INQUIRY_EMAIL.
 * Only the site's own pages (and its Cloudflare Pages previews) may post.
 */
import { esc, html, isHttpUrl, json, nowIso, uid } from './util.js';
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

export const BUSINESSES = { instructor: 'Instructor or training school', range: 'Shooting range', both: 'Range with classes' };

/** Validate a listing request. Same return shape as checkClassInquiry. */
export function checkListingRequest(get) {
  if (get('company_site')) return { ok: true, spam: true };
  const site = get('website', 300);
  const website = site && !/^https?:\/\//i.test(site) ? `https://${site}` : site;
  const values = {
    company: get('company', 160), name: get('name', 120), email: get('email', 200).toLowerCase(), website,
    area: AREAS[get('area', 20)], business: BUSINESSES[get('business_type', 20)],
    certification: get('certification', 300), message: get('message', 1000),
  };
  if (!values.company) return { ok: false, error: 'company' };
  if (!values.name) return { ok: false, error: 'name' };
  if (!EMAIL_RE.test(values.email)) return { ok: false, error: 'email' };
  if (!isHttpUrl(values.website)) return { ok: false, error: 'website' };
  if (!values.business) return { ok: false, error: 'business_type' };
  if (!values.area) return { ok: false, error: 'area' };
  if (!values.certification) return { ok: false, error: 'certification' };
  if (get('consent') !== 'yes') return { ok: false, error: 'consent' };
  return { ok: true, values };
}

/** Plain page for browsers that post the form without its script (the script asks for JSON instead). */
function resultPage(ok) {
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex"><title>${ok ? 'Sent' : 'Please try again'}</title>
<style>body{font:17px/1.5 system-ui,sans-serif;max-width:520px;margin:12vh auto;padding:0 16px;color:#16211b}a{color:#1e6b45}</style></head>
<body><h1>${ok ? 'Thanks. That has been sent.' : 'That did not go through.'}</h1><p>${ok ? 'We will reply by email.' : `Please go back and check each box, or email <a href="mailto:${DEFAULT_TO}">${DEFAULT_TO}</a>.`}</p><p><a href="https://${SITE}/">Back to FirearmSafety.us</a></p></body></html>`;
}

/** Shared handler: check where the post came from, validate, save, email the team, answer. */
async function handleForm(env, request, ctx, { check, row, mail }) {
  const origin = request.headers.get('origin') || '';
  if (!hostMatchesSite(hostOf(origin), SITE)) return json({ success: false, error: 'wrong_origin' }, 403);
  const headers = { 'access-control-allow-origin': origin, vary: 'Origin' };
  const wantsJson = (request.headers.get('accept') || '').includes('application/json');
  const answer = (body, status) => (wantsJson ? json(body, status, headers) : html(resultPage(body.success), status));
  let form;
  try { form = await request.formData(); } catch { return answer({ success: false, error: 'bad_request' }, 400); }
  const c = check((k, max = 300) => String(form.get(k) || '').trim().slice(0, max));
  if (!c.ok) return answer({ success: false, error: c.error }, 400);
  if (c.spam) return answer({ success: true }, 200);

  const r = row(c.values);
  await env.DB.prepare('INSERT INTO inquiries (id, type, company, name, email, website, package, budget, dates, message, status, created_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)')
    .bind(uid(), r.type, r.company, c.values.name, c.values.email, r.website, r.package, '', r.dates, r.message, 'new', nowIso()).run();

  if (env.RESEND_API_KEY && env.NEWSLETTER_FROM) {
    const m = mail(c.values);
    const notify = fetch('https://api.resend.com/emails', {
      method: 'POST', headers: { authorization: `Bearer ${env.RESEND_API_KEY}`, 'content-type': 'application/json' },
      body: JSON.stringify({
        from: env.NEWSLETTER_FROM, to: [env.CLASS_INQUIRY_EMAIL || DEFAULT_TO], reply_to: c.values.email, subject: m.subject,
        html: `<p>${m.intro}</p><table>${m.lines.map(([k, x]) => `<tr><td valign="top"><b>${k}</b></td><td style="white-space:pre-wrap">${esc(x || '-')}</td></tr>`).join('')}</table>`,
      }),
    }).then((res) => { if (!res.ok) console.error('firearmsafety form notify', res.status); }).catch((e) => console.error('firearmsafety form notify', e));
    ctx?.waitUntil?.(notify);
  }
  return answer({ success: true }, 200);
}

/** POST /api/class-inquiry */
export function submitClassInquiry(env, request, ctx) {
  return handleForm(env, request, ctx, {
    check: checkClassInquiry,
    row: (v) => ({
      type: 'CLASS', company: 'FirearmSafety.us class enquiry', website: null, package: v.classType, dates: v.days,
      message: `Area: ${v.area}\nClass: ${v.classType}\nConfirmed 18 or older: yes\nAgreed to be introduced to instructors: yes\n\n${v.message}`.trim(),
    }),
    mail: (v) => ({
      subject: `Class enquiry: ${v.classType}, ${v.area}`,
      intro: 'New class enquiry from FirearmSafety.us. Reply to this email to answer the visitor.',
      lines: [['Name', v.name], ['Email', v.email], ['Area', v.area], ['Class', v.classType], ['Days', v.days], ['Message', v.message]],
    }),
  });
}

/** POST /api/listing-request */
export function submitListingRequest(env, request, ctx) {
  return handleForm(env, request, ctx, {
    check: checkListingRequest,
    row: (v) => ({
      type: 'LISTING', company: v.company, website: v.website, package: v.business, dates: '',
      message: `FirearmSafety.us listing request\nArea: ${v.area}\nBusiness: ${v.business}\nCertification: ${v.certification}\n\n${v.message}`.trim(),
    }),
    mail: (v) => ({
      subject: `Listing request: ${v.company.replace(/\s+/g, ' ')}`,
      intro: 'New listing request from FirearmSafety.us. Check the certification with the organization that issued it before listing. Reply to this email to answer the business.',
      lines: [['Business', v.company], ['Type', v.business], ['Contact', v.name], ['Email', v.email], ['Website', v.website], ['Area', v.area], ['Certification', v.certification], ['Message', v.message]],
    }),
  });
}
