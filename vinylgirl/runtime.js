// WEB PORT runtime: virtual file system over files.json, loading overlay and asset plans.
// Loaded before FunkinFPSPlus.js. The Haxe side talks to it through the FPSWeb global (web.FileSystem, web.WebAssets).
(function () {
  'use strict';
  // Haxe's Array.contains/remove/insert/copy are compiled inline; on Dynamic values (FPS Plus's reflection helpers
  // and the .hxc scripts run by Polymod's interpreter) they are looked up on the JS array, so provide them.
  const def = (name, fn) => { if (!Array.prototype[name]) Object.defineProperty(Array.prototype, name, { value: fn, writable: true, configurable: true, enumerable: false }); };
  def('contains', function (x) { return this.indexOf(x) !== -1; });
  def('remove', function (x) { const i = this.indexOf(x); if (i === -1) return false; this.splice(i, 1); return true; });
  def('insert', function (pos, x) { this.splice(pos, 0, x); });
  def('copy', function () { return this.slice(); });
  def('resize', function (n) { if (this.length > n) this.length = n; else while (this.length < n) this.push(null); });
  const SAVE_PREFIX = 'fpsweb:';
  const norm = p => String(p == null ? '' : p).replace(/\\/g, '/').replace(/\/+/g, '/').replace(/^\.\//, '').replace(/\/$/, '');
  const fs = {
    files: {}, texts: {}, dirs: new Map(),
    async init(url) {
      const res = await fetch(url);
      if (!res.ok) throw new Error('files.json: HTTP ' + res.status);
      const data = await res.json();
      this.files = data.files; this.texts = data.texts;
      for (const path of Object.keys(this.files)) this.addToDirs(path);
    },
    addToDirs(path) {
      const parts = path.split('/');
      for (let i = 1; i <= parts.length; i++) {
        const dir = parts.slice(0, i - 1).join('/'), name = parts[i - 1];
        if (!this.dirs.has(dir)) this.dirs.set(dir, new Set());
        this.dirs.get(dir).add(name);
      }
    },
    saved(path) { try { return localStorage.getItem(SAVE_PREFIX + norm(path)); } catch (e) { return null; } },
    exists(path) { path = norm(path); return path in this.files || this.dirs.has(path) || this.saved(path) != null; },
    isDirectory(path) { return this.dirs.has(norm(path)); },
    readDirectory(path) { const d = this.dirs.get(norm(path)); return d ? Array.from(d) : []; },
    read(path) {
      path = norm(path);
      const s = this.saved(path);
      if (s != null) return s;
      if (path in this.texts) return this.texts[path];
      throw new Error('File not found: ' + path);
    },
    write(path, value) { try { localStorage.setItem(SAVE_PREFIX + norm(path), String(value)); } catch (e) { console.warn('[FPSWeb] save failed', path, e); } },
    mkdir(path) {},
    remove(path) { try { localStorage.removeItem(SAVE_PREFIX + norm(path)); } catch (e) {} },
  };

  const overlay = () => document.getElementById('web-loading');
  const FPSWeb = window.FPSWeb = {
    fs,
    plan: null,
    misses: [],
    // Loading overlay drawn over the canvas while a state's assets download (null hides it).
    loading(text, fraction) {
      const el = overlay(); if (!el) return;
      if (text == null) { el.hidden = true; return; }
      el.hidden = false;
      el.querySelector('.web-loading-text').textContent = text;
      el.querySelector('.web-loading-bar').style.width = (fraction == null ? 0 : Math.max(0, Math.min(1, fraction)) * 100) + '%';
    },
    // Image paths (asset ids) a state needs before it is created. Songs: plan.songs[<song id>].
    planFor(kind, name) {
      const p = this.plan || {};
      if (kind === 'song') return (p.songs && p.songs[String(name).toLowerCase()]) || [];
      return (p.states && p.states[name]) || [];
    },
    miss(kind, id) {
      if (this.misses.indexOf(kind + ':' + id) < 0) { this.misses.push(kind + ':' + id); console.warn('[FPSWeb] MISS ' + kind + ' ' + id); }
    },
    settings: {},
  };
  // Boot settings chosen on the start page (stored by index.html).
  try { FPSWeb.settings = JSON.parse(localStorage.getItem('fpsweb-settings') || '{}'); } catch (e) {}
  FPSWeb.isTouch = matchMedia('(pointer:coarse)').matches || 'ontouchstart' in window;
  // Potato sprites (as in the Psych web ports): every decoded file image is tagged when it loads and uploaded at 1/4
  // resolution whether lime still holds the <img> or has turned it into a canvas. Text and generated canvases are
  // never tagged. (lime's buffer.src is a Haxe getter, so the buffer object itself is the key.)
  const potatoTextures = new WeakSet();
  FPSWeb.markTexture = (id, buffer) => { if (buffer) potatoTextures.add(buffer); };
  FPSWeb.textureDivisor = image => FPSWeb.settings.potato && image && image.buffer && potatoTextures.has(image.buffer) ? 4 : 1;
})();
