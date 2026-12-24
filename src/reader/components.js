import { esc, formatDateTime, relativeStamp, money, sectionPath } from '../util.js';
import { excerpt } from '../markdown.js';
import { campaignFor, productAdsFor } from '../ads.js';

export const SITE = (env) => ({
  name: env.SITE_NAME || 'Boston Daily',
  tagline: env.SITE_TAGLINE || 'A GetServices.ai publication',
  url: (env.SITE_URL || '').replace(/\/$/, ''),
  tz: env.TIMEZONE || 'America/New_York',
  email: env.CONTACT_EMAIL || 'agents@getservices.ai',
  // Correction requests on stories go here; set EDITOR_EMAIL (e.g. editor@bostondaily.us) once that inbox exists.
  editorEmail: env.EDITOR_EMAIL || env.CONTACT_EMAIL || 'agents@getservices.ai',
  editorName: env.EDITOR_NAME || 'Shaheen Arif',
  phone: env.CONTACT_PHONE || '',
  // Physical postal address (street or PO box) printed in every newsletter email, as CAN-SPAM requires.
  mailingAddress: env.MAILING_ADDRESS || '',
  network: env.NETWORK_NAME || 'GetServices.ai',
});

/** Commercial modules never appear on politics, opinion or sensitive pages. */
export function commerceAllowed(section, story) {
  if (!section) return false;
  if (!section.commerce_allowed) return false;
  if (section.parent && !section.parent.commerce_allowed) return false;
  if (story && story.sensitive) return false;
  return true;
}

const TYPE_LABEL = { analysis: 'Analysis', opinion: 'Opinion', feature: 'Feature' };

/**
 * "Updated 12 min ago" when the story was updated with new developments since publishing,
 * "Corrected …" when its latest change was a correction, otherwise "Published …".
 * The <time data-ago> keeps ticking in the browser (see layout.js).
 */
export function storyStamp(s, tz) {
  const updated = s.last_updated_at || '';
  const corrected = s.corrected_at || '';
  const [label, iso, cls] = corrected && corrected > updated ? ['Corrected', corrected, ' stamp-corrected']
    : updated ? ['Updated', updated, ' stamp-updated']
    : ['Published', s.published_at, ''];
  if (!iso) return '';
  return `<span class="stamp${cls}">${label} <time datetime="${esc(iso)}" data-ago title="${esc(formatDateTime(iso, tz))}">${esc(relativeStamp(iso, tz))}</time></span>`;
}

export function storyCard(s, { size = 'm', tz, showSection = true, showDek = true, seenImages = null, showImage = true } = {}) {
  const commercial = s.lane === 'partner_commerce';
  const kicker = commercial
    ? `<span class="label label-commerce">${esc(s.disclosure_label || 'Partner Content')}</span>`
    : TYPE_LABEL[s.type] ? `<span class="label label-type">${TYPE_LABEL[s.type]}</span>` : '';
  const section = showSection && s.section_name ? `<a class="card-section" href="${esc(sectionPath(s.section_slug))}">${esc(s.section_name)}</a>` : '';
  // Every story card carries its image when the story has one with recorded rights.
  // One picture appears at most once per page (seenImages is shared by every card on the page).
  // showImage: false is used where something else fills the picture slot (the front-page TV above the lead).
  let hasImg = showImage && !!(s.hero_image_url && s.hero_image_rights);
  if (hasImg && seenImages) { if (seenImages.has(s.hero_image_url)) hasImg = false; else seenImages.add(s.hero_image_url); }
  // Text-only medium cards get a quiet section plate so card grids stay aligned.
  const img = !hasImg ? (size === 'm' ? `<figure class="card-figure card-figure-empty" aria-hidden="true"><span>${esc(s.section_name || 'Boston Daily')}</span></figure>` : '')
    : size === 's' ? `<a class="card-thumb" href="/story/${esc(s.slug)}" tabindex="-1" aria-hidden="true"><img src="${esc(s.hero_image_url)}" alt="${esc(s.headline)}" width="96" height="96" loading="lazy" decoding="async"></a>`
    : `<figure class="card-figure"><img src="${esc(s.hero_image_url)}" alt="${esc(s.headline)}" width="800" height="450" loading="${size === 'lead' ? 'eager' : 'lazy'}" decoding="async"></figure>`;
  const dek = showDek && (s.dek || s.body) ? `<p class="card-dek">${esc(s.dek || excerpt(s.body, size === 'lead' ? 260 : 150))}</p>` : '';
  return `<article class="card card-${size}${commercial ? ' card-commercial' : ''}">
    ${img}
    <div class="card-meta">${section}${kicker}</div>
    <h3 class="card-headline"><a href="/story/${esc(s.slug)}">${esc(s.headline)}</a></h3>
    ${dek}
    <div class="card-foot">${storyStamp(s, tz)}</div>
  </article>`;
}

