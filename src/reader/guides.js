import { esc } from '../util.js';

// Massachusetts guides: evergreen local pages linked from the front page, the Local page and every news story,
// so readers and search engines can always reach them. To change the list, edit GUIDES below.
// - slug: the story's address (/story/<slug>). A guide shows only while that story is published.
// - until: optional last day to show a seasonal guide (YYYY-MM-DD).
// Why internal links matter: https://developers.google.com/search/docs/crawling-indexing/links-crawlable
export const GUIDE_GROUPS = { living: 'Living in Boston', howto: 'Boston How-To', laws: 'Massachusetts laws', towns: 'Town guides' };
export const GUIDES = [
  { group: 'living', slug: 'boston-living-guide-2027', label: 'Boston living guide 2027: where to live, rent and getting around' },
  { group: 'living', slug: 'greater-boston-living-guide-neighborhoods-mbta-museums-seasons-day-trips', label: 'Greater Boston: neighborhoods, the T, museums and day trips' },
  { group: 'living', slug: 'things-to-do-boston-fall-winter-2026-holiday-events-guide', label: 'Things to do in Boston this winter', until: '2027-02-28' },
  { group: 'living', slug: 'boston-theater-concerts-arts-season-2026-27-bso-boston-ballet-broadway-huntington-mfa-ica', label: 'Theater, concerts and arts: the 2026-27 season', until: '2027-06-30' },
  { group: 'howto', slug: 'massachusetts-heap-home-heating-assistance-2026-2027', label: 'Get help with heating bills', until: '2027-04-30' },
  { group: 'howto', slug: 'boston-how-to-snow-emergency-parking-shoveling-rules-fines-space-savers-2026-2027', label: 'Snow emergency parking and shoveling rules', until: '2027-04-15' },
  { group: 'howto', slug: 'boston-how-to-property-tax-third-quarter-bill-february-1-2027-residential-exemption-abatement', label: 'Property tax: the Feb. 1 deadline and exemptions', until: '2027-04-01' },
  { group: 'howto', slug: 'boston-how-to-christmas-tree-pickup-holiday-trash-schedule-2026-2027', label: 'Christmas tree pickup and holiday trash', until: '2027-01-15' },
  { group: 'howto', slug: 'massachusetts-textile-disposal-ban-donate-recycle-clothes', label: 'Old clothes can’t go in the trash: what to do' },
  { group: 'howto', slug: 'boston-how-to-heavy-rain-wind-storm-alertboston-311-power-outage-numbers-flooded-basement', label: 'Heavy rain, wind and power outages: who to call' },
  { group: 'laws', slug: 'massachusetts-medical-debt-credit-report-ban-105-cmr-95-january-2027-contracts-january-15-april-15-explained', label: 'Medical debt and your credit report: the new rule' },
  { group: 'laws', slug: 'massachusetts-paid-family-medical-leave-2027-contribution-shift-employers-family-leave-max-benefit-1284', label: 'Paid family and medical leave in 2027' },
  { group: 'laws', slug: 'massachusetts-move-over-law-march-1-2027-disabled-utility-vehicles-fines-200-explained', label: 'The Move Over Law from March 1, 2027' },
  { group: 'laws', slug: 'massachusetts-2026-ballot-questions-new-laws-when-they-take-effect-public-records-cpcs-same-day-registration-nature-fund', label: 'New voter-approved laws: what changes, and when' },
  { group: 'towns', slug: 'town-guide-hopkinton', label: 'Living in Hopkinton' },
  { group: 'towns', slug: 'town-guide-holliston', label: 'Living in Holliston' },
  { group: 'towns', slug: 'town-guide-millis', label: 'Living in Millis' },
  { group: 'towns', slug: 'town-guide-sherborn', label: 'Living in Sherborn' },
];

/** Guides whose story is published and, for seasonal ones, still in date. */
export async function publishedGuides(db, today) {
  const { results } = await db.prepare(`SELECT slug FROM stories WHERE status IN ('PUBLISHED','UPDATED','CORRECTED') AND slug IN (${GUIDES.map(() => '?').join(',')})`).bind(...GUIDES.map((g) => g.slug)).all();
  const live = new Set(results.map((r) => r.slug));
  return GUIDES.filter((g) => live.has(g.slug) && (!g.until || today <= g.until));
}

const link = (g) => `<a href="/story/${esc(g.slug)}">${esc(g.label)}</a>`;

/** The full box for the front page and the Local page. */
export function guidesBox(guides) {
  const cols = Object.entries(GUIDE_GROUPS).map(([key, name]) => [name, guides.filter((g) => g.group === key)]).filter(([, list]) => list.length);
  if (!cols.length) return '';
  return `<section class="section-row guides-box" aria-labelledby="guides-title">
    <h2 class="row-title" id="guides-title">Massachusetts guides</h2>
    <div class="guides-cols">${cols.map(([name, list]) => `<div><h3 class="guides-group">${esc(name)}</h3><ul>${list.map((g) => `<li>${link(g)}</li>`).join('')}</ul></div>`).join('')}</div>
  </section>`;
}

const GROUP_OF_SECTION = { 'boston-how-to': 'howto', 'ma-laws': 'laws', hopkinton: 'towns', holliston: 'towns', sherborn: 'towns', millis: 'towns' };

/**
 * Up to four guides for the end of a story: the closest group first, then the others.
 * The starting point depends on the story, so across the site every guide gets links. Same story, same guides.
 */
export function relatedGuides(guides, story, max = 4) {
  const rest = guides.filter((g) => g.slug !== story.slug);
  if (!rest.length) return [];
  const own = GUIDES.find((g) => g.slug === story.slug)?.group || GROUP_OF_SECTION[story.section_slug];
  const seed = [...story.slug].reduce((n, c) => (n * 31 + c.charCodeAt(0)) >>> 0, 7);
  const rotate = (list) => (list.length ? [...list.slice(seed % list.length), ...list.slice(0, seed % list.length)] : []);
  return [...rotate(rest.filter((g) => g.group === own)), ...rotate(rest.filter((g) => g.group !== own))].slice(0, max);
}

export function relatedGuidesBox(guides) {
  if (!guides.length) return '';
  return `<section class="section-row guides-box" aria-labelledby="related-guides-title">
    <h2 class="row-title" id="related-guides-title">Massachusetts guides</h2>
    <ul class="guides-list">${guides.map((g) => `<li>${link(g)}</li>`).join('')}</ul>
  </section>`;
}
