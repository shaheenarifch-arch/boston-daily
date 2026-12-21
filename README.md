# Boston Daily

A daily digital newspaper run operationally by GetServices.ai. One Cloudflare Worker serves the public reader site, the newsroom command center and the ingestion API, backed by D1.

- **Reader site**: daily edition, sections, stories with update/correction history and public sources, edition archive, Partner picks (all vendors, affiliate), Recommended Businesses (GetServices.ai network), RealSkillSet courses, Advertise With Us, editorial standards, corrections, search, RSS and sitemaps.
- **Newsroom console** (`/admin`): live pipeline, editorial queue, story editor with provenance, approvals, scheduling, updates and corrections, edition curation, commerce, business registry, ad inquiries.
- **Ingestion API**: blog bot posts (seo-controller), merchant/product sync, business registry, RealSkillSet catalog.

## Editorial rules the platform enforces

| Rule | Where |
| --- | --- |
| Lifecycle DISCOVERED → RESEARCHING → VERIFYING → DRAFTING → EDITORIAL_REVIEW → APPROVED → SCHEDULED → PUBLISHED → UPDATED / CORRECTED → ARCHIVED (+ REJECTED); no skipping | `src/lifecycle.js` |
| Newsroom stories need a human editor to approve; automated systems cannot | `approvalProblems` |
| US Politics, Health & Wellness and anything flagged sensitive always need a human | `sections.always_human`, `stories.sensitive` |
| News needs provenance: at least one non-DISCOVERY_ONLY source, all verified | `sourceProblems` |
| Hero images need recorded usage rights | `approvalProblems` |
| PUBLISHED only after the DB confirms the guarded write; version snapshot written atomically | `guardedStatusChange`, `publish` |
| Live stories change only via Update or Correction, each with a public note; all versions kept | `revisePublished` |
| Editing approved content sends it back to review | `editStory` |
| Commercial content: disclosure label + line, no newsroom byline, no news framing, no medical/financial claims, valid links, not in commerce-free sections | `commerceGateProblems` |
| No products, network modules, courses or ads on US Politics, Opinion or sensitive stories | `commerceAllowed` |
| Commercial content excluded from the news sitemap and NewsArticle schema | `src/reader/pages.js` |

## Local development

```bash
npm install
cp .dev.vars.example .dev.vars      # editor tokens + ingest secret for local use
npm run db:migrate:local
npm run db:seed:local
npm run dev                          # http://localhost:8787  (console: /admin)
npm test                             # rule unit tests
npm run test:e2e                     # full workflow against the running dev server (use a fresh local DB)
```

## Deploy to Cloudflare

```bash
npx wrangler login
npx wrangler d1 create boston_daily          # copy database_id into wrangler.toml
npm run db:migrate:remote
npm run db:seed:remote
npx wrangler secret put ADMIN_TOKENS         # "Shaheen:<long random>,Talha:<long random>"
npx wrangler secret put INGEST_SECRET        # long random; share with seo-controller + sync job
# set SITE_URL in wrangler.toml to the real domain, then:
npm run deploy
```

Then add a custom domain to the Worker in the Cloudflare dashboard, and put **Cloudflare Access** in front of `/admin*` and `/api/admin*` so editors also sign in with SSO.

**GitHub CI**: `.github/workflows/ci.yml` runs `npm test` and a `wrangler deploy --dry-run` bundle check on every pull request and on pushes to `main`. It needs no secrets and never deploys; deployment stays with the Cloudflare Git integration.