export function productCard(p) {
  const showBrand = p.display_name_allowed !== 0;
  const img = p.image_url && p.image_rights_ok
    ? `<img src="${esc(p.image_url)}" alt="${esc(p.name)}" loading="lazy" decoding="async">`
    : `<span class="product-noimg" aria-hidden="true">${esc((p.name || '?').slice(0, 1))}</span>`;
  return `<li class="product">
    <a class="product-link" href="/go/p/${esc(p.id)}" rel="sponsored nofollow noopener" target="_blank">
      <span class="product-img">${img}</span>
      <span class="product-name">${esc(p.name)}</span>
      ${showBrand && p.merchant_name ? `<span class="product-merchant">${esc(p.merchant_name)}</span>` : ''}
      ${p.price != null ? `<span class="product-price">${esc(money(p.price, p.currency))}</span>` : ''}
      <span class="product-cta">View deal</span>
    </a>
  </li>`;
}

export function partnerPicks(products, { title = 'Special Picks', more = '/shop' } = {}) {
  if (!products || !products.length) return '';
  return `<aside class="module module-commerce" aria-label="${esc(title)}">
    <header class="module-head">
      <h2 class="module-title">${esc(title)}</h2>
      <span class="label label-commerce">Affiliate</span>
    </header>
    <p class="module-disclosure">We may earn a commission when you buy through these links. Partners never influence our news coverage.</p>
    <ul class="product-grid">${products.map(productCard).join('')}</ul>
    <a class="module-more" href="${esc(more)}">See all special picks</a>
  </aside>`;
}

/**
 * Front-page "Shop" band: a print-style advertising strip. Products only (no business names
 * beyond the merchant when allowed), always labeled Advertisement with an affiliate disclosure.
 */
export function shopBand(products, { title = 'Shop the day' } = {}) {
  const list = (products || []).filter((p) => p.image_url && p.image_rights_ok).slice(0, 6);
  if (list.length < 3) return '';
  return `<section class="shop-band" aria-label="Advertisement">
    <header class="shop-head"><span class="label label-ad">Advertisement</span><h2 class="shop-title">${esc(title)}</h2>
      <p class="shop-disclosure">Affiliate links. We may earn a commission; partners never influence our news coverage.</p></header>
    <ul class="shop-row">${list.map((p) => `<li class="shop-item">
      <a href="/go/p/${esc(p.id)}" rel="sponsored nofollow noopener" target="_blank">
        <span class="shop-img"><img src="${esc(p.image_url)}" alt="${esc(p.name)}" loading="lazy" decoding="async"></span>
        <span class="shop-name">${esc(p.name)}</span>
        ${p.price != null ? `<span class="shop-price">${esc(money(p.price, p.currency))}</span>` : ''}
        <span class="shop-cta">Shop now</span>
      </a></li>`).join('')}</ul>
    <a class="shop-more" href="/shop">More special picks</a>
  </section>`;
}

