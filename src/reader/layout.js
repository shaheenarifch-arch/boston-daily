import { esc, formatDateLong, formatClock, localDate, sectionPath } from '../util.js';
import { SITE } from './components.js';
import { PACKAGES, NO_AD_SECTIONS } from '../advertise.js';
import { tvFooterNote } from './tv.js';
import { loveCareCarousel } from './love-care.js';
import { TOWN_SLUGS } from './front.js';

// The single menu row: [section, label]. "Towns" is added after Weather; everything else sits under "More".
const MAIN_MENU = [['local', 'Local'], ['weather', 'Weather'], ['us-politics', 'Politics'], ['business', 'Business'], ['us-sports', 'Sports'], ['opinion', '1st Amendment'], ['i-am-jane-doe', 'I Am Jane Doe']];

/** When a live newsroom story was last updated with new developments (the masthead's "Updated" time). */
export async function latestUpdateAt(db) {
  // Newest publish or update: a newly published story also moves the masthead stamp, not only an update.
  const row = await db.prepare("SELECT MAX(COALESCE(last_updated_at, published_at)) AS at FROM stories WHERE lane = 'newsroom' AND status IN ('PUBLISHED','UPDATED','CORRECTED')").first();
  return row?.at || null;
}

/** "Updated 9:14 AM ET" (today) or "Updated Oct 19, 9:14 AM ET". Mirrored by the page script for live refreshes. */
export function mastheadUpdated(iso, tz) {
  if (!iso) return '';
  const day = localDate(new Date(iso), tz) === localDate(new Date(), tz) ? ''
    : `${new Intl.DateTimeFormat('en-US', { timeZone: tz, month: 'short', day: 'numeric' }).format(new Date(iso))}, `;
  return `${day}${formatClock(iso, tz)} ET`;
}

/** Loads nav data once per request (sections + featured network businesses for the footer). */
export async function loadChrome(env) {
  const db = env.DB;
  const [{ results: sections }, { results: network }, edition, updatedAt] = await Promise.all([
    db.prepare('SELECT slug, name, kind, parent_slug, in_nav, commerce_allowed, always_human, partner_offers, offer_tags FROM sections WHERE active = 1 ORDER BY sort_order').all(),
    db.prepare("SELECT slug, name FROM businesses WHERE status = 'active' AND owned_by_network = 1 AND (health_ok IS NULL OR health_ok = 1) ORDER BY featured DESC, sort_order LIMIT 12").all(),
    db.prepare("SELECT edition_number, edition_date FROM editions WHERE status = 'published' ORDER BY edition_date DESC LIMIT 1").first(),
    latestUpdateAt(db),
  ]);
  return { sections, network, edition, updatedAt };
}

// Travelpayouts Drive (project 589458). Loaded only where commerce is allowed (see commerceAllowed): never on US Politics, Opinion or sensitive stories.
const TRAVELPAYOUTS_DRIVE = "<script nowprocket data-noptimize=\"1\" data-cfasync=\"false\" data-wpfc-render=\"false\" seraph-accel-crit=\"1\" data-no-defer=\"1\" data-cmp-ab=\"2\">\n  (function () {\n      var script = document.createElement(\"script\");\n      script.async = 1;\n      script.setAttribute(\"data-cmp-ab\",\"2\");\n      script.src = 'https://emrldtp.cc/NTg5NDU4.js?t=589458';\n      document.head.appendChild(script);\n  })();\n</script>";

// Chambelli store carousel (30-50 CJ products, left/right arrows), shown just above the footer on
// pages where commerce is allowed (the same pages as the Travelpayouts script). It hides
// itself when no products are approved. Manage products: chambelli.getservices.ai/carousels
const CHAMBELLI_CAROUSEL = '<div class="chambelli-store wrap" role="region" aria-label="Shop Chambelli picks"><script async src="https://chambelli.getservices.ai/widget.js" data-api="https://chambelli.getservices.ai" data-site="bostondaily" data-placement="article-footer" data-title="Shop Chambelli picks" data-card-width="180" data-card-width-mobile="150"></script></div>';

