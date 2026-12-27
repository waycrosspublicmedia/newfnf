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
 api.url = id => encodeURI(id).replace(/#/g,'%23').replace(/\?/g,'%3F') + (build ? '?v=' + build : '');

 // Files over 15 MB are stored in parts ([size, width, height, parts] in files.json).
 const split = {};
 const download = async url => {
  const list = split[url] ? Array.from({length:split[url]}, (_, i) => url.replace(/(\?|$)/, '.part' + i + '$1')) : [url];
  const blobs = await Promise.all(list.map(async u => { const r = await fetch(u); if (!r.ok) throw Error(r.status + ' ' + u); return r.blob(); }));
  return blobs.length > 1 ? new Blob(blobs, {type:'image/png'}) : blobs[0];
 };
 // The largest sheets take over 100 MB of graphics memory each. Phones get those at half size (the game keeps using
 // the full size, so nothing moves), and so does any graphics card that can't hold the picture at all.
 let maxSide = 0;
 const limit = () => {
  if (!maxSide) { const gl = document.createElement('canvas').getContext('webgl'); maxSide = gl ? gl.getParameter(gl.MAX_TEXTURE_SIZE) : 4096; gl?.getExtension('WEBGL_lose_context')?.loseContext(); }
  return maxSide;
 };
 const smaller = async blob => {
  const v = new DataView(await blob.slice(0, 24).arrayBuffer());
  if (v.byteLength < 24 || v.getUint32(0) !== 0x89504e47) return null;
  const w = v.getUint32(16), h = v.getUint32(20); let k = 1;
  while (Math.max(w, h) / k > limit() || api.mobile && w * h / k / k > 17e6) k *= 2;
  if (api.potato && w * h > 40000) k *= 2;
  return k > 1 ? {resizeWidth:Math.ceil(w / k), resizeHeight:Math.ceil(h / k), resizeQuality:'high'} : null;
 };
 // Pictures are decoded off the main thread, ready for the graphics card.
 api.picture = async url => {
  const blob = await download(url), base = {premultiplyAlpha:'premultiply'};
  if (window.createImageBitmap) {
   const size = await smaller(blob);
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
 api.loading = (done, total, bytes = 0, all = 0) => {
  const box = $('loading');
  if (done < 0) { box.hidden = true; $('progress').style.transform = 'scaleX(0)'; return; }
  box.hidden = false;
  const p = all ? bytes / all : total ? done / total : 0;
  $('progress').style.transform = 'scaleX(' + p + ')';
  $('load-text').textContent = Math.floor(p * 100) + '%' + (all ? '   |   ' + mb(bytes) + ' / ' + mb(all) + ' MB' : '');
 };
 // A tap nudges the picture, like in the other ports.
 $('loading').addEventListener('pointerdown', () => { const b = $('loading'); b.classList.remove('bump'); void b.offsetWidth; b.classList.add('bump'); });
 api.fail = e => { const p = $('error'); $('loading').hidden = true; p.textContent = e?.stack || String(e); p.hidden = false; console.error(e); };

 const get = async name => { const r = await fetch(name + '?v=' + build); if (!r.ok) throw Error(r.status + ' ' + name); return r.json(); };
 async function init() {
  const index = await get('files.json');
  api.files = index.files; for (const [id, f] of Object.entries(api.files)) if (f[3]) split[api.url(id)] = f[3];
  api.save = index.name || ''; api.fonts = index.fonts || {};
  const mobile = api.mobile = new URLSearchParams(location.search).has('mobile') || $('touch-option').checked;
  let done = 0; const total = index.packs.length + 1;
  const fonts = Object.entries(api.fonts).map(([file, name]) => {
   const face = new FontFace(name[0], `url("${new URL(api.url(file), document.baseURI)}")`);
   document.fonts.add(face);
   return face.load().catch(e => console.warn('Font not loaded: ' + file, e));
  });
  await Promise.all([...index.packs.map(async p => { Object.assign(api.texts, await get(p)); api.boot(++done / total); }), Promise.all(fonts).then(() => api.boot(++done / total))]);
 }
 api.boot = p => { const b = $('play'); if (p < 1) b.textContent = 'Loading ' + Math.floor(p * 100) + '%'; };
 const script = src => new Promise((ok, no) => { const s = document.createElement('script'); s.src = src + '?v=' + build; s.onload = ok; s.onerror = () => no(Error('Could not load ' + src)); document.head.append(s); });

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
   window.addEventListener('error', e => { if (e.error) api.fail(e.error); });
   lime.embed('Funkin', 'openfl-content', 0, 0, {allowHighDPI:true, parameters:{}});
  } catch (e) { api.fail(e); }
 };
 addEventListener('keydown', e => { if (e.key === 'Enter' && !e.repeat && !$('start').hidden) $('play').click(); });
 addEventListener('touchmove', e => { if (e.cancelable && !e.target.closest?.('#start')) e.preventDefault(); }, {passive:false});
})();