/** Front-page premium showcase: large product images from paid campaigns, magazine-style. */
export function premiumAds(placement = 'home') {
  // Awin affiliate websites run in the side panel (sidePanelProductAds), not here.
  const items = productAdsFor(placement, { awin: false }).flatMap((ad) => ad.items.filter((it) => it.image).slice(0, 2).map((it) => ({ ...it, ad })));
  if (items.length < 2) return '';
  return `<section class="premium" aria-label="Paid advertisement">
    <header class="premium-head"><span class="label label-ad">Paid advertisement</span><h2 class="premium-title">Premium partners</h2></header>
    <ul class="premium-grid">${items.slice(0, 4).map((it) => `<li class="premium-item">
      <a href="${esc(it.url)}" rel="sponsored noopener" target="_blank">
        <span class="premium-img"><img src="${esc(it.image)}" alt="${esc(it.name)}" loading="lazy" decoding="async"></span>
        <span class="premium-brand">${esc(it.ad.advertiser)}</span>
        <span class="premium-name">${esc(it.name)}</span>
        ${it.note ? `<span class="premium-note">${esc(it.note)}</span>` : ''}
        <span class="premium-cta">${esc(it.cta || `Shop at ${it.ad.domain}`)} →</span>
      </a></li>`).join('')}</ul>
    <p class="premium-disclosure">Advertisements from partners. Advertisers do not influence Boston Daily's news coverage.</p>
  </section>`;
}

/** Paid product advertisements for a section (see src/ads.js). Same print look as the Shop band. Awin sites run in the side panel instead (sidePanelProductAds). */
export function paidProductAds(placement) {
  return productAdsFor(placement, { awin: false }).map((ad) => `<section class="shop-band paid-ad" aria-label="Paid advertisement" data-campaign="${esc(ad.id)}">
    <header class="shop-head"><span class="label label-ad">Paid advertisement</span><h2 class="shop-title">${esc(ad.title)}</h2>
      <p class="shop-disclosure">From ${esc(ad.advertiser)} (${esc(ad.domain)}). Advertisers do not influence Boston Daily's news coverage.</p></header>
    <ul class="shop-row ${ad.items.length === 2 ? 'shop-row-2' : 'shop-row-3'}">${ad.items.map((it) => `<li class="shop-item">
      <a href="${esc(it.url)}" rel="sponsored noopener" target="_blank">
        ${it.image ? `<span class="shop-img"><img src="${esc(it.image)}" alt="${esc(it.name)}" loading="lazy" decoding="async"></span>` : ''}
        <span class="shop-name${it.image ? '' : ' shop-name-lg'}">${esc(it.name)}</span>
        ${it.note ? `<span class="${it.image ? 'shop-price' : 'shop-note'}">${esc(it.note)}</span>` : ''}
        <span class="shop-cta">${esc(it.cta || `Visit ${ad.domain}`)}</span>
      </a></li>`).join('')}</ul>
  </section>`).join('');
}

/**
 * Partner Offers (src/offers.js): category-matched products from every affiliate merchant.
 * One disclosure above the first card; "Sponsored" only on paid placements. Each card is one
 * link (image, name and button) through /go/p, so raw tracking URLs never show.
 */
