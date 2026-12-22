// Boston Daily weather page: interactive radar map (Leaflet, public/vendor/leaflet).
// Past and present: National Weather Service radar mosaic (public, no key): https://opengeo.ncep.noaa.gov/
// Forecast: NOAA's HRRR computer model, drawn by Iowa State University (free, commercial use allowed): https://mesonet.agron.iastate.edu/GIS/model.phtml
// If the map cannot start, the NWS radar loop picture is shown instead.
(() => {
  const root = document.getElementById('wx-radar');
  if (!root) return;
  const $ = (s) => root.querySelector(s);
  const fail = () => { root.classList.add('is-fallback'); const i = $('.wx-radar-fallback img'); if (i && i.dataset.src) i.src = i.dataset.src; };
  if (!window.L) { fail(); return; }

  const tz = root.dataset.tz || 'America/New_York';
  const BOSTON = [42.3601, -71.0589];
  const WMS = 'https://opengeo.ncep.noaa.gov/geoserver/conus/conus_bref_qcd/ows';
  const IEM = 'https://mesonet.agron.iastate.edu';
  const MIN = 60000, HOUR = 60 * MIN;
  const fmt = (opts) => new Intl.DateTimeFormat('en-US', { timeZone: tz, ...opts });
  const dayTime = fmt({ weekday: 'short', hour: 'numeric', minute: '2-digit' });
  const clock = fmt({ hour: 'numeric', minute: '2-digit' });

  const map = L.map($('.wx-map'), {
    center: [42.2, -71.6], zoom: 7, minZoom: 5, maxZoom: 9, zoomSnap: 1, fadeAnimation: false,
    maxBounds: [[33, -90], [51, -56]], maxBoundsViscosity: 0.8,
    scrollWheelZoom: false, dragging: !L.Browser.mobile, // one finger keeps scrolling the page; two fingers move the map
  });
  map.attributionControl.setPrefix(false);
  map.attributionControl.addAttribution('Radar: <a href="https://radar.weather.gov/" target="_blank" rel="noopener">NWS</a> · Forecast: NOAA HRRR via <a href="https://mesonet.agron.iastate.edu/GIS/model.phtml" target="_blank" rel="noopener">Iowa State</a>');
  L.control.scale({ metric: false }).addTo(map);
  [['land', 150], ['radar', 250], ['lines', 350], ['places', 450]].forEach(([n, z]) => {
    const p = map.createPane(n); p.style.zIndex = z; p.style.pointerEvents = 'none';
  });

  fetch('/data/northeast-map.json').then((r) => r.json()).then((g) => {
    const draw = (data, pane, style) => L.geoJSON(data, { pane, interactive: false, renderer: L.canvas({ pane, padding: 0.5 }), style }).addTo(map);
    draw(g.canada, 'land', { stroke: false, fillColor: '#eceae4', fillOpacity: 1 });
    draw(g.states, 'land', { color: '#8b97a3', weight: 0.8, fillColor: '#f8f7f3', fillOpacity: 1 });
    draw(g.countyLines, 'lines', { color: '#9aa5b0', weight: 0.6, opacity: 0.8 });
    draw(g.stateLines, 'lines', { color: '#4a5663', weight: 1.2, opacity: 0.85 });
  }).catch(() => { /* the radar still works without outlines */ });

  // [name, lat, lon, first zoom level shown]
  const PLACES = [['Boston', 42.3601, -71.0589, 5], ['Worcester', 42.2626, -71.8023, 7], ['Springfield', 42.1015, -72.5898, 7], ['Pittsfield', 42.4501, -73.2454, 7],
    ['Providence', 41.824, -71.4128, 7], ['Hartford', 41.7658, -72.6734, 6], ['New York', 40.7128, -74.006, 5], ['Albany', 42.6526, -73.7562, 5], ['Concord', 43.2081, -71.5376, 7],
    ['Portland', 43.6591, -70.2568, 5], ['Burlington', 44.4759, -73.2121, 5], ['Hyannis', 41.6525, -70.2881, 7], ['Nantucket', 41.2835, -70.0995, 7], ['Philadelphia', 39.9526, -75.1652, 5],
    ['Buffalo', 42.8864, -78.8784, 5], ['Bangor', 44.8016, -68.7712, 5], ['Hopkinton', 42.2287, -71.5226, 9], ['Holliston', 42.2001, -71.4245, 9], ['Millis', 42.1676, -71.3578, 9],
    ['Sherborn', 42.239, -71.3698, 9], ['Lowell', 42.6334, -71.3162, 8], ['Gloucester', 42.6159, -70.662, 8], ['Plymouth', 41.9584, -70.6673, 8], ['New Bedford', 41.6362, -70.9342, 8], ['Fitchburg', 42.5834, -71.8023, 8]];
  const labels = PLACES.map(([name, lat, lon, z]) => ({ z, m: L.marker([lat, lon], {
    pane: 'places', interactive: false, keyboard: false,
    icon: L.divIcon({ className: `wx-place${name === 'Boston' ? ' wx-place-boston' : ''}`, html: `<i></i><span>${name}</span>`, iconSize: [0, 0] }),
  }) }));
  const drawLabels = () => labels.forEach(({ z, m }) => (map.getZoom() >= z ? m.addTo(map) : m.remove()));
  map.on('zoomend', drawLabels); drawLabels();

  const ui = { play: $('.wx-play'), now: $('.wx-now-btn'), range: $('.wx-range'), time: $('.wx-time'), mode: $('.wx-mode'), status: $('.wx-radar-status') };
  let frames = [], nowIndex = 0, index = 0, playing = false, token = 0, timer = null;

  const json = (url) => fetch(url, { signal: AbortSignal.timeout(12000) }).then((r) => { if (!r.ok) throw new Error(r.status); return r.json(); });
  async function radarTimes() {
    const res = await fetch(`${WMS}?service=wms&version=1.3.0&request=GetCapabilities`, { signal: AbortSignal.timeout(12000) });
    const xml = await res.text();
    const m = xml.match(/<Dimension[^>]*name="time"[^>]*>([^<]+)</);
    const times = m ? m[1].split(',').map((t) => Date.parse(t.trim())).filter(Boolean).sort((a, b) => a - b) : [];
    if (!times.length) throw new Error('no radar times');
    return times;
  }
  /** Newest scan, plus one about every 10 minutes for the two hours before it. */
  function pastFrames(times) {
    const last = times[times.length - 1];
    const picked = new Set([last]);
    for (let t = last - 10 * MIN; t >= times[0]; t -= 10 * MIN) picked.add(times.reduce((a, b) => (Math.abs(b - t) < Math.abs(a - t) ? b : a)));
    return [...picked].sort((a, b) => a - b).map((at) => ({ at, kind: 'past' }));
  }
  const parseRun = (j) => { const s = String(j.model_init_utc); return Date.parse(/Z$/.test(s) ? s : `${s}Z`); };
  const stamp = (ms) => new Date(ms).toISOString().replace(/\D/g, '').slice(0, 12);
  /** Hourly for 12 hours, then every 2 hours to the end of the longest model run (up to 48 hours). */
  async function forecastFrames(from) {
    const [short, long] = (await Promise.allSettled([json(`${IEM}/data/gis/images/4326/hrrr/refp_1080.json`), json(`${IEM}/data/gis/images/4326/hrrr/refp_2880.json`)]))
      .map((r) => (r.status === 'fulfilled' ? parseRun(r.value) : 0));
    const out = [];
    const start = Math.floor(from / HOUR) * HOUR + HOUR;
    for (let h = 0; h < 48; h += h < 12 ? 1 : 2) {
      const at = start + h * HOUR;
      const run = short && at - short <= 18 * HOUR ? short : long && at - long <= 48 * HOUR ? long : 0;
      if (run) out.push({ at, kind: 'forecast', run, minute: String((at - run) / MIN).padStart(4, '0') });
    }
    // Always finish on the model's last hour, so readers see as far ahead as it goes.
    const end = long + 48 * HOUR;
    if (long && end > start && out.length && out[out.length - 1].at < end) out.push({ at: end, kind: 'forecast', run: long, minute: '2880' });
    return out;
  }

  function layerFor(f) {
    if (f.layer) return f.layer;
    f.layer = f.kind === 'past'
      ? L.tileLayer.wms(WMS, { layers: 'conus_bref_qcd', format: 'image/png', transparent: true, version: '1.1.1', time: new Date(f.at).toISOString(), tileSize: 512, pane: 'radar', opacity: 0 })
      : L.tileLayer(`${IEM}/cache/tile.py/1.0.0/hrrr::REFP-F${f.minute}-${stamp(f.run)}/{z}/{x}/{y}.png`, { maxNativeZoom: 6, pane: 'radar', opacity: 0 });
    f.good = 0; f.bad = 0;
    f.layer.on('loading', () => { f.good = 0; f.bad = 0; });
    f.layer.on('tileload', () => { f.good += 1; });
    f.layer.on('tileerror', () => { f.bad += 1; });
    return f.layer;
  }
  /** Resolves when the frame's pictures are in (or after 8 seconds). */
  const loadFrame = (f) => new Promise((resolve) => {
    const layer = layerFor(f);
    if (map.hasLayer(layer) && !layer.isLoading()) { resolve(); return; }
    const t = setTimeout(done, 8000);
    function done() { clearTimeout(t); layer.off('load', done); resolve(); }
    layer.on('load', done);
    if (!map.hasLayer(layer)) layer.addTo(map);
  });

  const describe = (f) => {
    if (f.kind === 'forecast') return `${dayTime.format(f.at)} ET`;
    const ago = Math.round((frames[nowIndex].at - f.at) / MIN);
    return `${clock.format(f.at)} ET${f === frames[nowIndex] ? ' (latest)' : ` (${ago} min earlier)`}`;
  };
  async function show(i) {
    const mine = ++token;
    index = i;
    const f = frames[i];
    ui.range.value = i;
    ui.range.setAttribute('aria-valuetext', `${f.kind === 'forecast' ? 'Forecast' : 'Radar'}, ${describe(f)}`);
    root.classList.add('is-loading');
    await loadFrame(f);
    if (mine !== token) return false;
    root.classList.remove('is-loading');
    frames.forEach((x) => { if (x.layer) x.layer.setOpacity(x === f ? 0.78 : 0); });
    root.dataset.mode = f.kind;
    ui.mode.textContent = f.kind === 'forecast' ? 'Forecast' : f === frames[nowIndex] ? 'Live' : 'Radar';
    ui.time.textContent = describe(f) + (f.bad && !f.good ? ' – picture not available' : '');
    // Keep only nearby frames on the map so moving or zooming doesn't reload all of them.
    if (!playing) frames.forEach((x, n) => { if (x.layer && Math.abs(n - i) > 1) { map.removeLayer(x.layer); x.layer = null; } });
    return true;
  }
  function stop() {
    playing = false; clearTimeout(timer);
    ui.play.textContent = 'Play'; ui.play.setAttribute('aria-label', 'Play the radar');
  }
  async function step() {
    if (!playing) return;
    const next = (index + 1) % frames.length;
    if (!(await show(next)) || !playing) return;
    loadFrame(frames[(next + 1) % frames.length]);
    timer = setTimeout(step, next === frames.length - 1 ? 1800 : next === nowIndex ? 1100 : 450);
  }
  ui.play.addEventListener('click', () => {
    if (playing) { stop(); return; }
    playing = true; ui.play.textContent = 'Pause'; ui.play.setAttribute('aria-label', 'Pause the radar');
    if (index === nowIndex) index = -1; // from the live picture, start two hours back
    step();
  });
  ui.now.addEventListener('click', () => { stop(); show(nowIndex); });
  ui.range.addEventListener('input', () => { stop(); show(Number(ui.range.value)); });
  map.on('movestart', () => { if (playing) stop(); });

  /** Reads the newest radar picture within about 25 miles of Boston and says in words what it shows. */
  async function describeNow(at) {
    const [x, y] = [L.CRS.EPSG3857.project(L.latLng(BOSTON)).x, L.CRS.EPSG3857.project(L.latLng(BOSTON)).y];
    const r = 40000 / Math.cos(BOSTON[0] * Math.PI / 180);
    const img = new Image(); img.crossOrigin = 'anonymous';
    img.src = `${WMS}?service=WMS&version=1.1.1&request=GetMap&layers=conus_bref_qcd&styles=&srs=EPSG:3857&format=image/png&transparent=true&width=80&height=80&bbox=${[x - r, y - r, x + r, y + r].join(',')}&time=${new Date(at).toISOString()}`;
    await img.decode();
    const c = document.createElement('canvas'); c.width = 80; c.height = 80;
    const g = c.getContext('2d'); g.drawImage(img, 0, 0);
    const d = g.getImageData(0, 0, 80, 80).data;
    let any = 0, steady = 0;
    for (let k = 0; k < d.length; k += 4) {
      if (d[k + 3] < 40) continue;
      any += 1;
      if (d[k + 1] > d[k + 2] || d[k] > d[k + 2]) steady += 1; // green, yellow, red: steadier rain or snow; gray-blue: very weak
    }
    const n = 6400;
    const text = steady > n * 0.01 ? 'Rain or snow is showing within about 25 miles of Boston.'
      : any > n * 0.01 ? 'Only very light echoes are showing near Boston; little may be reaching the ground.'
      : 'No rain or snow is showing within about 25 miles of Boston. A blank map means it is dry.';
    ui.status.innerHTML = `<strong>Radar at ${clock.format(at)} ET:</strong> ${text}`;
  }

  async function build() {
    const times = await radarTimes();
    const past = pastFrames(times);
    const latest = past[past.length - 1].at;
    const future = await forecastFrames(Math.max(latest, Date.now())).catch(() => []);
    frames.forEach((f) => { if (f.layer) map.removeLayer(f.layer); });
    frames = [...past, ...future];
    nowIndex = past.length - 1;
    ui.range.max = frames.length - 1;
    ui.range.disabled = false; ui.play.disabled = false; ui.now.disabled = false;
    root.style.setProperty('--now', `${(nowIndex / (frames.length - 1)) * 100}%`);
    root.classList.toggle('no-forecast', !future.length);
    const end = $('.wx-range-end');
    if (end) end.textContent = future.length ? dayTime.format(future[future.length - 1].at) : 'Now';
    describeNow(latest).catch(() => { ui.status.textContent = ''; });
    if (Date.now() - latest > 30 * MIN) ui.status.textContent = 'The newest radar picture is more than 30 minutes old.';
    await show(nowIndex);
  }
  build().catch((err) => { console.error('radar', err); fail(); });
  // New scan every five minutes, unless the reader is playing the loop or looking at another time.
  setInterval(() => { if (!document.hidden && !playing && index === nowIndex && frames.length) build().catch(() => {}); }, 5 * MIN);
})();
