// Case TV player (see src/reader/case-tv.js). Loads the YouTube player only when the TV scrolls near view,
// plays the curated reports as one playlist, newest first, and skips any report that won't play.
(function () {
  const root = document.querySelector('[data-casetv]');
  const cfgEl = document.getElementById('casetv-config');
  if (!root || !cfgEl) return;
  let videos;
  try { videos = JSON.parse(cfgEl.textContent); } catch (e) { return; }
  if (!videos.length) return;

  const $ = (sel) => root.querySelector(sel);
  const nowLink = $('[data-casetv-now]');
  const srcEl = $('[data-casetv-src]');
  const loading = $('[data-casetv-loading]');
  const soundBtn = $('[data-casetv-sound]');
  const nextBtn = $('[data-casetv-next]');
  const picks = Array.from(root.querySelectorAll('[data-casetv-pick]'));
  const ids = videos.map((v) => v.id);
  let player = null;
  let muted = true;

  function show(i) {
    const v = videos[i] || videos[0];
    nowLink.textContent = v.title;
    nowLink.href = 'https://www.youtube.com/watch?v=' + encodeURIComponent(v.id);
    srcEl.textContent = '· ' + v.channel;
    picks.forEach((b, j) => b.setAttribute('aria-current', j === i ? 'true' : 'false'));
  }

  function build() {
    player = new window.YT.Player('casetv-player', {
      host: 'https://www.youtube-nocookie.com',
      width: '100%',
      height: '100%',
      videoId: ids[0],
      playerVars: { autoplay: 1, mute: 1, playsinline: 1, rel: 0, modestbranding: 1, loop: 1, playlist: ids.join(',') },
      events: {
        onReady: (e) => { e.target.mute(); e.target.playVideo(); },
        onStateChange: (e) => {
          if (e.data === 1) {
            loading.hidden = true;
            show(player.getPlaylistIndex());
            if (muted) player.mute(); else player.unMute();
          }
        },
        onError: () => { try { player.nextVideo(); } catch (err) { /* nothing else to try */ } },
      },
    });
  }

  function loadApi() {
    if (window.YT && window.YT.Player) { build(); return; }
    const prev = window.onYouTubeIframeAPIReady;
    window.onYouTubeIframeAPIReady = function () { if (typeof prev === 'function') prev(); build(); };
    const s = document.createElement('script');
    s.src = 'https://www.youtube.com/iframe_api';
    s.async = true;
    document.head.appendChild(s);
  }

  soundBtn.addEventListener('click', () => {
    if (!player) return;
    muted = !muted;
    if (muted) { player.mute(); } else { player.unMute(); player.setVolume(70); player.playVideo(); }
    soundBtn.setAttribute('aria-pressed', muted ? 'false' : 'true');
    soundBtn.textContent = muted ? '🔊 Sound on' : '🔇 Sound off';
  });
  nextBtn.addEventListener('click', () => { if (player) { loading.hidden = false; player.nextVideo(); } });
  picks.forEach((b, i) => b.addEventListener('click', () => { if (player) { loading.hidden = false; player.playVideoAt(i); show(i); } }));

  if ('IntersectionObserver' in window) {
    const io = new IntersectionObserver((entries) => {
      if (entries.some((en) => en.isIntersecting)) { io.disconnect(); loadApi(); }
    }, { rootMargin: '300px' });
    io.observe(root);
  } else {
    loadApi();
  }
})();
