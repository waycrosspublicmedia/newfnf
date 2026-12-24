(() => {
const api=BFDIWeb,fs=api.fs;
const symbols=new Map();
api.keyStr=value=>{
  const key=String(value);
  let bytes=symbols.get(key);
  if(bytes)return bytes;
  bytes=api.str(key);
  if(symbols.size>=512)symbols.delete(symbols.keys().next().value);
  symbols.set(key,bytes);
  return bytes;
};
const originalExists=fs.exists.bind(fs),originalDirectory=fs.isDirectory.bind(fs),originalReadDirectory=fs.readDirectory.bind(fs);
let lowerMap;
const canonical=fs.canonical.bind(fs);
fs.canonical=p=>{
  if(!lowerMap) lowerMap=new Map([...Object.keys(fs.files),...fs.directories].map(k=>[k.toLowerCase(),k]));
  const trailing=/[\\/]$/.test(String(p));
  const key=String(p).replaceAll('\\','/').replace(/\/+/g,'/').replace(/^\.\//,'').replace(/\/+$/,'');
  const result=lowerMap.get(key.toLowerCase())||key;
  return trailing&&result?result+'/':result;
};
fs.exists=p=>originalExists(fs.canonical(p));
fs.isDirectory=p=>originalDirectory(fs.canonical(p));
fs.readDirectory=p=>originalReadDirectory(fs.canonical(p));
api.preloadMenus=async()=>{};
const originalLoading=api.loading;
api.loading=text=>{
  if(window.gumballBooted && !/^Unable|failed|error/i.test(String(text||"")))return;
  originalLoading(text);
  const overlay=document.getElementById('song-loading');
  if(overlay&&api.config?.loadingImage) {overlay.style.backgroundImage='url("assets/shared/images/web-loading.png")';overlay.style.backgroundPosition='center';overlay.style.backgroundSize='contain';overlay.style.backgroundRepeat='no-repeat';}
};
const diesmosSongSound=(path,key,said)=>{ // small effects, plus any sound the song's own files name; the rest loads when it is first played
  if(!/\/(sounds|music)\//.test(key))return false;
  if((BFDIWeb.fs.files[path]||0)<200000)return true;
  const leaf=key.split('/').pop().replace(/\.(ogg|wav)$/,'');
  return leaf.length>2&&said.includes(leaf);
};
api.plan=song=>{
  const slug=String(song?.song||'').replace(/[~&;:<>#\s]/g,'-').replace(/[.,'"%?!]/g,'').toLowerCase(); // = Paths.formatToSongPath ("Catch!" -> catch)
  const values=new Set(),chars=new Set([song?.player1,song?.player2,song?.gfVersion||'gf','bf-dead',song?.gameOverChar].filter(Boolean)); // bf-dead: Psych's default game-over character
  const scripts=[];
  for(const [path,text] of Object.entries(fs.texts)){
    const key=path.toLowerCase();
    if(key.startsWith('mods/mod/scripts/')||key.startsWith('mods/mod/custom_events/')||key.startsWith('mods/mod/custom_notetypes/')||key.startsWith(`mods/mod/data/${slug}/`)||key.startsWith(`mods/mod/stages/${String(song?.stage).toLowerCase()}.`)) scripts.push(text);
  }
  scripts.push(JSON.stringify(song||{}));
  for(const text of scripts) for(const m of text.matchAll(/(['"])((?:\\.|(?!\1)[^\\\r\n])*)\1/g)) values.add(m[2]);
  for(const events of song?.events||[]) for(const e of events[1]||[]) if(e[0]==='Change Character') chars.add(e[2]);
  for(const value of values) if(fs.exists(`mods/mod/characters/${value}.json`)) chars.add(value);
  // Character scripts (characters/<name>.lua/.hx) load their own images: scan their strings too.
  for(const char of chars) for(const ext of ['.lua','.hx']){
    const t=fs.texts[fs.canonical('mods/mod/characters/'+char+ext)];
    if(t) for(const m of t.matchAll(/(['"])((?:\\.|(?!\1)[^\\\r\n])*)\1/g)) values.add(m[2]);
  }
  for(const char of chars) for(const prefix of ['mods/mod/characters/','assets/shared/characters/']){
    const key=fs.canonical(prefix+char+'.json');
    if(fs.texts[key]){try{const data=JSON.parse(fs.texts[key]);if(data.image)values.add(data.image);}catch(e){const m=/"image"\s*:\s*"([^"]+)"/.exec(fs.texts[key]);if(m)values.add(m[1]);}}
  }
  const said=[...values].join('\n').toLowerCase();
  const refs=[...values].filter(v=>v&&v.length>2).map(v=>v.replace(/^images\//,'').replace(/\.(png|jpg|jpeg)$/i,'').toLowerCase());
  return Object.keys(fs.files).filter(path=>{
    const key=path.toLowerCase();
    if(/\.(ogg|wav)$/.test(key))return key.startsWith(`mods/mod/songs/${slug}/`)||key.startsWith(`assets/songs/${slug}/`)||diesmosSongSound(path,key,said);
    if(!/\.(png|jpg|jpeg)$/.test(key))return false;
    if(!key.startsWith('mods/'))return false; // shared engine artwork is loaded at startup
    const image=key.replace(/^mods\/mod\/images\//,'').replace(/\.(png|jpg|jpeg)$/,'');
    if(/^(icons|notesplashes|noteskins|hud)(\/|$)/.test(image))return true;
    return refs.some(ref=>image===ref||image.startsWith(ref+'/')||(ref.includes('/')&&image.startsWith(ref)));
  });
};
})();

// Standalone Gumball: complete video downloads before starting a song.
const gumballVideos=new Map();
BFDIWeb.videoSource=path=>gumballVideos.get(BFDIWeb.fs.canonical(path))||path;
// Only videos named by this song's scripts/stage (or global scripts) are fetched; a failed fetch falls back to streaming.
BFDIWeb.preloadVideos=async(song)=>{
  let paths=Object.keys(BFDIWeb.fs.files).filter(p=>p.startsWith('mods/mod/videos/')&&p.endsWith('.mp4'));
  if(song){
    const slug=String(song.song||'').replace(/[~&;:<>#\s]/g,'-').replace(/[.,'"%?!]/g,'').toLowerCase(),stage=String(song.stage||'').toLowerCase();
    const scope=k=>{k=k.toLowerCase();return k.startsWith('mods/mod/data/'+slug+'/')||k.startsWith('mods/mod/stages/'+stage+'.')||k.startsWith('mods/mod/scripts/')||k.startsWith('mods/mod/custom_events/')||k.startsWith('mods/mod/custom_notetypes/');};
    const text=Object.entries(BFDIWeb.fs.texts).filter(([k])=>scope(k)).map(([,v])=>String(v)).join(String.fromCharCode(10));
    paths=paths.filter(p=>text.includes(p.slice('mods/mod/videos/'.length,-4)));
  }
  await Promise.all(paths.map(async path=>{
    if(gumballVideos.has(path))return;
    try{
      const response=await fetch(path);
      if(!response.ok)throw new Error('HTTP '+response.status);
      gumballVideos.set(path,URL.createObjectURL(await response.blob()));
    }catch(error){console.warn('Video preload failed, it will stream instead: '+path,error);}
  }));
};

// Shared port boot preferences; only decoded file textures are eligible for Potato uploads.
BFDIWeb.potatoTextures=new WeakSet();
BFDIWeb.textureDivisor=image=>BFDIWeb.potatoSprites && image?.buffer && (BFDIWeb.potatoTextures.has(image.buffer)||image.buffer.src?.tagName==='IMG'||(typeof ImageBitmap!=='undefined'&&image.buffer.src instanceof ImageBitmap))?4:1;

// Multi-threaded image loading: a pool of Web Workers fetches PNG/JPG files and decodes them
// with createImageBitmap off the main thread. The main thread receives a ready ImageBitmap
// (transferred, not copied) that WebGL uploads without a synchronous decode. WebGL ignores
// UNPACK_PREMULTIPLY_ALPHA for ImageBitmap, so the worker premultiplies to match OpenFL's
// HTMLImage path. Any failure falls back to Lime's normal loader for that file.
BFDIWeb.decodePool=(()=>{
  const pool={ok:false,size:0,stats:{decoded:0,failed:0,ms:0}};
  try{
    if(typeof Worker!=='function'||typeof createImageBitmap!=='function'||typeof Blob!=='function'||/[?&]threads=0\b/.test(location.search))return pool;
    const src="self.onmessage=async e=>{const{id,url}=e.data;const t=performance.now();try{"+
      "if(typeof createImageBitmap!=='function')throw new Error('createImageBitmap unavailable in worker');"+
      "const r=await fetch(url);if(!r.ok)throw new Error('HTTP '+r.status);const blob=await r.blob();"+
      "const bmp=await createImageBitmap(blob,{premultiplyAlpha:'premultiply',colorSpaceConversion:'default',imageOrientation:'none'});"+
      "self.postMessage({id,bmp,bytes:blob.size,ms:performance.now()-t},[bmp]);"+
      "}catch(err){self.postMessage({id,error:String(err&&err.message||err)});}};";
    const url=URL.createObjectURL(new Blob([src],{type:'text/javascript'}));
    const size=Math.max(2,Math.min(6,(navigator.hardwareConcurrency||4)-1));
    const workers=[],load=[],pending=new Map();let seq=0;
    for(let i=0;i<size;i++){
      const w=new Worker(url);load.push(0);
      w.onmessage=e=>{const d=e.data,job=pending.get(d.id);if(!job)return;pending.delete(d.id);load[i]--;
        if(d.error){pool.stats.failed++;job.reject(new Error(d.error));}else{pool.stats.decoded++;pool.stats.ms+=d.ms;job.resolve(d.bmp);}};
      w.onerror=e=>{console.warn('Image worker failed; falling back to main-thread loading',e);pool.ok=false;
        for(const [id,job] of pending)job.reject(new Error('worker error'));pending.clear();};
      workers.push(w);
    }
    pool.size=size;pool.ok=true;
    pool.decode=path=>new Promise((resolve,reject)=>{
      if(!pool.ok)return reject(new Error('decode pool disabled'));
      let best=0;for(let i=1;i<size;i++)if(load[i]<load[best])best=i;
      const id=++seq;pending.set(id,{resolve,reject});load[best]++;
      const full=u=>new URL(u,location.href).href,D=window.DiesmosFiles;
      if(D&&D.where)D.where(String(path)).then(u=>workers[best].postMessage({id,url:full(u)}));   // the copy already fetched on the Play screen, if any
      else workers[best].postMessage({id,url:full(String(path))});
    });
    // Parallel fetch budget for the song preloader (HTTP/1.1 allows ~6 per host; HTTP/2 more).
    pool.concurrency=Math.max(6,size*2);
  }catch(error){console.warn('Image decode pool unavailable',error);pool.ok=false;}
  return pool;
})();
// Deferred boot audio: a Howl created with preload:false starts downloading the first time it is played.
BFDIWeb.lazyHowl=h=>{if(!h||h.__lazy)return;h.__lazy=1;const play=h.play;h.play=function(){if(this._state==='unloaded')this.load();return play.apply(this,arguments);};};
