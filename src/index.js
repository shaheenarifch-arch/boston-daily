import { json, errorJson } from './util.js';
import { authenticateEditor, verifyIngestSignature } from './auth.js';
import { handleAdmin } from './admin-api.js';
import { ingestBlogPost, ingestProducts, ingestBusinesses, ingestCourses } from './ingest.js';
import { publishDueScheduled, transition } from './lifecycle.js';
import { archiveEndedEvents } from './redirects.js';
import { localDate } from './util.js';
import { buildEdition } from './editions.js';
import { checkProductLinks, checkBusinessHealth, checkStoryImages, requeueStoryImageChecks } from './maintenance.js';
import { ensureDatabase } from './bootstrap.js';
import { refreshWeather } from './weather.js';
import { refreshSnowDay } from './snow-day.js';
import { refreshActivities } from './activities.js';
import { weatherPage } from './reader/weather.js';
import { verificationFile } from './gsc.js';
import { recordVisit, isReaderClick, loginLocked, recordLoginFailure } from './analytics.js';
import { subscribe, unsubscribe, newslettersPage, sendNewsletter } from './newsletter.js';
import { autofillEndpoint, copyEndpoint, checkEndpoint } from './advertise.js';
import { atlasScan } from './atlas-scan.js';
import { siteSubscribe, siteUnsubscribe } from './site-subscribe.js';
import { submitClassInquiry, submitListingRequest } from './class-inquiry.js';
import { submitDesiBooking } from './desi-booking.js';
import { recordShopClick } from './shop-clicks.js';
import { cornerFeed, cornerPost, cornerStand, cornerReplies, cornerReply, cornerReport, cornerDelete, cornerAudio } from './corner.js';
import { eventsList, eventCreate, eventEdit, eventDelete, eventGoing, eventReport, eventIcs } from './corner-events.js';
import { writeForUsPage, submitGuestPost, guestStatusPage, resubmitGuestPost, guestLiveSweep } from './guest-posts.js';
import {
  homePage, editionsArchive, sectionPage, storyPage, shopPage, businessesPage, businessProfile, coursesPage,
  advertisePage, submitInquiry, latestUpdate, submitComment, submitPageComment, shareRedirect, standardsPage, editorPage, correctionsPage, privacyPage, termsPage, contactPage, searchPage, notFound, rssFeed, sitemap, outbound, llmsTxt,
} from './reader/pages.js';

const GOOGLE_VERIFICATION = new Set(['/google3a5b0bc815cd2f55.html', '/google77d0e4245e3633a5.html']);

// ── Edge cache for public reader pages ──
// Reader pages are the same for every visitor (no cookies, no sign-in), so a copy is kept at
// Cloudflare's edge for EDGE_TTL seconds. A burst of visitors or Googlebot then mostly skips D1,
// which is what returned 500s under load. New or edited stories can take up to EDGE_TTL to show.
// How the Cache API works: https://developers.cloudflare.com/workers/runtime-apis/cache/
const EDGE_TTL = 300;
const CACHEABLE = [/^\/$/, /^\/weather\/?$/, /^\/editions$/, /^\/edition\/\d{4}-\d{2}-\d{2}\/?$/, /^\/section\/[a-z0-9-]+\/?$/, /^\/story\/[a-z0-9-]+\/?$/];
// Ad/analytics tags don't change the page, so they share one cached copy. Any other query (e.g. ?comment=) skips the cache.
const IGNORED_PARAMS = /^(utm_[a-z]+|fbclid|gclid|msclkid|ref)$/i;

function edgeCacheKey(request) {
  if (request.method !== 'GET') return null;
  const url = new URL(request.url);
  if (url.hostname.startsWith('www.') || !CACHEABLE.some((re) => re.test(url.pathname))) return null;
  if ([...url.searchParams.keys()].some((k) => !IGNORED_PARAMS.test(k))) return null;
  return new Request(`${url.origin}${url.pathname}`, { method: 'GET' });
}