**Claude on GitHub**: `.github/workflows/claude.yml` lets anyone with write access mention `@claude` in an issue or PR to get answers, reviews or a PR with the change. One-time setup: install the [Claude GitHub App](https://github.com/apps/claude) on this repo, then add a repo secret (Settings → Secrets and variables → Actions): `CLAUDE_CODE_OAUTH_TOKEN` from `claude setup-token` (Pro/Max plan) or `ANTHROPIC_API_KEY`.

Crons (in `wrangler.toml`): every 5 minutes publishes due scheduled stories; daily at 09:50 UTC builds the edition, checks affiliate links and business site health.

## Connecting your systems

All ingest calls are `POST` JSON signed with `X-Signature: sha256=<HMAC-SHA256(body, INGEST_SECRET)>`. A ready Python client is in `integrations/boston_daily_client.py`.

| Endpoint | Sender | What happens |
| --- | --- | --- |
| `/api/ingest/blog` | seo-controller `blog_bot.py` | Creates a labeled Affiliate partner post. Auto-publishes if every gate passes and `AUTO_PUBLISH_COMMERCE=true`; otherwise waits in the editorial queue. Duplicates (same repo/path) are skipped. |
| `/api/ingest/products` | master affiliate database sync | Upserts merchants and products for every vendor; rejects invalid links; `full_sync` deactivates anything missing. |
| `/api/ingest/businesses` | registry sync | Upserts Recommended Businesses. |
| `/api/ingest/courses` | RealSkillSet | Upserts the course catalog. |

## Configuration

`wrangler.toml` `[vars]`: `SITE_NAME`, `SITE_URL`, `TIMEZONE`, `CONTACT_EMAIL`, `CONTACT_PHONE`, `NETWORK_NAME`, `AUTO_PUBLISH_COMMERCE`.
Sections are rows in the `sections` table (add a niche by inserting a row). The business seed in `seed/seed.sql` is a starting point; verify it against the master file.

## Phase 2 (not in this release)

Subscriber accounts, saved stories, newsletters and paywall; RealSkillSet checkout and My Courses; ad server and campaign scheduling; licensed wire, sports data and photo adapters; the Newsroom AI pod's automated discovery/research feeding DISCOVERED stories through the admin API.

## Advertise smart form

Every Advertise link (masthead, footer, ad boxes, the Advertise page) opens a 5-step form (`public/js/advertise.js`, server side in `src/advertise.js`): business details with website auto-fill, package and sections, ad copy (3 suggestions plus Shorter / More premium / More urgent / Friendlier), the house-policy check, then contact and send. Without JavaScript the links go to `/advertise` and its plain form.

- **AI is optional.** Set `ANTHROPIC_API_KEY` (`npx wrangler secret put ANTHROPIC_API_KEY`) to have Claude (`claude-haiku-5-5`) write the auto-fill and ad copy. Without the key, or when a call fails (no credit, rate limit, outage, refusal) or a visitor passes 20 AI calls an hour, the form uses the website's meta tags and built-in copy templates. Submitting never depends on the AI.
- **House policy** (`policyProblems`): political ads, weapons, adult content, counterfeit goods, crypto schemes, health/financial claims and US Politics or Opinion placements are blocked; missing landing pages, shouting, news-like wording and health/finance advertisers are flagged for review. The check runs in the form and again on submit. A blocked ad can still be sent; it is saved marked BLOCKED for the team to follow up.
- **Submissions** land in the existing `inquiries` table and the Ad inquiries console view, with the package, sections, ad copy, copy source and policy verdict in the message.
- Website look-ups only reach public http(s) hosts (no private or local addresses), follow at most 3 safe redirects, and read at most 200 KB within 5 seconds.

## Admin analytics

The admin Live page shows unique visitors and page views (counted without cookies, and only when a browser shows the page: the footer script posts to `/api/visit`), newsletter subscribers, and Google Search Console data.

**Connect Google Search Console**

1. In Google Cloud Console, enable the **Google Search Console API** and the **Google Site Verification API**, and create a **service account**. Create a JSON key for it and download the file.
2. In Cloudflare, add the whole file as the Worker secret `GSC_SERVICE_ACCOUNT`. `GSC_SITE` is already set in `wrangler.toml`.
3. On the Live page, press **Connect Google Search**. The service account verifies the site with an ownership file served by the Worker and becomes an owner of the property. This is used because Search Console's **Add user** form rejects new service accounts with "email not found".

Reports are cached for 6 hours; use Refresh on the Live page to update sooner.

## Partner Offers

Category-matched products from every affiliate merchant, in the side panel of section and story pages (`src/offers.js`). Desktop shows up to 4 (sticky, stops before the footer), tablet 3, mobile 2 after the article.

- **Scoring:** exact subcategory +100, primary category +70, each approved tag (category keywords or headline words) +15, region match +20, in stock +15, active promotion +10, editorially featured +10. Expired promotions, out-of-stock, missing image/link and region-ineligible products are excluded. Products that match nothing never fill the module; with fewer than two matches it shows one strong match or nothing. Commission plays no part.
- **Never automatic** on US Politics, Opinion/Columns, sensitive stories (and crime, emergencies, obituaries): an editor can hand-pick products for a page, and only products marked `sensitive_ok` will show there.
- **Disclosure:** one line above the first card; the footer carries the short partner-link line. Paid placements (`sponsored`) show a Sponsored label.
- **Editors** (`/api/admin`): `PATCH /products/:id` (tags, extra_sections, regions, section_slug, category, promo_label/start/end, featured, sponsored, sensitive_ok, availability, status) · `PATCH /offers/sections/:slug` (partner_offers on/off, offer_tags) · `PATCH /offers/stories/:id` (partner_offers on/off, partner_offer_ids) · `GET /offers/preview?story=|section=` · `GET /offers/stats?days=30`.
- **Merchant sync** (`/api/ingest/products`) may send `tags`, `sections`, `regions`, `promo_label`, `promo_start`, `promo_end`, `sponsored`; fields it omits keep their editor values.
- **Analytics:** `offer_stats` counts impressions and clicks per day, page category and product. No story, candidate or viewpoint is recorded, and merchant tracking links are not changed.

## Guest posts ("Write for Us")

- **Reader side**: `/write-for-us` (guidelines + 3-step form), linked from the Opinion, Columns and Analysis pages, the end of every opinion story, the footer and the Contact page. After sending, the author gets a reference number (GP-12345) and a private status page at `/guest-post/status` (Received → In review → Accepted → Scheduled → Live, or Changes requested / Declined). With "changes requested" the author edits and resubmits from that page.
- **Approval**: only the **Shaheen** console login can accept, request changes or decline (`GUEST_APPROVERS` in `src/lifecycle.js`). Accept creates an Opinion story (byline "Name | Guest Contributor", `source_system = 'guest'`) in the editorial queue, and that story can also only be approved by Shaheen. Other editors and automated systems are blocked.
- **Emails** (`src/guest-posts.js`, via Resend when `RESEND_API_KEY` + `NEWSLETTER_FROM` are set): author confirmation, editor alert to `EDITOR_EMAIL`, changes requested, accepted, declined, and "your post is live" with share links (sent on publish and by the 5-minute cron). Without the keys every email is logged in the submission history as "not sent".
- **Rules**: 800–1,500 words, a real photo not already used on the site, up to 3 links plus one bio link (all `nofollow ugc`), four agreement boxes, 3 submissions a day per email/IP, honeypot spam trap. Free to submit; paid placement goes to Advertise.
- **Console**: `/admin` → Guest posts.
