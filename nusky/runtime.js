// Web port: the page side of the V-Slice port. Loads files.json and the text packs, then starts the desktop or mobile build.
(() => {
 // Mod scripts call Haxe array methods by name; JavaScript arrays need them.
 const compat = {
  remove(v){const i=this.indexOf(v);if(i<0)return false;this.splice(i,1);return true;},
  contains(v){return this.indexOf(v)>=0;},
  insert(p,v){this.splice(p,0,v);},
  copy(){return this.slice();},
  resize(n){this.length=Math.max(0,n|0);},
  iterator(){let i=0;const a=this;return {hasNext:()=>i<a.length,next:()=>a[i++]};}
 };
 for (const [k,f] of Object.entries(compat)) if (!Array.prototype[k])
  Object.defineProperty(Array.prototype,k,{value:f,writable:true,configurable:true,enumerable:false});
 if (!Math.isNaN) Math.isNaN = v => Number.isNaN(+v);
 if (!Math.isFinite) Math.isFinite = v => Number.isFinite(+v);

 const $ = id => document.getElementById(id);
 const build = document.querySelector('meta[name="game-build"]')?.content || '';
 const api = window.VSWeb = {files:{}, texts:{}, fonts:{}};
 api.url = id => encodeURI(api.alias?.[id] || id).replace(/#/g,'%23').replace(/\?/g,'%3F') + (build ? '?v=' + build : '');

 // Files over 15 MB are stored in parts ([size, width, height, parts] in files.json).
 const split = {};
 // jsDelivr has several servers with the same files: when one is slow or refuses a file, the next one gets it.
 const HOSTS = ['cdn.jsdelivr.net', 'testingcf.jsdelivr.net', 'fastly.jsdelivr.net', 'gcore.jsdelivr.net'];
 const pause = ms => new Promise(r => setTimeout(r, ms));
 const once = async (u, wait) => {
  const stop = new AbortController(); let timer = setTimeout(() => stop.abort(), wait);
  try {
   const r = await fetch(u, {signal:stop.signal}); if (!r.ok) throw Error(r.status + ' ' + u);
   clearTimeout(timer); timer = setTimeout(() => stop.abort(), wait * 4);
   return await r.blob();
  } finally { clearTimeout(timer); }
 };
 const sturdy = async u => {
  const full = new URL(u, document.baseURI), at = HOSTS.indexOf(full.host);
  for (let i = 0; ; i++) {
   if (at >= 0) full.host = HOSTS[(at + i) % HOSTS.length];
   try { return await once(full.href, 12000); } catch (e) { if (i >= 5) throw e; await pause(300 * (i + 1)); }
  }
 };
 api.sturdy = sturdy;
 const fetchAll = async url => {
  const list = split[url] ? Array.from({length:split[url]}, (_, i) => url.replace(/(\?|$)/, '.part' + i + '$1')) : [url];
  const blobs = await Promise.all(list.map(sturdy));
  return blobs.length > 1 ? new Blob(blobs, {type:'image/png'}) : blobs[0];
 };
 // Every menu picture is downloaded once, while the start page shows, and stays here: no menu has to download again.
 const kept = new Map();
 const download = url => {
  const have = kept.get(url); if (!have) return fetchAll(url);
  if (!have.job) have.job = fetchAll(url).catch(e => { have.job = null; throw e; });
  return have.job;
 };
 const MENU = /^assets\/(?:shared\/)?images\/(?:[^/]+\.png$|(?:fonts|ui|cursor|mainmenu|menu[^/]*|freeplay|storymenu|transitionSwag|icons|charSelect|resultScreen)\/[^]*\.png$)/i;
 api.isMenu = id => MENU.test(id) && !/mainmenu\/upgrade/.test(id);
 const keepMenus = () => {
  const list = Object.keys(api.files).filter(api.isMenu).sort((a, b) => /resultScreen|charSelect/.test(a) - /resultScreen|charSelect/.test(b));
  for (const id of list) kept.set(api.url(id), {job:null});
  return () => { let next = 0;
  const worker = async () => { while (next < list.length) { const u = api.url(list[next++]); try { await download(u); } catch (e) {} } };
  for (let i = 0; i < 12; i++) worker(); };
 };
 // The largest sheets take over 100 MB of graphics memory each. Phones get those at half size (the game keeps using
 // the full size, so nothing moves), and so does any graphics card that can't hold the picture at all.
 let maxSide = 0;
 const limit = () => {
  if (!maxSide) { const gl = document.createElement('canvas').getContext('webgl'); maxSide = gl ? gl.getParameter(gl.MAX_TEXTURE_SIZE) : 4096; gl?.getExtension('WEBGL_lose_context')?.loseContext(); }
  return maxSide;
 };
 const smaller = async (blob, menu) => {
  const v = new DataView(await blob.slice(0, 24).arrayBuffer());
  if (v.byteLength < 24 || v.getUint32(0) !== 0x89504e47) return null;
  const w = v.getUint32(16), h = v.getUint32(20); let k = 1;
  while (Math.max(w, h) / k > limit() || api.mobile && w * h / k / k > (menu ? 6e6 : 17e6)) k *= 2;
  if (api.potato && w * h > 40000) k *= 2;
  return k > 1 ? {resizeWidth:Math.ceil(w / k), resizeHeight:Math.ceil(h / k), resizeQuality:'high'} : null;
 };
 // Pictures are decoded off the main thread, ready for the graphics card.
 api.picture = async url => {
  const blob = await download(url), base = {premultiplyAlpha:'premultiply'};
  if (window.createImageBitmap) {
   const size = await smaller(blob, kept.has(url));
   if (size) try { return await createImageBitmap(blob, {...base, ...size}); } catch (e) {}
   try { return await createImageBitmap(blob, base); } catch (e) {}
  }
  const img = new Image();
  img.src = URL.createObjectURL(blob);
  await img.decode();
  return img;
 };
 // Only for the rare file something needs this very moment.
 api.bytes = url => {
  if (split[url]) {
   const parts = Array.from({length:split[url]}, (_, i) => api.bytes(url.replace(/(\?|$)/, '.part' + i + '$1')));
   if (parts.includes(null)) return null;
   const all = new Uint8Array(parts.reduce((n, p) => n + p.length, 0)); let at = 0;
   for (const p of parts) { all.set(p, at); at += p.length; }
   return all;
  }
  const x = new XMLHttpRequest();
  x.open('GET', url, false); x.overrideMimeType('text/plain; charset=x-user-defined');
  try { x.send(); } catch (e) { return null; }
  if (x.status >= 300) return null;
  const s = x.responseText, out = new Uint8Array(s.length);
  for (let i = 0; i < s.length; i++) out[i] = s.charCodeAt(i);
  return out;
 };

 api.stamp = document.querySelector('meta[name="game-stamp"]')?.content || '';
 const mb = v => (Math.round(v / 104857.6) / 10).toFixed(1);
 api.loading = (done, total, bytes = 0, all = 0, message = '') => {
  const box = $('loading');
  if (done < 0) { box.hidden = true; $('progress').style.transform = 'scaleX(0)'; return; }
  box.hidden = false;
  const p = all ? bytes / all : message === 'Loading menus' || !total ? 0 : done / total;
  $('progress').style.transform = 'scaleX(' + p + ')';
  $('status').textContent = message;
  $('load-percent').textContent = Math.floor(p * 100) + '%';
  $('load-bytes').textContent = all ? mb(bytes) + ' / ' + mb(all) + ' MB' : '';
 };
 // A tap nudges the picture, like in the other ports.
 $('loading').addEventListener('pointerdown', () => { const b = $('loading'); b.classList.remove('bump'); void b.offsetWidth; b.classList.add('bump'); });
 api.fail = e => { const p = $('error'); $('loading').hidden = true; p.textContent = e?.stack || String(e); p.hidden = false; console.error(e); };

 const get = async name => { return JSON.parse(await (await sturdy(name + '?v=' + build)).text()); };
 async function init() {
  const index = await get('files.json');
  api.files = index.files; api.alias = index.alias; for (const [id, f] of Object.entries(api.files)) if (f[3]) split[api.url(id)] = f[3];
  const startMenus = keepMenus();
  api.save = index.name || ''; api.fonts = index.fonts || {};
  const mobile = api.mobile = new URLSearchParams(location.search).has('mobile') || $('touch-option').checked;
  let done = 0; const total = index.packs.length + 1;
  const fonts = Object.entries(api.fonts).map(async ([file, name]) => {
   try { const face = new FontFace(name[0], await (await sturdy(api.url(file))).arrayBuffer()); document.fonts.add(face); await face.load(); }
   catch (e) { console.warn('Font not loaded: ' + file, e); }
  });
  await Promise.all([...index.packs.map(async p => { Object.assign(api.texts, await get(p)); api.boot(++done / total); }), Promise.all(fonts).then(() => api.boot(++done / total))]);
  startMenus();
 }
 api.boot = p => { const b = $('play'); if (p < 1) b.textContent = 'Loading ' + Math.floor(p * 100) + '%'; };
 const script = async src => { for (let i = 0; ; i++) try { return await addScript(src, i); } catch (e) { if (i >= 4) throw e; await pause(500 * (i + 1)); } };
 const addScript = (src, i) => new Promise((ok, no) => { const s = document.createElement('script'); const u = new URL(src + '?v=' + build, document.baseURI), at = HOSTS.indexOf(u.host); if (at >= 0) u.host = HOSTS[(at + i) % HOSTS.length]; s.src = u.href; s.onload = ok; s.onerror = () => no(Error('Could not load ' + src)); document.head.append(s); });

 // How sharp the picture is: at least 720 lines like the other ports, up to 1080 on computers. Touch screens are small: 720 there.
 // The engine reads devicePixelRatio once, when it starts. A device that is too slow for it gets fewer lines next time.
 const STEPS = [1080, 900, 720], LINES = 'vslice-lines';
 let lines = 1080;
 const sharpen = () => {
  const real = window.devicePixelRatio || 1, side = Math.min(innerWidth, innerHeight) || 720;
  lines = Math.min(api.mobile ? 720 : 1080, Math.max(720, +localStorage.getItem(LINES) || 1080));
  const ratio = Math.max(720 / side, Math.min(real, lines / side), Math.min(1, real));
  Object.defineProperty(window, 'devicePixelRatio', {configurable:true, get:() => ratio});
 };
 const watchSpeed = () => {
  let frames = 0, from = 0, slow = 0, seconds = 0;
  const frame = now => {
   requestAnimationFrame(frame);
   if (document.hidden || !/PlayState$/.test(api.state?.() || '')) { from = 0; return; }
   if (!from) { from = now; frames = 0; return; }
   frames++;
   if (now - from < 1000) return;
   if (now - from < 1500) { seconds++; if (frames * 1000 / (now - from) < 45) slow++; }
   from = now; frames = 0;
   if (seconds < 25) return;
   if (slow > 15) { const less = STEPS.find(x => x < lines); if (less) localStorage.setItem(LINES, less); }
   seconds = slow = 0;
  };
  requestAnimationFrame(frame);
 };

 // A phone short of memory can take the game's graphics away for good; then only a fresh start helps.
 const watchGraphics = () => {
  const canvas = document.querySelector('#openfl-content canvas'); if (!canvas) return setTimeout(watchGraphics, 500);
  canvas.addEventListener('webglcontextlost', () => { $('lost').hidden = false; });
 };
 $('lost-reload').onclick = () => location.reload();

 const coarse = matchMedia('(pointer:coarse)').matches;
 const saved = localStorage.getItem('vslice-touch');
 for (const [id, key] of [['potato-option', 'vslice-potato'], ['shaders-option', 'vslice-no-shaders']]) $(id).checked = localStorage.getItem(key) === 'true';
 $('touch-option').checked = saved == null ? coarse : saved === 'true';
 // The engine downloads while the title page shows; the right build for this device first.
 const wanted = () => $('touch-option').checked || new URLSearchParams(location.search).has('mobile') ? 'FunkinMobile.js' : 'Funkin.js';
 const preload = document.createElement('link'); preload.rel = 'preload'; preload.as = 'script'; preload.href = wanted() + '?v=' + build; document.head.append(preload);

 const ready = init();
 ready.then(() => { const b = $('play'); b.disabled = false; b.textContent = 'Play'; }).catch(api.fail);
 $('play').onclick = async () => {
  const b = $('play'); if (b.disabled) return; b.disabled = true; b.textContent = 'Starting';
  localStorage.setItem('vslice-touch', String($('touch-option').checked));
  localStorage.setItem('vslice-potato', String(api.potato = $('potato-option').checked));
  localStorage.setItem('vslice-no-shaders', String(api.disableShaders = $('shaders-option').checked));
  api.mobile = wanted() === 'FunkinMobile.js';
  sharpen();
  try {
   await script(wanted());
   $('start').hidden = true;
   watchSpeed();
   watchGraphics();
   window.addEventListener('error', e => { if (e.error) api.fail(e.error); });
   lime.embed('Funkin', 'openfl-content', 0, 0, {allowHighDPI:true, parameters:{}});
  } catch (e) { api.fail(e); }
 };
 addEventListener('keydown', e => { if (e.key === 'Enter' && !e.repeat && !$('start').hidden) $('play').click(); });
 addEventListener('touchmove', e => { if (e.cancelable && !e.target.closest?.('#start')) e.preventDefault(); }, {passive:false});
})();
