/* Diesmos web file map: serves removed duplicates from their kept copy and reassembles files that were split
   into <name>.partN pieces (each piece <= 15 MB) so static hosts with per-file limits can carry them.
   Data comes from window.DIESMOS_FILES = {a: {path: keptPath}, p: {path: [pieceCount, mimeType]}} set just before this script.
   Hooks: XMLHttpRequest (async and sync), fetch, and the src of img / audio / video / source elements. */
(function () {
  var M = window.DIESMOS_FILES || { a: {}, p: {} };
  var A = M.a || {}, P = M.p || {};
  var basePath = decodeURIComponent(new URL('.', document.baseURI).pathname);
  var blobs = {}, early = {}, asked = {};   // early: files fetched ahead of the game asking for them

  var netFetch = window.fetch.bind(window);
  // The start list (every script and chart, up to 17 MB of text) comes packed (~0.5 MB) and at the same time as the
  // engine instead of after it. Browsers that cannot unpack it use the plain file.
  var startList = !M.g || !window.DecompressionStream ? null : netFetch('files.json.gz', { cache: 'no-cache' }).then(function (r) {
    if (!r.ok) throw new Error('HTTP ' + r.status); return r.arrayBuffer();
  }).then(function (b) {
    var h = new Uint8Array(b, 0, 2);   // some hosts unpack .gz files on the way
    return h[0] === 31 && h[1] === 139 ? new Response(new Blob([b]).stream().pipeThrough(new DecompressionStream('gzip'))).text() : new TextDecoder().decode(b);
  });
  if (startList) startList.catch(function () {});
  // Play waits for the fonts, so they start with the page instead of after the start list.
  (function fonts(tries) {
    if (document.fonts && document.fonts.size) { document.fonts.forEach(function (f) { f.load().catch(function () {}); }); if (tries > 12) tries = 12; }
    if (tries > 0 && document.readyState === 'loading') setTimeout(function () { fonts(tries - 1); }, 100);
  })(100);
  // On the Wi-Fi hub each file has its own version, so the browser keeps it and never asks again until it changes.
  // (Web hosts have their own caching rules.)
  var tags = null, tagsReady = /^(localhost|[\d.]+)$/.test(location.hostname) ? netFetch('__versions.json', { cache: 'no-store' }).then(function (r) { return r.ok ? r.json() : null; }).then(function (t) { tags = t; }).catch(function () {}) : Promise.resolve();
  // Browsers allow 6 downloads at a time from a plain (HTTP/1) host, but dozens from a normal web host (HTTP/2, HTTP/3).
  function parallel() { try { return /^h[23]/.test(performance.getEntriesByType('navigation')[0].nextHopProtocol) ? 24 : 6; } catch (e) { return 6; } }

  function keyOf(url) {
    try {
      var u = new URL(url, document.baseURI);
      if (u.origin !== location.origin) return null;
      var p = decodeURIComponent(u.pathname);
      if (p.indexOf(basePath) !== 0) return null;
      return { k: p.slice(basePath.length), u: u };
    } catch (e) { return null; }
  }
  function enc(path) { return path.split('/').map(encodeURIComponent).join('/'); }
  // -> {url} for a plain or redirected request, {split: path} for a piece-assembled file
  function resolve(url) {
    if (typeof url !== 'string' && !(url instanceof URL)) return { url: url };
    url = String(url);
    var o = keyOf(url); if (!o) return { url: url };
    var k = A[o.k] || o.k;
    asked[k] = 1; if (/\.png$/i.test(k)) fresh[k] = 1;
    if (P[k] || early[k]) return { split: k, url: P[k] ? undefined : plainUrl(k) };
    if (tags && tags[k]) return { url: plainUrl(k) };
    if (k !== o.k) return { url: new URL(enc(k), new URL('.', document.baseURI)).href + o.u.search };
    return { url: url };
  }
  function pieceUrl(k, i) { return plainUrl(k + '.part' + i); }
  function assemble(k) {
    if (!blobs[k]) {
      var n = P[k][0], type = P[k][1] || 'application/octet-stream', jobs = [];
      for (var i = 0; i < n; i++) jobs.push(origFetch(pieceUrl(k, i)).then(function (r) {
        if (!r.ok) throw new Error('piece HTTP ' + r.status + ' ' + r.url); return r.arrayBuffer();
      }));
      blobs[k] = Promise.all(jobs).then(function (bufs) { return URL.createObjectURL(new Blob(bufs, { type: type })); });
      blobs[k].catch(function () { delete blobs[k]; });
    }
    return blobs[k];
  }
  function assembleSync(k) { // for synchronous XHR: text only
    var n = P[k][0], chunks = [];
    for (var i = 0; i < n; i++) {
      var x = new origXHR(); x.open('GET', pieceUrl(k, i), false);
      x.overrideMimeType('text/plain; charset=x-user-defined'); x.send();
      if (x.status !== 200 && x.status !== 0) return null;
      chunks.push(x.responseText);
    }
    var s = chunks.join(''), b = new Uint8Array(s.length);
    for (var j = 0; j < s.length; j++) b[j] = s.charCodeAt(j) & 255;
    return new TextDecoder('utf-8').decode(b);
  }
  // An early file is used once: free it when the game has taken it (a later request goes through the browser cache).
  function release(k) {
    if (!early[k]) return; delete early[k];
    var b = blobs[k]; delete blobs[k];
    b.then(function (u) { setTimeout(function () { URL.revokeObjectURL(u); }, 20000); }, function () {});
  }
  function plainUrl(k) { return new URL(enc(k), new URL('.', document.baseURI)).href + (tags && tags[k] ? '?v=' + tags[k] : ''); }
  var queue = [], running = 0, soundsEarly = true;   // sounds are unpacked early only while the Play screen shows
  function pump() {
    while (running < parallel() && queue.length) {
      var k = queue.shift(); k = A[k] || k;
      if (P[k] || early[k] || asked[k]) continue;
      running++; early[k] = 1;
      (function (k) {
        blobs[k] = origFetch(plainUrl(k), { priority: 'low' }).then(function (r) { if (!r.ok) throw new Error('HTTP ' + r.status); return r.blob(); }).then(function (b) { if (soundsEarly && b.size > 60000 && /\.ogg$/i.test(k)) sounds.early(b); return URL.createObjectURL(b); });
        blobs[k].catch(function () { delete early[k]; delete blobs[k]; }).then(function () { running--; pump(); });
      })(k);
    }
  }
  function prefetch(list) { if (navigator.connection && navigator.connection.saveData) return; queue = queue.concat(list); pump(); }

  // Codename ports: which of a plan's sounds must be there before the menu / song opens. The rest load the moment they are played.
  var coreSound = /^assets\/sounds\/([^\/]+\/)?[^\/]+\.ogg$/, textCache = {};
  function needed(api, paths, song) {
    soundsEarly = false;
    var list = wanted(api, paths, song);
    if (parallel() > 6) prefetch(list);   // the engine asks for 12 at a time; the host can send more
    return list;
  }
  function wanted(api, paths, song) {
    try {
      var name = song ? String(song.meta.name).toLowerCase() : '', folder = 'assets/songs/' + name + '/';
      if (textCache[name] == null) textCache[name] = Object.keys(api.texts).filter(function (k) {
        return /^assets\/data\/(states|scripts|substates|global|config)/i.test(k) || (song && (/^assets\/data\/(events|notes|stages|characters|dialogue)/i.test(k) || /^assets\/songs\/[^\/]+$/.test(k) || (k.toLowerCase().indexOf(folder) === 0 && k.indexOf('/charts/') < 0)));
      }).map(function (k) { return api.texts[k]; }).join(' ').toLowerCase() + (song ? JSON.stringify(song.meta).toLowerCase() : '');
      var text = textCache[name];
      return paths.filter(function (k) {
        if (!/\.ogg$/i.test(k) || k.indexOf('assets/songs/') === 0) return true;
        if (coreSound.test(k) && (api.files[k] || 0) < 150000 && /\/(menu\/|intro|miss|hit|scroll|confirm|cancel|gameover)/i.test(k)) return true;
        if (/freakymenu/i.test(k)) return true;
        if (k.indexOf('assets/music/') === 0 || (api.files[k] || 0) > 600000) return false;   // long tracks take seconds to decode; they start by themselves when ready
        var leaf = k.split('/').pop().slice(0, -4).toLowerCase().replace(/\d+$/, '');
        return leaf.length > 2 && text.indexOf(leaf) >= 0;
      });
    } catch (e) { console.warn('[diesmos-files] plan', e); return paths; }
  }
  // Song pictures: the next few are unpacked on other processor cores, within a memory budget, while the current one goes
  // to the graphics card. unpack(list, i) says whether picture i can be used now; anything unusual goes the old way.
  var fresh = {};
  var unpack = (function () {
    var jobs = {}, busy = 0, held = 0, current = null, stats = unpack_.stats = { ahead: 0, old: 0 };
    var LIMIT = (navigator.deviceMemory || 4) >= 8 ? 400e6 : 160e6, JOBS = Math.max(1, Math.min(5, (navigator.hardwareConcurrency || 2) - 1));
    function start(k) {
      var j = jobs[k] = { t: performance.now(), size: 0 }; busy++;
      (P[k] ? assemble(k).then(function (u) { return netFetch(u); }) : netFetch(plainUrl(k))).then(function (r) { if (!r.ok) throw r.status; return r.blob(); })
        .then(function (b) { return createImageBitmap(b, { premultiplyAlpha: 'premultiply' }); })
        .then(function (m) { j.size = m.width * m.height * 4; if (j.drop) m.close(); else { j.bmp = m; held += j.size; } }, function () {})
        .then(function () { j.done = true; busy--; });
    }
    function drop(k) { var j = jobs[k]; delete jobs[k]; if (!j) return; j.drop = true; if (j.bmp) { j.bmp.close(); held -= j.size; } }
    [window.WebGLRenderingContext, window.WebGL2RenderingContext].forEach(function (C) {
      if (!C) return; var full = C.prototype.texImage2D;
      C.prototype.texImage2D = function (a, b, c, d, e, src) {
        if (current && arguments.length === 6 && src instanceof HTMLImageElement) {
          var k = current, j = jobs[k]; current = null;
          if (j && j.bmp && j.bmp.width === src.naturalWidth && j.bmp.height === src.naturalHeight && this.getParameter(this.UNPACK_PREMULTIPLY_ALPHA_WEBGL)) {
            stats.ahead++; full.call(this, a, b, c, d, e, j.bmp); drop(k); return;
          }
          stats.old++;
        }
        return full.apply(this, arguments);
      };
    });
    function unpack_(list, i) {
      var g = window.GrievingWeb;
      if (!window.createImageBitmap || (g && g.potatoSprites) || i >= list.length) return true;
      if (i > 0) { var last = A[list[i - 1]] || list[i - 1]; if (jobs[last]) drop(last); }
      for (var n = i; n < list.length && busy < JOBS && (held < LIMIT || n === i); n++) {
        var k = A[list[n]] || list[n]; if (fresh[k]) { delete fresh[k]; start(k); }
      }
      k = A[list[i]] || list[i]; if (fresh[k] && !jobs[k]) { delete fresh[k]; start(k); }
      var j = jobs[k];
      if (j && !j.done && performance.now() - j.t < 6000) return false;
      current = j ? k : null; return true;
    }
    return unpack_;
  })();
  // A browser unpacks one sound at a time per audio context, so a song's music and voices queued up behind each other.
  // Several silent helper contexts unpack them side by side; the menu's music is already unpacked while the Play screen shows.
  // The music is 44.1 kHz and most devices run at 48: converting every track while unpacking took longer than the unpacking
  // itself. Chrome (PC, Android) now runs the game's audio at 44.1 and converts once, at the output. Safari stays as it was.
  if (/Chrome\//.test(navigator.userAgent) && window.AudioContext && window.Proxy) {
    window.AudioContext = new Proxy(window.AudioContext, { construct: function (T, a) {
      try { return new T(Object.assign({ sampleRate: 44100 }, a[0])); } catch (e) { return a.length ? new T(a[0]) : new T(); }
    } });
  }
  var sounds = (function () {
    var C = window.AudioContext || window.webkitAudioContext, O = window.OfflineAudioContext || window.webkitOfflineAudioContext;
    var proto = C && (Object.getOwnPropertyDescriptor(C.prototype, 'decodeAudioData') ? C.prototype : (window.BaseAudioContext || C).prototype), real = proto && proto.decodeAudioData;
    if (!C || !O || !real) return { early: function () {} };
    var pool = {}, SIZE = Math.max(2, Math.min(4, (navigator.hardwareConcurrency || 4) - 1)), ready = {}, working = {}, shared = {};
    function mark(buf) { var b = new Uint8Array(buf), n = b.length, s = String(n); for (var i = 0; i < 64; i++) s += '.' + b[Math.floor((n - 1) * i / 63)]; return s; }
    var line = [], free = [];
    for (var h = 0; h < SIZE; h++) free.push(h);
    function unpack(buf, rate) { return new Promise(function (ok, no) { line.push({ buf: buf, rate: rate, ok: ok, no: no }); go(); }); }
    function go() {   // short sounds first, then whatever was asked for last: a song just picked goes before leftover menu music
      while (free.length && line.length) {
        var at = line.findIndex(function (x) { return x.buf.byteLength < 200000; }), x = line.splice(at < 0 ? line.length - 1 : at, 1)[0];
        run(x, free.pop());
      }
    }
    function run(x, slot) {
      var list = pool[x.rate] || (pool[x.rate] = []);
      new Promise(function (ok, no) {
        var c = list[slot] || (list[slot] = new O(2, 1, x.rate)), p = real.call(c, x.buf, ok, no); if (p && p.then) p.then(ok, no);
      }).then(x.ok, x.no).then(function () { free.push(slot); go(); });
    }
    proto.decodeAudioData = function (buf, ok, no) {
      var key, p;
      try {
        key = mark(buf); p = ready[key]; delete ready[key];
        var had = shared[key] && shared[key].deref && shared[key].deref();   // the same track loaded again: share the unpacked copy
        if (!p) p = had ? Promise.resolve(had) : working[key] || (working[key] = unpack(buf, this.sampleRate));
        p.then(function (a) { delete working[key]; if (window.WeakRef) shared[key] = new WeakRef(a); }, function () { delete working[key]; });
      } catch (e) { return real.call(this, buf, ok, no); }
      if (ok || no) p.then(ok || function () {}, no || function () {});
      return p;
    };
    var rate = 0;
    return { early: function (blob) {
      blob.arrayBuffer().then(function (buf) {
        if (!rate) { var c = new C(); rate = c.sampleRate; if (c.close) c.close(); }
        var key = mark(buf); ready[key] = unpack(buf, rate); ready[key].catch(function () { delete ready[key]; });
      }).catch(function () {});
    } };
  })();
  // Haptics (V-Slice's events and choices: All / Notes only / None). Browsers can only set how long a buzz lasts, not how
  // strong, so V-Slice's strength becomes length. Safari on iPhone/iPad has no vibration for web pages; PCs have no motor.
  (function () {
    var KEY = 'diesmos-haptics', ua = navigator.userAgent;
    var ios = /iPhone|iPad|iPod/.test(ua) || (/Macintosh/.test(ua) && navigator.maxTouchPoints > 1);
    var phone = /Android|Mobile/i.test(ua);
    var why = ios ? 'Not available on iPhone and iPad: Safari does not let web pages vibrate.'
      : !phone ? 'Phones only: a PC has nothing to vibrate.'
      : !navigator.vibrate ? 'This browser does not support vibration. Try Chrome.' : '';
    var mode = 'all';
    try { mode = localStorage.getItem(KEY) || 'all'; } catch (e) {}
    if (!/^(all|notes|none)$/.test(mode)) mode = 'all';
    var NAMES = { all: 'All', notes: 'Notes Only', none: 'None' };
    var H = window.DiesmosHaptics = { on: false, note: note, sound: sound, why: why, death: function () { if (H.on && mode === 'all') buzz(100); },   // the option is in each game's Options menu
      get: function () { return NAMES[mode]; },
      set: function (name) {
        for (var k in NAMES) if (NAMES[k] === name) mode = k;
        try { localStorage.setItem(KEY, mode); } catch (e) {}
        refresh(); if (H.on) buzz(mode === 'all' ? 50 : 17);
      } };
    function refresh() { H.on = !why && mode !== 'none'; }
    refresh();
    function buzz(ms) {
      if (navigator.userActivation && !navigator.userActivation.hasBeenActive) return;
      try { navigator.vibrate(ms); } catch (e) {}
    }
    var last = null, stamp = 0, stack = 0;
    function note(args) {   // the engine's own "the player hit this note"
      var n = null;
      for (var i = 0; i < args.length; i++) {
        var a = args[i]; if (!a || typeof a !== 'object') continue;
        if (a.isSustainNote !== undefined) n = a;
        else if (a.cpu === true || a.playerControls === false) return;
      }
      if (!n || n === last || n.wasGoodHit) return;
      last = n;
      if (n.isSustainNote) { if (performance.now() - stamp > 40) buzz(8); return; }
      var now = performance.now();
      stack = now - stamp < 12 ? Math.min(4, stack + 1) : 1;   // chords buzz longer
      stamp = now; buzz(12 + 5 * stack);
    }
    function sound(howl) {
      if (mode !== 'all') return;
      var s = howl && howl._src; if (s && typeof s !== 'string') s = s[0];
      s = String(s || '').split('?')[0].split('/').pop().toLowerCase();
      if (/scroll/.test(s)) buzz(12);
      else if (/confirm|menu_enter|^select\./.test(s)) buzz(50);
      else if (/cancel|return_noise/.test(s)) buzz(50);
      else if (/loss_sfx|gameover(?!end)/.test(s)) buzz(100);
    }
  })();
  // Touch in use = no mouse cursor (browser's or the game's own); it returns as soon as a real mouse moves.
  (function () {
    var css = document.createElement('style');
    css.textContent = 'html.diesmos-touch,html.diesmos-touch *{cursor:none!important}';
    (document.head || document.documentElement).appendChild(css);
    function touch(on) { if (window.DIESMOS_TOUCH === on) return; window.DIESMOS_TOUCH = on; document.documentElement.classList.toggle('diesmos-touch', on); }
    touch(!!(window.matchMedia && matchMedia('(hover: none) and (pointer: coarse)').matches));
    ['pointerdown', 'pointermove'].forEach(function (n) { window.addEventListener(n, function (e) { touch(e.pointerType === 'touch' || (e.pointerType !== 'mouse' && window.DIESMOS_TOUCH)); }, { capture: true, passive: true }); });
  })();
  var origFetch = netFetch;
  // While the Play screen is up, fetch what the menu will ask for first.
  (function boot(tries) {
    var g = window.GrievingWeb;
    if (M.b) { tagsReady.then(function () { prefetch(M.b); }); return; }
    if (g && g.plan && g.files && g.texts && Object.keys(g.files).length) { tagsReady.then(function () {
      try { prefetch(wanted(g, g.plan(null), null).sort(function (a, b) { return /\.ogg$/i.test(a) - /\.ogg$/i.test(b); })); } catch (e) { console.warn('[diesmos-files] prefetch', e); }
      document.addEventListener('click', function (e) { if (e.target && e.target.closest && e.target.closest('#play')) queue = []; }, true);
    }); return; }
    if (tries < 600) setTimeout(function () { boot(tries + 1); }, 50);
  })(0);
  function where(url) {   // -> promise of an address a helper thread can fetch
    var r = resolve(url);
    if (!r.split) return Promise.resolve(r.url);
    return assemble(r.split).then(function (b) { release(r.split); return b; }, function () { return plainUrl(r.split); });
  }
  window.DiesmosFiles = { unpack: unpack, where: where, resolve: resolve, assemble: assemble, prefetch: prefetch, needed: needed };

  window.fetch = function (input, init) {
    var url = typeof input === 'string' || input instanceof URL ? String(input) : input && input.url;
    if (startList && /(^|\/)files\.json(\?|$)/.test(url)) {
      var list = startList; startList = null;
      return list.then(function (t) { return new Response(t, { headers: { 'Content-Type': 'application/json' } }); }, function () { return window.fetch(input, init); });
    }
    var r = resolve(url);
    if (r.split) return assemble(r.split).then(function (b) { return origFetch(b, init); }, function (e) { if (P[r.split]) throw e; return origFetch(plainUrl(r.split), init); }).then(function (x) { release(r.split); return x; });
    if (r.url !== url) return origFetch(typeof input === 'string' || input instanceof URL ? r.url : new Request(r.url, input), init);
    return origFetch(input, init);
  };

  var origXHR = window.XMLHttpRequest, XP = origXHR.prototype;
  var oOpen = XP.open, oSend = XP.send, oHeader = XP.setRequestHeader;
  XP.open = function (method, url, async, user, pass) {
    var r = resolve(url);
    this.__df = null;
    if (r.split && (P[r.split] || async !== false)) {
      this.__df = { k: r.split, m: method, async: async !== false, h: [] };
      if (async === false) return oOpen.call(this, method, url, false);
      return; // real open happens in send(), once the pieces are joined
    }
    return oOpen.apply(this, [method, r.url].concat([].slice.call(arguments, 2)));
  };
  XP.setRequestHeader = function (n, v) {
    if (this.__df && this.__df.async) { this.__df.h.push([n, v]); return; }
    return oHeader.call(this, n, v);
  };
  XP.send = function (body) {
    var d = this.__df, self = this;
    if (!d) return oSend.call(this, body);
    if (!d.async) {
      var text = assembleSync(d.k);
      if (text != null) {
        Object.defineProperty(self, 'readyState', { value: 4 });
        Object.defineProperty(self, 'status', { value: 200 });
        Object.defineProperty(self, 'responseText', { value: text });
        Object.defineProperty(self, 'response', { value: text });
        return;
      }
      return oSend.call(this, body);
    }
    var rt = self.responseType;
    assemble(d.k).then(function (b) {
      oOpen.call(self, d.m, b, true);
      if (rt) self.responseType = rt;
      d.h.forEach(function (h) { try { oHeader.call(self, h[0], h[1]); } catch (e) {} });
      self.addEventListener('loadend', function () { release(d.k); }, { once: true });
      oSend.call(self, body);
    }, function (e) {
      if (!P[d.k]) { oOpen.call(self, d.m, plainUrl(d.k), true); if (rt) self.responseType = rt; oSend.call(self, body); return; }
      console.error('[diesmos-files]', e);
      oOpen.call(self, d.m, pieceUrl(d.k, 0) + '.missing', true); oSend.call(self, body);
    });
  };

  function hookSrc(proto) {
    var desc = Object.getOwnPropertyDescriptor(proto, 'src');
    if (!desc || !desc.set) return;
    Object.defineProperty(proto, 'src', {
      configurable: true, enumerable: desc.enumerable, get: desc.get,
      set: function (v) {
        var r = resolve(v), el = this;
        if (r.split) { assemble(r.split).then(function (b) { if (early[r.split]) el.addEventListener('load', function () { release(r.split); }, { once: true }); desc.set.call(el, b); }, function (e) { if (!P[r.split]) { desc.set.call(el, plainUrl(r.split)); return; } console.error('[diesmos-files]', e); desc.set.call(el, v); }); return; }
        desc.set.call(this, r.url);
      }
    });
  }
  [window.HTMLImageElement, window.HTMLMediaElement, window.HTMLSourceElement].forEach(function (C) { if (C) hookSrc(C.prototype); });
  var oSetAttr = Element.prototype.setAttribute;
  Element.prototype.setAttribute = function (n, v) {
    if (String(n).toLowerCase() === 'src' && (this instanceof HTMLImageElement || this instanceof HTMLMediaElement || this instanceof HTMLSourceElement)) { this.src = v; return; }
    return oSetAttr.call(this, n, v);
  };
})();

