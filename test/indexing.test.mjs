import { test } from 'node:test';
import assert from 'node:assert/strict';
import { shareBar, sitemap } from '../src/reader/pages.js';
import { subscribeBox } from '../src/newsletter.js';

test('share buttons link straight to each network, never through /share/', () => {
  const out = shareBar({ slug: 'a-story', headline: 'Rain & "wind"' }, { url: 'https://bostondaily.us' });
  assert.doesNotMatch(out, /href="\/share\//);
  assert.equal((out.match(/<a /g) || []).length, 5);
  assert.match(out, /href="mailto:\?subject=Rain%20%26%20%22wind%22&amp;body=https%3A%2F%2Fbostondaily\.us%2Fstory%2Fa-story"/);
  assert.match(out, /facebook\.com\/sharer\/sharer\.php\?u=https%3A%2F%2Fbostondaily\.us%2Fstory%2Fa-story/);
});
test('the sitemap lists the newsletter page and no redirecting address', async () => {
  const all = [[], [{ slug: 'local' }, { slug: 'weather' }], []];
  const env = { SITE_URL: 'https://bostondaily.us', DB: { prepare: () => ({ all: async () => ({ results: all.shift() }) }) } };
  const xml = await (await sitemap(env)).text();
  assert.match(xml, /<loc>https:\/\/bostondaily\.us\/newsletters<\/loc>/);
  assert.match(xml, /<loc>https:\/\/bostondaily\.us\/section\/local<\/loc>/);
  assert.match(xml, /<loc>https:\/\/bostondaily\.us\/weather<\/loc>/);
  assert.doesNotMatch(xml, /section\/weather/);
});
test('the local sign-up box posts to /subscribe', () => {
  const box = subscribeBox({ local: true });
  assert.match(box, /action="\/subscribe"/);
  assert.match(box, /Boston and Massachusetts news by email/);
});