/**
 * "Happy New Year" flag across the top of the site, New Year's Eve through Sunday, Jan. 3, 2027 (Eastern).
 * It takes itself down. Not shown on the I Am Jane Doe page.
 */
export function newYearFlag(today, active = '') {
  if (today < '2026-12-31' || today > '2027-01-03' || active === 'i-am-jane-doe') return '';
  const guide = today === '2026-12-31'
    ? '<a href="/story/first-night-boston-2027-copley-square-50th-schedule-fireworks-parade-road-closures-parking-free-mbta">First Night guide: fireworks at 7 p.m. and midnight</a>' : '';
  return `<div class="ny-flag" role="region" aria-label="New Year greeting"><div class="ny-bunting" aria-hidden="true"></div><p class="wrap"><strong>Happy New Year 2027</strong><span>from all of us at Boston Daily</span>${guide}</p></div>`;
}

export function layout(env, chrome, { title, description = '', canonical = '', body, jsonLd = null, ogType = 'website', image = '', active = '', noindex = false, drive = false }) {
  const site = SITE(env);
  const today = localDate(new Date(), site.tz);
  const news = chrome.sections.filter((s) => s.in_nav && s.kind === 'news');
  const niche = chrome.sections.filter((s) => s.in_nav && s.kind === 'niche');
  const suffixed = title ? `${title} | ${site.name}` : '';
  // Keep titles within ~60 characters: long headlines drop the brand suffix.
  const fullTitle = title ? (suffixed.length <= 60 ? suffixed : title) : `${site.name}: Boston & Massachusetts News Today`;
  // Meta descriptions are capped at 160 characters on a word boundary.
  const metaDesc = description.length > 160 ? `${description.slice(0, 157).replace(/\s+\S*$/, '')}…` : description;
  const editionLine = chrome.edition && chrome.edition.edition_date === today
    ? `Edition ${chrome.edition.edition_number}` : 'Past editions';
  // Local is the home page (Dec 8, 2026): its menu link opens the front page and is highlighted there.
  // Weather's menu link opens the /weather page (alerts, forecast and weather news).
  const navLink = (s) => s.slug === 'weather'
    ? `<a href="/weather"${active === 'weather' ? ' aria-current="page"' : ''}>${esc(s.name)}</a>`
    : s.slug === 'local'
    ? `<a href="/"${active === 'home' || active === 'local' ? ' aria-current="page"' : ''}>${esc(s.name)}</a>`
    : `<a href="/section/${esc(s.slug)}"${active === s.slug ? ' aria-current="page"' : ''}>${esc(s.name)}</a>`;
  // One menu row (Jan. 2027): the main sections, then "More" with every other section, so no link is lost.
  const find = (slug) => chrome.sections.find((s) => s.slug === slug);
  const current = (on) => (on ? ' aria-current="page"' : '');
  const main = MAIN_MENU.filter(([slug]) => find(slug)).map(([slug, label]) => navLink({ slug, name: label }));
  const towns = TOWN_SLUGS.map(find).filter(Boolean);
  if (towns.length) main.splice(Math.min(2, main.length), 0, `<a href="/#towns"${current(TOWN_SLUGS.includes(active))}>Towns</a>`);
  const inMain = new Set([...MAIN_MENU.map(([slug]) => slug), ...TOWN_SLUGS]);
  const moreGroups = [
    ['Boston & Massachusetts', [...chrome.sections.filter((s) => s.parent_slug === 'local' && !inMain.has(s.slug)).map(navLink), `<a href="/section/local">All Local news</a>`, ...towns.map(navLink)]
      .filter((x, i, all) => all.indexOf(x) === i)],
    ['News', news.filter((s) => !inMain.has(s.slug)).map(navLink)],
    ['Life and shopping', [...niche.map(navLink), `<a href="/shop"${current(active === 'shop')}>Special Picks</a>`, `<a href="/courses"${current(active === 'courses')}>Skill Center</a>`]],
  ].filter(([, links]) => links.length);
  const canon = canonical && site.url ? `${site.url}${canonical}` : '';

  return `<!doctype html>
<html lang="en-US">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(fullTitle)}</title>
<meta name="description" content="${esc(metaDesc)}">
${canon ? `<link rel="canonical" href="${esc(canon)}">` : ''}
${noindex ? '<meta name="robots" content="noindex">' : ''}
<meta property="og:site_name" content="${esc(site.name)}">
<meta property="og:title" content="${esc(title || site.name)}">
<meta property="og:description" content="${esc(metaDesc)}">
<meta property="og:type" content="${esc(ogType)}">
${canon ? `<meta property="og:url" content="${esc(canon)}">` : ''}
${(() => { const ogImage = image || `${site.url || ''}/og-default.png`; return `<meta property="og:image" content="${esc(ogImage)}"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="${esc(title || site.name)}"><meta name="twitter:description" content="${esc(metaDesc)}"><meta name="twitter:image" content="${esc(ogImage)}">`; })()}
<meta name="theme-color" content="#ffffff">
<link rel="icon" href="/favicon.ico" sizes="48x48"><link rel="icon" href="/favicon.svg" type="image/svg+xml"><link rel="icon" href="/icon-192.png" sizes="192x192" type="image/png"><link rel="apple-touch-icon" href="/apple-touch-icon.png">
<link rel="alternate" type="application/rss+xml" title="${esc(site.name)}" href="/feed.xml">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Newsreader:ital,opsz,wght@0,6..72,400;0,6..72,500;0,6..72,650;1,6..72,400&amp;family=Public+Sans:wght@400;500;600&amp;display=swap" media="print" onload="this.media='all'">
<noscript><link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Newsreader:ital,opsz,wght@0,6..72,400;0,6..72,500;0,6..72,650;1,6..72,400&amp;family=Public+Sans:wght@400;500;600&amp;display=swap"></noscript>
<link rel="stylesheet" href="/css/reader.css?v=37">
${jsonLd ? `<script type="application/ld+json">${JSON.stringify(jsonLd).replace(/</g, '\\u003c')}</script>` : ''}
${drive ? TRAVELPAYOUTS_DRIVE : ''}
</head>
<body>
<a class="skip" href="#main">Skip to content</a>
${newYearFlag(today, active)}
<header class="masthead">
  <div class="wrap masthead-row">
    <p class="masthead-date">${esc(formatDateLong(today, site.tz))}<br><a href="/editions">${esc(editionLine === 'Past editions' ? "Today\u2019s edition" : editionLine)}</a>${chrome.updatedAt ? `<br><span class="masthead-updated" data-tz="${esc(site.tz)}">Updated <time datetime="${esc(chrome.updatedAt)}">${esc(mastheadUpdated(chrome.updatedAt, site.tz))}</time></span>` : ''}</p>
    <div class="masthead-brand"><a class="brand" href="/" aria-label="${esc(site.name)} home">${esc(site.name)}</a>
      <p class="masthead-tag">${esc(site.tagline)}</p></div>
    <p class="masthead-util"><a class="masthead-search" href="/search" aria-label="Search"><svg aria-hidden="true" viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="11" cy="11" r="7"/><path d="M16.5 16.5 21 21"/></svg></a><a class="masthead-adv" href="/advertise">Advertise</a></p>
  </div>
  <nav class="nav" aria-label="Sections"><div class="wrap nav-row">
    ${main.join('')}
    <details class="nav-more" id="nav-more">
      <summary aria-label="More sections"><span class="nav-more-label">More</span><svg class="nav-burger" aria-hidden="true" viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M3 6h18M3 12h18M3 18h18"/></svg></summary>
      <div class="nav-panel"><div class="wrap nav-groups">
        <div class="nav-group nav-group-main"><p class="nav-group-h">Main</p><div>${main.join('')}</div></div>
        ${moreGroups.map(([name, links]) => `<div class="nav-group"><p class="nav-group-h">${esc(name)}</p><div>${links.join('')}</div></div>`).join('')}
        <p class="nav-group-adv"><a href="/advertise">Advertise with us</a></p>
      </div></div>
    </details>
  </div></nav>
</header>
<main id="main" class="wrap">
${body}
</main>
${drive ? loveCareCarousel() + CHAMBELLI_CAROUSEL + '<script src="/js/marquee.js?v=1" defer></script>' : ''}
<footer class="footer">
  <div class="wrap footer-top">
    <a class="footer-brand" href="/">${esc(site.name)}</a>
    <p class="footer-tag">${esc(site.tagline)}</p>
  </div>
  <div class="wrap footer-grid">
    <div>
      <p class="footer-h">About</p>
      <p><a href="/editor">About the editor</a></p>
      <p><a href="/standards">Editorial standards</a></p>
      <p><a href="/corrections">Corrections</a></p>
      <p><a href="/contact">Contact us</a></p>
      <p><a href="/privacy">Privacy policy</a></p>
      <p><a href="/terms">Terms of use</a></p>
      <p><a href="/editions">Past editions</a></p>
      <p><a href="/feed.xml">RSS</a></p>
    </div>
    <div>
      <p class="footer-h">News</p>
      ${news.slice(0, 8).map((s) => `<p><a href="${esc(sectionPath(s.slug))}">${esc(s.name)}</a></p>`).join('')}
    </div>
    <div>
      <p class="footer-h">Guides</p>
      ${niche.slice(0, 6).map((s) => `<p><a href="${esc(sectionPath(s.slug))}">${esc(s.name)}</a></p>`).join('')}
      <p><a href="/shop">Special Picks</a></p>
      <p><a href="/courses">Skill Center</a></p>
      <p><a href="https://ticktes.online/boston" target="_blank" rel="noopener">Boston tickets &amp; passes</a></p>
    </div>
    <div>
      <p class="footer-h">Work with us</p>
      <p><a href="https://getservices.ai/marketplace/listings?utm_source=bostondaily&amp;utm_medium=network&amp;utm_campaign=marketplace_footer" target="_blank" rel="noopener nofollow"><strong>AI tools &amp; agencies directory</strong></a></p>
      <p><a href="/newsletters">Free newsletters</a></p>
      <p><a href="/write-for-us">Write for us (guest posts)</a></p>
      <p><a href="/advertise">Advertise with us</a></p>
      <p><a href="mailto:${esc(site.email)}?subject=${encodeURIComponent('[LISTING] Business listing')}">Get your business listed</a></p>
      <p><a href="mailto:${esc(site.email)}?subject=${encodeURIComponent('[SPONSORED] Sponsored content')}">Sponsored content</a></p>
      <p><a href="mailto:${esc(site.email)}">${esc(site.email)}</a></p>
      ${site.phone ? `<p>${esc(site.phone)}</p>` : ''}
    </div>
  </div>
  <div class="wrap footer-legal">
    <p>Some links on this website are partner links. We may receive a commission from qualifying purchases. Advertisers and partners never buy, edit or approve our news coverage. <a href="/standards#commercial">How we label commercial content</a>.</p>
    ${tvFooterNote()}
    <p>© ${new Date().getFullYear()} ${esc(site.name)}, ${esc(site.network)}.</p>
  </div>
  <!-- gs-powered-by --><div class="gs-powered-by" style="display:flex;justify-content:center;align-items:center;width:100%;grid-column:1/-1;clear:both;box-sizing:border-box;padding:18px 12px 8px;margin:0"><a href="https://getservices.ai/" target="_blank" rel="noopener nofollow" aria-label="Powered by GetServices.ai" title="Powered by GetServices.ai" style="display:inline-flex;align-items:center;gap:10px;padding:8px 16px;background:#fff;border:1px solid #2563EB;border-radius:10px;color:#2563EB;font:500 15px/1.2 system-ui,-apple-system,'Segoe UI',Roboto,Arial,sans-serif;text-decoration:none;box-shadow:none;width:auto;max-width:100%"><img src="https://getservices.ai/airo-assets/images/logo/favicon" alt="GetServices.ai logo" width="20" height="20" loading="lazy" decoding="async" style="width:20px;height:20px;min-width:20px;border-radius:4px;margin:0;padding:0;display:block;border:0"><span style="color:#2563EB;font:inherit;white-space:nowrap">Powered by <b style="font-weight:700;color:#2563EB">GetServices.ai</b></span></a></div>
</footer>
<div id="site-toast" class="site-toast" role="status" aria-live="polite" hidden></div>
<script type="application/json" id="advertise-config">${JSON.stringify({
    site: site.name,
    email: site.email,
    packages: [...new Map(PACKAGES.map(([type, name, desc]) => [name, { type, name, desc }])).values()],
    sections: chrome.sections.filter((s) => s.commerce_allowed && !s.parent_slug && !NO_AD_SECTIONS.includes(s.slug)).map((s) => ({ slug: s.slug, name: s.name })),
  }).replace(/</g, '\\u003c')}</script>
<script src="/js/advertise.js?v=1" defer></script>
<script>
(() => {
  // Live timestamps: "12 min ago" stamps tick every 30 s; the masthead "Updated" time follows the newest update.
  const tz = ${JSON.stringify(site.tz)};
  const day = (d) => new Intl.DateTimeFormat('en-CA', { timeZone: tz, year: 'numeric', month: '2-digit', day: '2-digit' }).format(d);
  const rel = (iso) => {
    const s = Math.max(0, (Date.now() - new Date(iso).getTime()) / 1000);
    if (s < 90) return 'just now';
    if (s < 3600) return Math.round(s / 60) + ' min ago';
    if (s < 86400) return Math.round(s / 3600) + ' hr ago';
    return new Intl.DateTimeFormat('en-US', { timeZone: tz, month: 'short', day: 'numeric' }).format(new Date(iso));
  };
  const clock = (iso) => {
    const d = new Date(iso);
    const pre = day(d) === day(new Date()) ? '' : new Intl.DateTimeFormat('en-US', { timeZone: tz, month: 'short', day: 'numeric' }).format(d) + ', ';
    return pre + new Intl.DateTimeFormat('en-US', { timeZone: tz, hour: 'numeric', minute: '2-digit' }).format(d) + ' ET';
  };
  const tick = () => document.querySelectorAll('time[data-ago]').forEach((t) => { t.textContent = rel(t.dateTime); });
  const mast = document.querySelector('.masthead-updated time');
  const poll = () => {
    if (document.hidden) return;
    fetch('/api/updated').then((r) => r.ok ? r.json() : null).then((j) => {
      if (j && j.updated_at && mast && j.updated_at > mast.dateTime) mast.dateTime = j.updated_at;
      if (mast) mast.textContent = clock(mast.dateTime);
    }).catch(() => {});
  };
  tick();
  setInterval(tick, 30000);
  if (mast) setInterval(poll, 60000);
  document.addEventListener('visibilitychange', () => { if (!document.hidden) { tick(); if (mast) poll(); } });
})();
</script>
<script>
(() => {
  // The More menu closes on Escape, on a click outside it and after choosing a link.
  const more = document.getElementById('nav-more');
  document.addEventListener('click', (e) => { if (more.open && (!more.contains(e.target) || e.target.closest('.nav-panel a'))) more.open = false; });
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape' && more.open) { more.open = false; more.querySelector('summary').focus(); } });
  // Every form shows it is working the moment it is submitted.
  document.addEventListener('submit', (e) => {
    const f = e.target;
    if (!(f instanceof HTMLFormElement) || f.method.toLowerCase() !== 'post') return;
    const b = f.querySelector('button[type=submit], button:not([type])');
    if (b) { b.dataset.label = b.textContent; b.textContent = 'Sending…'; b.disabled = true; b.setAttribute('aria-busy', 'true'); }
  });
  window.addEventListener('pageshow', () => document.querySelectorAll('button[aria-busy]').forEach((b) => { b.disabled = false; b.removeAttribute('aria-busy'); if (b.dataset.label) b.textContent = b.dataset.label; }));
  // A picture that fails to load is swapped for a neat section plate (cards) or removed, never a broken icon.
  window.addEventListener('error', (e) => {
    const img = e.target;
    if (!(img instanceof HTMLImageElement)) return;
    const fig = img.closest('.card-figure, .card-thumb, .story-figure, .shop-img, .premium-img');
    if (!fig) return;
    if (fig.classList.contains('card-figure')) {
      const card = fig.closest('.card');
      const label = card?.querySelector('.card-section')?.textContent || 'Boston Daily';
      fig.className = 'card-figure card-figure-empty'; fig.innerHTML = '<span></span>'; fig.firstChild.textContent = label;
    } else if (fig.classList.contains('shop-img') || fig.classList.contains('premium-img')) {
      img.style.visibility = 'hidden';
    } else fig.remove();
  }, true);
  document.querySelectorAll('.card-figure img, .card-thumb img, .story-figure img').forEach((img) => {
    if (img.complete && img.naturalWidth === 0 && img.getAttribute('src')) img.dispatchEvent(new Event('error'));
  });
  // Confirmation after any submission, on every page.
  const p = new URLSearchParams(location.search);
  const msgs = {
    sent: p.get('sent') === '1' && (location.pathname.startsWith('/advertise')
      ? 'Thank you. Your inquiry was received and saved. Our partnerships team will reply by email.'
      : 'Thank you. You are subscribed. Look for your first email tomorrow morning.'),
    comment: { sent: 'Thank you. Your comment was received and will appear once an editor approves it.', error: 'Your comment was not sent: add your name and at least 10 characters.', slow: 'Your comment was not sent: please wait a few minutes and try again.' }[p.get('comment')],
    unsubscribed: p.get('unsubscribed') && 'You have been unsubscribed.',
    error: p.get('error') && ({ email: 'Not sent: please enter a valid email address.', choose: 'Not sent: choose at least one newsletter.' }[p.get('error')] || 'Not sent: ' + p.get('error')),
  };
  const key = Object.keys(msgs).find((k) => msgs[k]);
  if (!key) return;
  const t = document.getElementById('site-toast');
  const bad = key === 'error' || (key === 'comment' && p.get('comment') !== 'sent');
  t.textContent = msgs[key];
  t.className = 'site-toast ' + (bad ? 'site-toast-err' : 'site-toast-ok');
  t.hidden = false;
  const close = document.createElement('button'); close.type = 'button'; close.textContent = '×'; close.setAttribute('aria-label', 'Dismiss'); close.onclick = () => { t.hidden = true; }; t.append(close);
  setTimeout(() => { t.hidden = true; }, 10000);
  const inPage = document.querySelector('form .flash, #comments .flash') || document.querySelector('.flash');
  if (inPage) inPage.scrollIntoView({ block: 'center' });
  // Clean the address bar so a refresh does not repeat the message.
  ['sent', 'comment', 'unsubscribed', 'error'].forEach((k) => p.delete(k));
  history.replaceState(null, '', location.pathname + (p.toString() ? '?' + p : '') + location.hash);
})();
</script>
<script>
(() => {
  // Counts this page view once it has been on screen for a second. No cookies; see /privacy.
  if (navigator.webdriver || !navigator.sendBeacon) return;
  let timer, sent = false;
  const check = () => {
    clearTimeout(timer);
    if (!sent && document.visibilityState === 'visible' && !document.prerendering) timer = setTimeout(() => { sent = true; navigator.sendBeacon('/api/visit'); }, 1000);
  };
  document.addEventListener('visibilitychange', check);
  document.addEventListener('prerenderingchange', check);
  check();
})();
</script>
</body>
</html>`;
}