/* Menu sounds no longer block the start: the basics load first, small effects follow in the background, and long music
   loads when it is first played (Howler queues the play until the file is there). */
window.DiesmosSounds = (function () {
	var basics = /(freakymenu|scrollmenu|confirmmenu|cancelmenu|title)/i, late = [], busy = 0, timer = 0;
	function howl(buffer) { return buffer && buffer.__srcHowl; }
	function loadOnPlay() { // Howler queues a play for an unloaded sound but never starts the download itself
		var p = window.Howl && window.Howl.prototype;
		if (!p || p.__loadOnPlay) return;
		var play = p.play; p.__loadOnPlay = true;
		p.play = function () { if (this._state === 'unloaded') this.load(); return play.apply(this, arguments); };
	}
	function next() {
		while (busy < 3 && late.length) {
			var h = late.shift();
			if (h.state() !== 'unloaded') continue;
			busy++;
			var end = function () { busy--; setTimeout(next, 30); };
			h.once('load', end); h.once('loaderror', end); h.load();
		}
	}
	return {
		defer: function (library, id, fromFile) {
			var group = library.pathGroups.h[id], path = group ? group[0] : library.paths.h[id];
			if (!path || basics.test(id) || library.classTypes.h[id] || library.cachedAudioBuffers.h[id]) return false;
			var buffer = fromFile(path), h = howl(buffer);
			if (!h || typeof h.state !== 'function') return false;
			loadOnPlay();
			h.__music = /(^|\/)music\//.test(id);
			library.cachedAudioBuffers.h[id] = buffer;
			if ((library.sizes.h[id] || 0) < 200000) late.push(h);
			clearTimeout(timer); timer = setTimeout(next, 4000);
			return true;
		},
		waiting: function (buffer) { var h = howl(buffer); return !!h && typeof h.state === 'function' && h.state() !== 'loaded' && !h.__failed && !h.__music; /* song loaders ask for every file: menu music can wait for its own play() */ },
		ready: function (buffer, done) {
			var h = howl(buffer), called = false, once = function () { if (!called) { called = true; done(); } };
			h.once('load', once); h.once('loaderror', function () { h.__failed = true; once(); });
			if (h.state() === 'unloaded') h.load();
		}
	};
})();