export function partnerOffers(offers, ctx) {
  if (!offers || !offers.length) return '';
  const short = (t, n = 110) => { const x = String(t || '').replace(/\s+/g, ' ').trim(); return x.length > n ? `${x.slice(0, n - 1).replace(/\s+\S*$/, '')}…` : x; };
  const until = (d) => { try { return new Date(`${d}T12:00:00Z`).toLocaleDateString('en-US', { month: 'short', day: 'numeric' }); } catch { return d; } };
  return `<aside class="module partner-offers" aria-label="Products" data-section="${esc(ctx.slug || '')}">
    <p class="module-disclosure po-disclosure">We may earn a commission from these links.</p>
    <ul class="po-list">${offers.map((p, i) => {
      const merchant = p.display_name_allowed !== 0 && p.merchant_name ? p.merchant_name : '';
      const cta = p.price != null ? 'Check price' : 'View product';
      const label = `${p.name}${merchant ? ` at ${merchant}` : ''} (opens in a new tab)`;
      return `<li class="po-card po-${i + 1}">
      <a class="po-link" href="/go/p/${esc(p.id)}?po=${esc(ctx.slug || 'page')}" target="_blank" rel="sponsored nofollow noopener noreferrer" aria-label="${esc(label)}">
        <span class="po-img"><img src="${esc(p.image_url)}" alt="${esc(p.name)}" width="320" height="320" loading="lazy" decoding="async"></span>
        ${p.sponsored ? '<span class="label label-ad po-sponsored">Sponsored</span>' : ''}
        <span class="po-name">${esc(p.name)}</span>
        ${p.description ? `<span class="po-desc">${esc(short(p.description))}</span>` : ''}
        ${merchant ? `<span class="po-merchant">${esc(merchant)}</span>` : ''}
        ${p.price != null ? `<span class="po-price">${esc(money(p.price, p.currency))}</span>` : ''}
        ${p.promo_label ? `<span class="po-promo">${esc(p.promo_label)}${p.promo_end ? ` · until ${esc(until(p.promo_end))}` : ''}</span>` : ''}
        <span class="po-cta">${cta}</span>
      </a></li>`;
    }).join('')}</ul>
  </aside>`;
}

/**
 * Homepage side panel: "The Daily Edit", a magazine-style pick of partner products.
 * One large lead product, then numbered finds, each from a different partner and category.
 * Always labeled Affiliate with a disclosure; links go through /go/p so tracking URLs never show.
 * sectionName: slug -> display name for the category kicker.
 */
export function partnerEdit(items, sectionName = {}) {
  if (!items || items.length < 3) return '';
  const merchantOf = (p) => (p.display_name_allowed !== 0 && p.merchant_name ? p.merchant_name : '');
  const link = (p, cls, inner) => {
    const m = merchantOf(p);
    return `<a class="${cls}" href="/go/p/${esc(p.id)}?po=home" target="_blank" rel="sponsored nofollow noopener noreferrer" aria-label="${esc(`${p.name}${m ? ` at ${m}` : ''} (opens in a new tab)`)}">${inner}</a>`;
  };
  const meta = (p) => `<span class="pe-cat">${esc(sectionName[p.section_slug] || '')}</span>`;
  const [lead, ...rest] = items;
  const leadM = merchantOf(lead);
  return `<aside class="module partner-edit" aria-labelledby="pe-h">
    <header class="pe-head">
      <p class="pe-kicker"><span>Special Picks</span><span class="label label-commerce">Affiliate</span></p>
      <h2 class="pe-title" id="pe-h">The Daily Edit</h2>
      <p class="pe-dek">Finds from our partner shops, chosen fresh each morning.</p>
    </header>
    ${link(lead, 'pe-lead', `<span class="pe-frame"><img src="${esc(lead.image_url)}" alt="${esc(lead.name)}" width="480" height="360" loading="lazy" decoding="async"></span>
      ${meta(lead)}<span class="pe-name pe-name-lead">${esc(lead.name)}</span>${leadM ? `<span class="pe-merchant">${esc(leadM)}</span>` : ''}<span class="pe-cta">View product <span aria-hidden="true">→</span></span>`)}
    <ol class="pe-list">${rest.map((p) => {
      const m = merchantOf(p);
      return `<li>${link(p, 'pe-item', `<span class="pe-thumb"><img src="${esc(p.image_url)}" alt="${esc(p.name)}" width="96" height="96" loading="lazy" decoding="async"></span>
        <span class="pe-text">${meta(p)}<span class="pe-name">${esc(p.name)}</span>${m ? `<span class="pe-merchant">${esc(m)}</span>` : ''}</span>`)}</li>`;
    }).join('')}</ol>
    <p class="module-disclosure pe-disclosure">We may earn a commission when you buy through these links, at no extra cost to you. Partners never influence our news coverage.</p>
    <a class="module-more" href="/shop">See all special picks <span aria-hidden="true">→</span></a>
  </aside>`;
}

