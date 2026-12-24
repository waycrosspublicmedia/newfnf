// WEB PORT runtime for Friday Night Fever. Loaded after lua-runtime.js (fengari + the BFDIWeb Lua helpers shared
// with the Psych web ports) and before FridayNightFever.js. The Haxe side talks to it through the FeverWeb global
// (web.FileSystem, web.WebAssets, llua.*, VideoHandler).
(function () {
  'use strict';
  const B = window.BFDIWeb;
  const lua = B.lua;
  const SETTINGS_KEY = 'feverweb-settings';

  // ---- virtual file system: files.json (sizes + inlined text files). BFDIWeb.fs is reused so Lua's dofile and
  //      require read the same index. ----
  const fs = B.fs;
  fs.loadIndex = async function (url) {
    const res = await fetch(url);
    if (!res.ok) throw new Error('files.json: HTTP ' + res.status);
    const data = await res.json();
    this.files = data.files; this.texts = data.texts;
    for (const file of Object.keys(this.files)) {
      const parts = file.split('/'); parts.pop();
      while (parts.length) { this.directories.add(parts.join('/')); parts.pop(); }
    }
    const lowerMap = new Map([...Object.keys(this.files), ...this.directories].map(k => [k.toLowerCase(), k]));
    this.canonical = p => {
      const key = String(p == null ? '' : p).replace(/\\/g, '/').replace(/\/+/g, '/').replace(/^\.\//, '').replace(/\/+$/, '');
      return lowerMap.get(key.toLowerCase()) || key;
    };
  };
  const plainExists = fs.exists.bind(fs);
  fs.exists = p => plainExists(fs.canonical(p));
  const plainIsDir = fs.isDirectory.bind(fs);
  fs.isDirectory = p => plainIsDir(fs.canonical(p));
  const plainReadDir = fs.readDirectory.bind(fs);
  fs.readDirectory = p => { try { return plainReadDir(fs.canonical(p)); } catch (e) { return []; } };
  const plainRead = fs.read.bind(fs);
  fs.read = p => plainRead(fs.canonical(p));

  const FeverWeb = window.FeverWeb = { fs, plan: null, misses: [], settings: {} };
  try { FeverWeb.settings = JSON.parse(localStorage.getItem(SETTINGS_KEY) || '{}'); } catch (e) {}
  FeverWeb.saveSettings = () => { try { localStorage.setItem(SETTINGS_KEY, JSON.stringify(FeverWeb.settings)); } catch (e) {} };
  FeverWeb.isTouch = matchMedia('(pointer:coarse)').matches || 'ontouchstart' in window;

  FeverWeb.miss = (kind, id) => {
    const key = kind + ':' + id;
    if (FeverWeb.misses.indexOf(key) < 0) { FeverWeb.misses.push(key); console.warn('[FeverWeb] MISS ' + kind + ' ' + id); }
  };

  // ---- themed loading overlay (DOM, over the canvas) ----
  FeverWeb.loading = (text, fraction) => {
    const el = document.getElementById('web-loading'); if (!el) return;
    if (text == null) { el.hidden = true; return; }
    el.hidden = false;
    el.querySelector('.web-loading-text').textContent = text;
    el.querySelector('.web-loading-bar').style.width = (fraction == null ? 0 : Math.max(0, Math.min(1, fraction)) * 100) + '%';
  };

  // ---- Potato sprites: file images are tagged when they load and uploaded at 1/4 resolution ----
  const potatoTextures = new WeakSet();
  FeverWeb.markTexture = (id, buffer) => { if (buffer) potatoTextures.add(buffer); };
  FeverWeb.textureDivisor = image => FeverWeb.settings.potato && image && image.buffer && potatoTextures.has(image.buffer) ? 4 : 1;

  // ---- Lua (Kade Engine modcharts) on fengari ----
  const callbacks = new Map();
  const warned = new Set();
  const inRange = (L, i) => i !== 0 && Math.abs(i) <= lua.lua_gettop(L);
  FeverWeb.luaInit = L => { B.callback = FeverWeb.luaCall; };
  FeverWeb.luaRegister = (L, name, fn, types) => { callbacks.set(name, { fn, types: types || [] }); B.register(L, name); };
  FeverWeb.luaType = (L, i) => inRange(L, i) ? lua.lua_type(L, i) : -1;
  FeverWeb.luaPop = (L, n) => lua.lua_pop(L, Math.min(n, lua.lua_gettop(L)));
  FeverWeb.luaFrom = (L, i) => inRange(L, i) ? B.fromLua(L, i) : null;
  FeverWeb.luaToString = (L, i) => inRange(L, i) ? B.string(L, i) : null;
  FeverWeb.luaClose = L => { try { lua.lua_close(L); } catch (e) { console.warn('[FeverLua] close', e); } };
  FeverWeb.luaPushNumber = (L, v) => {
    if (typeof v === 'boolean') v = v ? 1 : 0; // linc_luajit's pushnumber(Bool) pushes 1/0
    v = Number(v);
    if (Number.isInteger(v) && v >= -2147483648 && v <= 2147483647) lua.lua_pushinteger(L, v); else lua.lua_pushnumber(L, v);
  };
  // A Lua runtime error inside a modchart function: the desktop build drops it silently (Kade's callLua leaves the
  // message on the stack), so it is only reported once as a warning.
  FeverWeb.luaError = (fn, message) => {
    const key = fn + ':' + message;
    if (warned.has(key)) return; warned.add(key);
    console.warn('[FeverLua] ' + fn + ': ' + message + ' (ignored, as on desktop)');
  };
  const isPlain = v => v == null || typeof v !== 'object' || (Array.isArray(v) && v.every(x => x == null || typeof x !== 'object'));
  FeverWeb.luaCall = (L, name) => {
    const cb = callbacks.get(name);
    if (!cb) return 0;
    const n = lua.lua_gettop(L), args = [];
    for (let i = 1; i <= n; i++) args.push(B.fromLua(L, i));
    for (let i = 0; i < args.length; i++) {
      const t = cb.types[i], a = args[i];
      if (a == null) continue;
      if (t === 'integer' || t === 'number') { const v = Number(a); if (Number.isFinite(v)) args[i] = t === 'integer' ? Math.trunc(v) : v; }
      else if (t === 'string') args[i] = String(a);
    }
    let ret;
    try { ret = cb.fn.apply(null, args); }
    catch (e) {
      FeverWeb.luaError(name, (e && (e.message || e.toString())) || String(e));
      return 0;
    }
    if (ret === undefined || ret === null || !isPlain(ret)) return 0;
    B.toLua(L, ret);
    return 1;
  };

  // ---- cutscene videos (stands in for hxCodec) ----
  FeverWeb.playVideo = (path, onEnd, canSkip) => {
    const v = document.createElement('video');
    v.className = 'web-video';
    v.src = fs.canonical(path);
    v.playsInline = true; v.setAttribute('playsinline', ''); v.preload = 'auto';
    const host = document.getElementById('openfl-content') || document.body;
    host.appendChild(v);
    let done = false;
    const end = () => { if (done) return; done = true; cleanup(); onEnd(); };
    const skip = e => { if (canSkip() && (e.type !== 'keydown' || e.code === 'Enter' || e.code === 'Space')) { e.preventDefault(); end(); } };
    const cleanup = () => { window.removeEventListener('keydown', skip, true); v.removeEventListener('pointerdown', skip); };
    v.addEventListener('ended', end);
    v.addEventListener('error', () => { console.warn('[FeverWeb] video failed: ' + path); end(); });
    window.addEventListener('keydown', skip, true);
    v.addEventListener('pointerdown', skip);
    const p = v.play();
    if (p && p.catch) p.catch(e => {
      // Autoplay with sound refused (no recent user gesture): play muted rather than stall the cutscene.
      v.muted = true; v.play().catch(() => end());
    });
    v.__cleanup = cleanup;
    return v;
  };
  FeverWeb.stopVideo = v => { if (!v) return; try { v.__cleanup && v.__cleanup(); v.pause(); v.removeAttribute('src'); v.load(); v.remove(); } catch (e) {} };

  // Haxe's inline Array helpers looked up on Dynamic values (hscript calls them on plain JS arrays).
  const def = (name, fn) => { if (!Array.prototype[name]) Object.defineProperty(Array.prototype, name, { value: fn, writable: true, configurable: true, enumerable: false }); };
  def('contains', function (x) { return this.indexOf(x) !== -1; });
  def('remove', function (x) { const i = this.indexOf(x); if (i === -1) return false; this.splice(i, 1); return true; });
  def('insert', function (pos, x) { this.splice(pos, 0, x); });
  def('copy', function () { return this.slice(); });
})();
