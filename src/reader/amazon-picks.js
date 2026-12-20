// "Shop Amazon": four eye-catching Amazon best sellers on the front page, each link carrying the
// publisher's Amazon Associates tracking ID (bostondailyus-20). Picked from Amazon's live Best Sellers
// list on Nov 29, 2026, and each listing checked in stock with a working Add to Cart that day.
// Real Amazon product photos only. Prices are left off on purpose: they change on Amazon.
// To swap a product: replace the ASIN (the 10-character code in the Amazon URL after /dp/) and the
// image ID (the part after /images/I/ in the product photo URL, before the first dot).
import { esc } from '../util.js';
import { AMAZON_TAG } from './love-care.js';

export const AMAZON_PICKS = [
  ['B0CJZW65R3', '41fVlf8ZJyL', 'STANLEY Quencher H2.0 Tumbler, 40 oz', 'Best seller', 'The cup everyone is asking for this season.'],
  ['B085DV8T75', '71mL0rwKWNL', 'Owala FreeSip Stainless Steel Water Bottle, 24 oz', 'Top rated', 'Sip or swig, keeps drinks cold for hours.'],
  ['B015TKUPIC', '71hJgp07X1L', 'NOCO Boost GB40 1000A Portable Jump Starter', 'Winter must-have', 'Start a dead car battery on a cold Boston morning.'],
  ['B0B2RM68G2', '51ubxqzNGIL', 'BIODANCE Bio-Collagen Real Deep Mask, 4 Pack', 'Viral gift', 'The overnight face mask stocking-stuffer.'],
].map(([asin, img, name, badge, blurb]) => ({
  asin, name, badge, blurb,
  image: `https://m.media-amazon.com/images/I/${img}._AC_SL300_.jpg`,
  url: `https://www.amazon.com/dp/${asin}?tag=${AMAZON_TAG}`,
}));

export const AMAZON_BEST_SELLERS = `https://www.amazon.com/Best-Sellers/zgbs?tag=${AMAZON_TAG}`;

export function amazonPicks(items = AMAZON_PICKS) {
  if (!items.length) return '';
  const card = (p) => `<a class="az-card" href="${esc(p.url)}" target="_blank" rel="sponsored nofollow noopener" aria-label="${esc(`${p.name} on Amazon (opens in a new tab)`)}">
      <span class="az-frame"><span class="az-badge">${esc(p.badge)}</span><img src="${esc(p.image)}" alt="${esc(p.name)}" width="200" height="200" loading="lazy" decoding="async"></span>
      <span class="az-name">${esc(p.name)}</span>
      <span class="az-blurb">${esc(p.blurb)}</span>
      <span class="az-cta">Shop on Amazon <span aria-hidden="true">→</span></span>
    </a>`;
  return `<section class="az-picks" aria-labelledby="az-h" data-placement="front-amazon-picks">
    <header class="az-head">
      <div>
        <p class="az-kicker"><span class="az-ad">Advertisement</span> Amazon best sellers</p>
        <h2 class="az-title" id="az-h">Shop Amazon: today’s hot picks</h2>
      </div>
      <a class="az-all" href="${esc(AMAZON_BEST_SELLERS)}" target="_blank" rel="sponsored nofollow noopener">See all best sellers <span aria-hidden="true">→</span></a>
    </header>
    <div class="az-grid">${items.map(card).join('')}</div>
    <p class="az-note">As an Amazon Associate, Boston Daily earns from qualifying purchases. Prices and delivery are shown on Amazon. <a href="/standards#commercial">How we label commercial content</a></p>
  </section>`;
}