/**
 * Product images from the network's Awin affiliate websites, in the side panel (see src/ads.js).
 * partnerRows: active product rows (any order) for ads that pull affiliate products into their block on
 * this placement. Those cards link through /go/p and sit under their own Affiliate label.
 */
export function sidePanelProductAds(placement, partnerRows = []) {
  const byId = new Map(partnerRows.map((p) => [p.id, p]));
  return productAdsFor(placement, { awin: true }).map((ad) => {
    const pp = ad.partnerProducts?.placements.includes(placement) ? ad.partnerProducts : null;
    const extra = pp ? pp.ids.map((id) => byId.get(id)).filter((p) => p && p.image_url && p.image_rights_ok) : [];
    const replaced = new Set(extra.length ? (pp.replaces || []) : []);
    const items = ad.items.filter((it) => !replaced.has(it.name));
    const merchant = extra.find((p) => p.display_name_allowed !== 0 && p.merchant_name)?.merchant_name || '';
    return `<aside class="module module-commerce paid-ad" aria-label="Paid advertisement" data-campaign="${esc(ad.id)}">
    <header class="module-head"><h2 class="module-title">${esc(ad.title)}</h2><span class="label label-ad">Paid advertisement</span></header>
    <p class="module-disclosure">From ${esc(ad.advertiser)} (${esc(ad.domain)}). Advertisers do not influence Boston Daily's news coverage.</p>
    <ul class="product-grid">${items.map((it) => `<li class="product">
      <a class="product-link" href="${esc(it.url)}" rel="sponsored noopener" target="_blank">
        ${it.image ? `<span class="product-img"><img src="${esc(it.image)}" alt="${esc(it.name)}" loading="lazy" decoding="async"></span>` : ''}
        <span class="product-name">${esc(it.name)}</span>
        ${it.note ? `<span class="product-price">${esc(it.note)}</span>` : ''}
        <span class="product-cta">${esc(it.cta || `Visit ${ad.domain}`)}</span>
      </a></li>`).join('')}</ul>
    ${extra.length ? `<div class="ad-partner-products">
      <p class="module-head ad-partner-head"><span class="module-subtitle">${merchant ? `${esc(merchant)} city passes` : 'City passes'}</span><span class="label label-commerce">Affiliate</span></p>
      <p class="module-disclosure">We may earn a commission from these links.</p>
      <ul class="product-grid">${extra.map(productCard).join('')}</ul>
    </div>` : ''}
  </aside>`;
  }).join('');
}

/** The featured GetServices.ai marketplace: AI tools first, then agencies and service providers. */
export const MARKETPLACE = {
  name: 'GetServices.ai Marketplace',
  blurb: 'AI tools and agencies in one searchable directory.',
  url: 'https://getservices.ai/marketplace/listings?utm_source=bostondaily&utm_medium=network&utm_campaign=marketplace',
};

/** Large featured banner for the marketplace (Recommended businesses page). */
export function marketplaceFeature(network) {
  return `<section class="biz-featured" aria-label="Featured: ${esc(MARKETPLACE.name)}">
    <p class="biz-featured-kicker">Featured</p>
    <h2 class="biz-featured-title">${esc(MARKETPLACE.name)}</h2>
    <p class="biz-featured-blurb">${esc(MARKETPLACE.blurb)}</p>
    <ul class="biz-featured-tracks"><li><strong>AI tools</strong> Software and apps you can start using today</li><li><strong>Agencies</strong> Teams that build and run AI for you</li></ul>
    <a class="biz-featured-cta" href="${esc(MARKETPLACE.url)}" target="_blank" rel="noopener">Browse the directory <span aria-hidden="true">→</span></a>
    <p class="module-disclosure">Part of the ${esc(network)} network.</p>
  </section>`;
}

