import { esc } from '../util.js';

// GetServices.ai house ad for the front-page right rail, under the Flower of Heaven delivery ad,
// where the rail had blank space (editor's request, Dec 12, 2026). GetServices.ai is the network
// that publishes Boston Daily, so it is labeled as a house ad. The photo is a real Pexels photo
// (pexels.com/photo/3182805) that getservices.ai itself uses on its home page.
const GS = 'https://getservices.ai';
const GS_IMAGE = 'https://images.pexels.com/photos/3182805/pexels-photo-3182805.jpeg?auto=compress&w=600';

export function getServicesRailAd(campaign = 'rail') {
  const utm = `utm_source=bostondaily&utm_medium=rail&utm_campaign=${encodeURIComponent(campaign)}`;
  const call = `${GS}/schedule?${utm}`;
  const services = `${GS}/ai-services?${utm}`;
  return `<div class="module gs-rail" aria-label="Advertisement: GetServices.ai">
    <p class="gs-kicker">Ad · From our publisher, GetServices.ai</p>
    <a class="gs-photo" href="${esc(services)}" target="_blank" rel="noopener" tabindex="-1" aria-hidden="true"><img src="${esc(GS_IMAGE)}" alt="Business team working together – GetServices.ai AI services" loading="lazy" decoding="async"></a>
    <p class="gs-title">AI agents and chatbots for your small business, live in 24 hours</p>
    <p class="gs-text">Answer customers, book appointments and automate busywork with AI. Built and run for you by GetServices.ai.</p>
    <div class="fd-ctas">
      <a class="pf-cta gs-cta" href="${esc(call)}" target="_blank" rel="noopener">Book a free call <span aria-hidden="true">→</span></a>
      <a class="fd-more" href="${esc(services)}" target="_blank" rel="noopener">AI services <span aria-hidden="true">→</span></a>
    </div>
    <p class="pf-note">GetServices.ai publishes Boston Daily. <a href="/standards#commercial">How we label ads</a></p>
  </div>`;
}