const worker = {
  async fetch(request, env, ctx) {
    const key = edgeCacheKey(request);
    const cache = key && typeof caches !== 'undefined' ? caches.default : null;
    let response = cache ? await cache.match(key).catch(() => null) : null;
    if (response) {
      // Browsers get the page's normal short lifetime (e.g. 60 s), never the edge TTL or Cloudflare's 4 h default.
      response = new Response(response.body, response);
      response.headers.set('cache-control', response.headers.get('x-browser-cache-control') || 'public, max-age=60');
      response.headers.delete('x-browser-cache-control');
    } else {
      response = await worker.handleRequest(request, env, ctx);
      // One retry after a short pause: a brief D1 overload shouldn't become an error page.
      if (response.status >= 500 && (request.method === 'GET' || request.method === 'HEAD')) {
        await new Promise((r) => setTimeout(r, 250));
        response = await worker.handleRequest(request, env, ctx);
      }
      if (cache && response.status === 200 && (response.headers.get('content-type') || '').includes('text/html')) {
        const stored = new Response(response.clone().body, response);
        stored.headers.set('cache-control', `public, s-maxage=${EDGE_TTL}, max-age=0`);
        // Remember the page's own browser header so a cache hit sends that, not the edge-only one.
        stored.headers.set('x-browser-cache-control', response.headers.get('cache-control') || 'public, max-age=60');
        ctx.waitUntil(cache.put(key, stored).catch(() => {}));
      }
    }
    return response;
  },

  async handleRequest(request, env, ctx) {
    const url = new URL(request.url);
    const { pathname } = url;
    const method = request.method;

    // One canonical host: www.bostondaily.us → bostondaily.us
    if (url.hostname.startsWith('www.')) {
      url.hostname = url.hostname.slice(4);
      return Response.redirect(url.toString(), 301);
    }

    // Google Search Console ownership files (served by the Worker so the assets layer doesn't strip .html).
    if (GOOGLE_VERIFICATION.has(pathname)) {
      return new Response(`google-site-verification: ${pathname.slice(1)}`, { headers: { 'content-type': 'text/html; charset=utf-8' } });
    }

    try {
      await ensureDatabase(env.DB);

      // Ownership file for the Search Console service account (see connectSearchConsole).
      if (/^\/google[a-z0-9]+\.html$/i.test(pathname) && pathname.slice(1) === await verificationFile(env.DB)) {
        return new Response(`google-site-verification: ${pathname.slice(1)}`, { headers: { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store' } });
      }

      // ── Newsroom API (human editors only) ──
      if (pathname.startsWith('/api/admin')) {
        const ip = request.headers.get('cf-connecting-ip') || '';
        if (await loginLocked(env.DB, ip)) return errorJson('Too many wrong passwords. Try again in 15 minutes.', 429);
        const editor = await authenticateEditor(request, env);
        if (!editor) {
          if (request.headers.get('authorization')) ctx.waitUntil(recordLoginFailure(env.DB, ip));
          return errorJson('Editor sign-in required', 401);
        }
        return await handleAdmin(request, env, url, editor);
      }

      // ── Ingestion (HMAC-signed automated systems) ──
      if (pathname.startsWith('/api/ingest/') && method === 'POST') {
        const raw = await request.text();
        if (!(await verifyIngestSignature(request, raw, env))) return errorJson('Invalid signature', 401);
        let payload;
        try { payload = JSON.parse(raw); } catch { return errorJson('Body must be JSON', 400); }
        switch (pathname) {
          case '/api/ingest/blog': return await ingestBlogPost(env, payload);
          case '/api/ingest/products': return await ingestProducts(env, payload);
          case '/api/ingest/businesses': return await ingestBusinesses(env, payload);
          case '/api/ingest/courses': return await ingestCourses(env, payload);
          default: return errorJson('Unknown ingest endpoint', 404);
        }
      }

      if (pathname === '/api/inquiry' && method === 'POST') return await submitInquiry(env, request, ctx);
      if (pathname === '/api/advertise/autofill' && method === 'POST') return await autofillEndpoint(env, request);
      if (pathname === '/api/advertise/copy' && method === 'POST') return await copyEndpoint(env, request);
      if (pathname === '/api/advertise/check' && method === 'POST') return await checkEndpoint(env, request);
      if (pathname === '/api/scan' && method === 'POST') return await atlasScan(env, request);
      if (pathname === '/write-for-us' && method === 'POST') return await submitGuestPost(env, request, ctx);
      if (pathname === '/guest-post/status' && method === 'POST') return await resubmitGuestPost(env, request, url, ctx);
      if (pathname === '/subscribe' && method === 'POST') return await subscribe(env, request);
      if (pathname === '/api/subscribe' && method === 'POST') return await siteSubscribe(env, request);
      if (pathname === '/api/class-inquiry' && method === 'POST') return await submitClassInquiry(env, request, ctx);
      if (pathname === '/api/listing-request' && method === 'POST') return await submitListingRequest(env, request, ctx);
      if (pathname === '/api/desi-booking' && method === 'POST') return await submitDesiBooking(env, request, ctx);
      if (pathname === '/api/unsubscribe' && method === 'GET') return await siteUnsubscribe(env, url);
      let cm;
      if ((cm = pathname.match(/^\/story\/([a-z0-9-]+)\/comment$/)) && method === 'POST') return await submitComment(env, request, cm[1]);
      if ((cm = pathname.match(/^\/section\/([a-z0-9-]+)\/comment$/)) && method === 'POST') return await submitPageComment(env, request, cm[1]);
      // ── Boston Speakers' Corner (open podium on the 1st Amendment Page) ──
      if (pathname.startsWith('/api/corner/')) {
        let c;
        if (pathname === '/api/corner/events' && method === 'GET') return await eventsList(env, url);
        if (pathname === '/api/corner/events' && method === 'POST') return await eventCreate(env, request);
        if ((c = pathname.match(/^\/api\/corner\/events\/([a-f0-9-]{36})\/calendar\.ics$/)) && method === 'GET') return await eventIcs(env, c[1]);
        if ((c = pathname.match(/^\/api\/corner\/events\/([a-f0-9-]{36})\/(edit|delete|going|report)$/)) && method === 'POST') {
          if (c[2] === 'edit') return await eventEdit(env, request, c[1]);
          if (c[2] === 'delete') return await eventDelete(env, request, c[1]);
          if (c[2] === 'going') return await eventGoing(env, request, c[1]);
          return await eventReport(env, request, c[1], ctx);
        }
        if (pathname === '/api/corner/feed' && method === 'GET') return await cornerFeed(env, url);
        if (pathname === '/api/corner/post' && method === 'POST') return await cornerPost(env, request);
        if ((c = pathname.match(/^\/api\/corner\/audio\/([a-f0-9-]{36})$/)) && (method === 'GET' || method === 'HEAD')) return await cornerAudio(env, request, c[1], ctx);
        if ((c = pathname.match(/^\/api\/corner\/([a-f0-9-]{36})\/(stand|reply|report|delete|replies)$/))) {
          if (c[2] === 'replies' && method === 'GET') return await cornerReplies(env, c[1]);
          if (method === 'POST') {
            if (c[2] === 'stand') return await cornerStand(env, request, c[1]);
            if (c[2] === 'reply') return await cornerReply(env, request, c[1]);
            if (c[2] === 'report') return await cornerReport(env, request, c[1], ctx);
            if (c[2] === 'delete') return await cornerDelete(env, request, c[1]);
          }
        }
        return errorJson('Not found', 404);
      }
      if (pathname === '/api/visit' && method === 'POST') return recordVisit(request, env, ctx);
      if (pathname === '/api/shop-click' && method === 'POST') return await recordShopClick(request, env);
      if (pathname === '/api/health') return json({ ok: true, service: 'boston-daily' });
      if (pathname === '/api/updated' && method === 'GET') return await latestUpdate(env);

      if (method !== 'GET' && method !== 'HEAD') return errorJson('Method not allowed', 405);

      // ── Reader site ──
      if (pathname === '/') return await homePage(env);
      if (pathname === '/editions') return await editionsArchive(env);
      if (pathname === '/weather' || pathname === '/weather/') return await weatherPage(env, ctx);
      // The Weather section's own address opens the weather page.
      if (pathname === '/section/weather' || pathname === '/section/weather/') return Response.redirect(`${url.origin}/weather`, 301);
      let m;
      if ((m = pathname.match(/^\/edition\/(\d{4}-\d{2}-\d{2})\/?$/))) return await homePage(env, m[1]);
      if ((m = pathname.match(/^\/section\/([a-z0-9-]+)\/?$/))) return await sectionPage(env, m[1], ctx, url);
      // Short town addresses: bostondaily.us/hopkinton -> /section/hopkinton.
      if ((m = pathname.match(/^\/(hopkinton|holliston|sherborn|millis)\/?$/))) return Response.redirect(`${url.origin}/section/${m[1]}`, 301);
      if ((m = pathname.match(/^\/story\/([a-z0-9-]+)\/?$/))) return await storyPage(env, m[1], ctx, url);
      if ((m = pathname.match(/^\/share\/([a-z0-9-]+)\/([a-z]+)$/))) return await shareRedirect(env, m[1], m[2], ctx);
      if (pathname === '/shop') return await shopPage(env, url);
      if (pathname === '/businesses') return await businessesPage(env);
      if ((m = pathname.match(/^\/businesses\/([a-z0-9-]+)\/?$/))) return await businessProfile(env, m[1]);
      if (pathname === '/courses') return await coursesPage(env, url);
      if (pathname === '/advertise') return await advertisePage(env, url);
      if (pathname === '/write-for-us' || pathname === '/guest-posts' || pathname === '/write-for-us/') return await writeForUsPage(env);
      if (pathname === '/guest-post/status') return await guestStatusPage(env, url);
      if (pathname === '/standards') return await standardsPage(env);
      if (pathname === '/editor') return await editorPage(env);
      if (pathname === '/newsletters' || pathname === '/subscribe') return await newslettersPage(env, url);
      if (pathname === '/unsubscribe') return await unsubscribe(env, url);
      if (pathname === '/corrections') return await correctionsPage(env);
      if (pathname === '/privacy') return await privacyPage(env);
      if (pathname === '/terms') return await termsPage(env);
      if (pathname === '/contact') return await contactPage(env);
      if (pathname === '/search') return await searchPage(env, url);
      if ((m = pathname.match(/^\/go\/([pbc])\/([A-Za-z0-9-]+)$/))) return await outbound(env, m[1], m[2], ctx, url, isReaderClick(request));
      // /favicon.ico is a real 16/32/48px icon in public/ (Google Search needs a raster icon, a multiple of 48px).
      // Help: https://developers.google.com/search/docs/appearance/favicon-in-search
    if (pathname === '/llms.txt') return await llmsTxt(env);
    if (pathname === '/feed.xml') return await rssFeed(env);
      if (pathname === '/sitemap.xml') return await sitemap(env, false);
      if (pathname === '/news-sitemap.xml') return await sitemap(env, true);
      if (pathname === '/robots.txt') {
        const base = (env.SITE_URL || '').replace(/\/$/, '');
        return new Response(`User-agent: *\nDisallow: /admin/\nDisallow: /api/\nDisallow: /go/\nDisallow: /share/\nSitemap: ${base}/sitemap.xml\nSitemap: ${base}/news-sitemap.xml\n`, { headers: { 'content-type': 'text/plain' } });
      }
      return await notFound(env);
    } catch (err) {
      console.error(err);
      if (pathname.startsWith('/api/')) return errorJson('Server error', 500);
      // 503 + Retry-After tells Google the outage is temporary, so it retries instead of marking the page broken.
      // https://developers.google.com/search/docs/crawling-indexing/http-network-errors
      return new Response('Boston Daily is temporarily unavailable. Please try again shortly.', { status: 503, headers: { 'content-type': 'text/plain', 'retry-after': '60' } });
    }
  },

  async scheduled(event, env, ctx) {
    await ensureDatabase(env.DB);
    if (event.cron === '*/5 * * * *') {
      // After publishing, guest authors whose story just went live get their "your post is live" email.
      ctx.waitUntil(publishDueScheduled(env.DB).then(() => guestLiveSweep(env)).then(() => checkStoryImages(env.DB, 12)));
      // Boston weather (National Weather Service): refreshed when the cached copy is 15+ minutes old.
      ctx.waitUntil(refreshWeather(env.DB).catch((err) => console.error('weather refresh', err)));
      // Snow day odds (MetroWest schools): a few districts per run, each about every 30 minutes, November to April.
      ctx.waitUntil(refreshSnowDay(env.DB).catch((err) => console.error('snow day refresh', err)));
      // Game day weather (MetroWest, Wachusett, Foxborough hourly forecasts): one place per run, each about every 30 minutes.
      ctx.waitUntil(refreshActivities(env.DB).catch((err) => console.error('activities refresh', err)));
      return;
    }
    // Daily: build and publish today's edition, then routine link and health checks.
    ctx.waitUntil((async () => {
      await publishDueScheduled(env.DB);
      await archiveEndedEvents(env.DB, localDate(new Date(), env.TIMEZONE || 'America/New_York'), transition);
      await buildEdition(env.DB, env, { actor: 'system:edition-builder' });
      // Newsletters go out right after the edition: daily every morning, weekly on Sundays.
      console.log(await sendNewsletter(env, 'daily'));
      if (new Date().getUTCDay() === 0) console.log(await sendNewsletter(env, 'weekly'));
      await checkProductLinks(env.DB, 30);
      await checkBusinessHealth(env.DB, 15);
      // Re-check every live story photo today (the five-minute job works through the queue).
      await requeueStoryImageChecks(env.DB);
    })());
  },
};

export default worker;