export function networkModule(businesses, network, { title = 'From our network' } = {}) {
  if (!businesses || !businesses.length) return '';
  return `<aside class="module module-network" aria-label="${esc(title)}">
    <header class="module-head"><h2 class="module-title">${esc(title)}</h2></header>
    <p class="module-disclosure">These businesses are part of the ${esc(network)} network.</p>
    <ul class="biz-list"><li class="biz-list-featured">
      <span class="label">Featured</span>
      <a href="${esc(MARKETPLACE.url)}" target="_blank" rel="noopener"><strong>${esc(MARKETPLACE.name)}</strong></a>
      <span>${esc(MARKETPLACE.blurb)}</span>
    </li>${businesses.map((b) => `<li>
      <a href="/businesses/${esc(b.slug)}"><strong>${esc(b.name)}</strong></a>
      <span>${esc(b.short_description || '')}</span>
    </li>`).join('')}</ul>
    <a class="module-more" href="/businesses">All recommended businesses</a>
  </aside>`;
}

export function courseModule(courses, network, { title = 'Skill Center' } = {}) {
  if (!courses || !courses.length) return '';
  return `<aside class="module module-courses" aria-label="${esc(title)}">
    <header class="module-head"><h2 class="module-title">${esc(title)}</h2></header>
    <p class="module-disclosure">RealSkillSet is part of the ${esc(network)} network. Some courses are affiliate partners.</p>
    <ul class="course-list">${courses.map(courseItem).join('')}</ul>
    <a class="module-more" href="/courses">Visit the Skill Center</a>
  </aside>`;
}

export function courseItem(c) {
  const meta = [c.level, c.duration, c.format].filter(Boolean).map(esc).join(', ');
  return `<li class="course">
    <a href="/go/c/${esc(c.slug)}" rel="${c.type === 'affiliate' ? 'sponsored nofollow noopener' : 'noopener'}" target="_blank">
      <strong>${esc(c.title)}</strong>
      ${meta ? `<span class="course-meta">${meta}</span>` : ''}
      <span class="course-price">${c.price ? esc(money(c.price, c.currency)) : 'Free to start'}${c.type === 'affiliate' ? ' <span class="label label-commerce">Affiliate</span>' : ''}</span>
    </a>
  </li>`;
}

/**
 * "Paid Advertising" button: every ad and affiliate block on news pages (front page, news sections,
 * news stories) sits inside this collapsed panel, so the page reads as journalism first and readers
 * open the advertising only if they want it. Native <details>, so it works without JavaScript.
 */
export function paidAdvertising(inner, { variant = '' } = {}) {
  if (!inner || !inner.trim()) return '';
  return `<details class="paid-adv${variant ? ` paid-adv-${esc(variant)}` : ''}">
    <summary class="paid-adv-toggle"><span class="paid-adv-label">Paid Advertising</span><span class="paid-adv-hint">Offers from advertisers and affiliate partners</span><span class="paid-adv-icon" aria-hidden="true"></span></summary>
    <div class="paid-adv-body">${inner}
      <p class="paid-adv-note">Advertisements and affiliate links. We may earn a commission; advertisers never influence our news coverage. <a href="/standards">How we label advertising</a> · <a href="/advertise">Advertise with us</a></p>
    </div>
  </details>`;
}

/** Business section: affiliate partners, shown inside Paid Advertising. Links are tracked affiliate links, marked sponsored. */
export const BUSINESS_AFFILIATES = [
  {
    name: 'Printful',
    url: 'https://www.printful.com/a/getservices',
    blurb: 'Sell your own printed and embroidered merchandise, made to order one piece at a time, with no stock to hold and no minimum run.',
    uses: 'T-shirts, hoodies, hats, embroidery, posters and accessories',
    cta: 'Start with Printful',
  },
  {
    // Keeper Security via Rakuten Advertising (MID 54233, text link 2, publisher ID Lg3HrbhoGSk); tested Nov 26, 2026.
    // It lands on Keeper's own affiliate sale page; Keeper sets the price and can change it.
    name: 'Keeper Security',
    url: 'https://click.linksynergy.com/fs-bin/click?id=Lg3HrbhoGSk&offerid=2065364.2&type=3&subid=0&u1=bd-keeper',
    blurb: 'A password manager that creates, stores and fills strong passwords for you and your team, so one leaked password does not open every account.',
    uses: 'Password manager, passkeys, secure file storage and team sharing',
    cta: 'See Keeper plans',
  },
];

