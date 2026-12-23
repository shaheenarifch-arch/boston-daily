// Free AI-visibility scan box on /advertise. Posts to /api/scan (src/atlas-scan.js).
(() => {
  const form = document.getElementById('atlas-scan');
  if (!form) return;
  const input = form.querySelector('input');
  const button = form.querySelector('button');
  const out = form.querySelector('.scan-result');
  form.hidden = false;

  form.addEventListener('submit', async (e) => {
    e.preventDefault();
    if (button.disabled) return;
    const site = input.value.trim();
    if (!site) { out.textContent = 'Enter a website first.'; input.focus(); return; }
    button.disabled = true;
    button.textContent = 'Scanning…';
    out.textContent = `Scanning ${site}. This usually takes a few seconds.`;
    const slow = setTimeout(() => { out.textContent = `Still scanning ${site}. Slower websites can take up to 40 seconds.`; }, 8000);
    const stop = new AbortController();
    const limit = setTimeout(() => stop.abort(), 45000);
    try {
      const res = await fetch('/api/scan', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ url: site }), signal: stop.signal });
      const data = await res.json();
      if (!res.ok || !data.ok) throw Object.assign(new Error(data.error || ''), { shown: true });
      const score = document.createElement('strong');
      score.textContent = `Score ${data.score}/100`;
      const link = document.createElement('a');
      link.href = `https://app.getservices.ai/?url=${encodeURIComponent(data.domain)}`;
      link.target = '_blank';
      link.rel = 'noopener';
      link.textContent = 'Full report →';
      out.replaceChildren(score, ` for ${data.domain}. `, link);
    } catch (err) {
      out.textContent = (err.shown && err.message) || 'The scan did not finish. Please try again.';
    } finally {
      clearTimeout(slow);
      clearTimeout(limit);
      button.disabled = false;
      button.textContent = 'Scan';
    }
  });
})();
