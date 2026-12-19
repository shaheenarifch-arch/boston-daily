// Case TV: a TV-style player at the top of a case page (first used on I Am Jane Doe) that plays
// curated news clips from YouTube one after another, newest first, muted until the reader taps for sound.
// The clips come from the case_videos table (migrations/0020_case_videos.sql). Nothing is hosted here,
// so it costs nothing to run. Help for readers: the line under the title says how it works.
import { esc } from '../util.js';

export async function caseVideos(db, slug, limit = 12) {
  try {
    const { results } = await db.prepare('SELECT video_id, title, channel FROM case_videos WHERE section_slug = ? AND active = 1 ORDER BY sort_order DESC, added_at DESC LIMIT ?').bind(slug, limit).all();
    return results || [];
  } catch (e) {
    return []; // table missing on an old database: show no TV rather than break the page
  }
}

export function caseTvModule(videos, title = 'Case TV') {
  if (!videos.length) return '';
  const config = JSON.stringify(videos.map((v) => ({ id: v.video_id, title: v.title, channel: v.channel }))).replace(/</g, '\\u003c');
  return `<section class="bdtv casetv" aria-labelledby="casetv-h" data-casetv>
    <header class="bdtv-head">
      <h2 class="bdtv-title" id="casetv-h"><span class="bdtv-onair"><span class="bdtv-dot" aria-hidden="true"></span>On air</span> ${esc(title)}</h2>
      <p class="bdtv-help">The latest news reports on this case, newest first. Starts muted: tap <strong>Sound on</strong> to listen, or pick a report below.</p>
    </header>
    <div class="bdtv-set">
      <div class="bdtv-screen">
        <div class="bdtv-player" id="casetv-player"></div>
        <p class="bdtv-loading" data-casetv-loading>Tuning in…</p>
      </div>
      <div class="bdtv-bar">
        <p class="bdtv-now" aria-live="polite"><span class="bdtv-now-label">Now playing</span> <a data-casetv-now href="https://www.youtube.com/watch?v=${esc(videos[0].video_id)}" target="_blank" rel="noopener">${esc(videos[0].title)}</a> <span class="bdtv-src" data-casetv-src>· ${esc(videos[0].channel)}</span></p>
        <div class="bdtv-controls">
          <button type="button" class="bdtv-btn" data-casetv-sound aria-pressed="false">🔊 Sound on</button>
          <button type="button" class="bdtv-btn" data-casetv-next>Next report ⏭</button>
        </div>
      </div>
    </div>
    <ol class="casetv-list">${videos.map((v, i) => `<li><button type="button" class="casetv-pick" data-casetv-pick="${i}"><span class="casetv-pick-title">${esc(v.title)}</span> <span class="casetv-pick-src">${esc(v.channel)}</span></button></li>`).join('')}</ol>
    <p class="casetv-note">Reports from news channels on YouTube. Boston Daily does not produce or edit them. <a href="https://www.youtube.com/t/terms" target="_blank" rel="noopener">YouTube terms</a>.</p>
    <script type="application/json" id="casetv-config">${config}</script>
    <script src="/js/case-tv.js?v=1" defer></script>
  </section>`;
}