export function affiliatesBox(items = BUSINESS_AFFILIATES) {
  if (!items.length) return '';
  return `<aside class="module affiliates" aria-labelledby="aff-h">
    <p class="aff-kicker"><span id="aff-h">Affiliates</span><span class="label label-commerce">Affiliate</span></p>
    ${items.map((a) => `<div class="aff-item">
      <p class="aff-name">${esc(a.name)}</p>
      <p class="aff-blurb">${esc(a.blurb)}</p>
      ${a.uses ? `<p class="aff-uses">${esc(a.uses)}</p>` : ''}
      <a class="button aff-cta" href="${esc(a.url)}" target="_blank" rel="sponsored nofollow noopener noreferrer" aria-label="${esc(`${a.cta} (opens in a new tab)`)}">${esc(a.cta)}</a>
    </div>`).join('')}
    <p class="aff-note">Boston Daily may earn a commission if you sign up through these links. <a href="/standards">How we label advertising</a></p>
  </aside>`;
}

export function houseAd(site, kind = 'ADS', placement = null) {
  const ad = placement ? campaignFor(placement) : null;
  if (ad) {
    return `<aside class="module module-ad" aria-label="Advertisement" data-campaign="${esc(ad.id)}">
    <span class="label label-ad">Advertisement</span>
    <p class="ad-copy"><strong>${esc(ad.headline)}</strong><br>${esc(ad.copy)}</p>
    <a class="button" href="${esc(ad.url)}" rel="sponsored noopener" target="_blank">${esc(ad.cta)}</a>
    <p class="ad-copy" style="margin:.5rem 0 0;font-size:.75rem">From ${esc(ad.advertiser)}</p>
  </aside>`;
  }
  const pkg = { ADS: 'Display ads', SPONSORED: 'Section sponsorship', 'FRONT PAGE': 'Front page placement', LISTING: 'Business listings' }[kind] || '';
  return `<aside class="module module-ad" aria-label="Advertisement">
    <span class="label label-ad">Advertisement</span>
    <p class="ad-copy">Reach ${esc(site.name)} readers. Display, front-page, section and newsletter sponsorships.</p>
    <a class="button" href="/advertise" data-advertise${pkg ? ` data-package="${esc(pkg)}"` : ''}>Advertise with us</a>
  </aside>`;
}

export function sourcesBlock(sources) {
  const pub = (sources || []).filter((s) => s.public && s.rights_type !== 'DISCOVERY_ONLY');
  if (!pub.length) return '';
  return `<section class="sources" aria-labelledby="sources-h">
    <h2 id="sources-h">Sources</h2>
    <ul>${pub.map((s) => `<li>${s.url ? `<a href="${esc(s.url)}" rel="noopener" target="_blank">${esc(s.title)}</a>` : esc(s.title)}${s.publisher ? `, ${esc(s.publisher)}` : ''}</li>`).join('')}</ul>
  </section>`;
}

export function noticesBlock(notices, tz) {
  if (!notices || !notices.length) return '';
  return `<section class="notices" aria-label="Updates and corrections">
    ${notices.map((n) => `<p class="notice notice-${esc(n.kind)}"><strong>${n.kind === 'correction' ? 'Correction' : 'Update'}, ${esc(formatDateTime(n.created_at, tz))}:</strong> ${esc(n.note)}</p>`).join('')}
  </section>`;
}

export function emptyState(message, action = '') {
  return `<div class="empty"><p>${esc(message)}</p>${action}</div>`;
}
