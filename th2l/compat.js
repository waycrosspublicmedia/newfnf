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
  let key=String(p).replaceAll('\\','/').replace(/\/+/g,'/').replace(/^\.\//,'').replace(/\/+$/,'');
  key=key.replace(/^assets\/modpack(\/|$)/i,'mods/mod$1'); // TH2L: FreakEngine's literal mod path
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
  if(fs.files['mods/mod/scripts/thwl/thwl.lua']&&api.th2lPlan)return api.th2lPlan(song); // TH2L planner (runtime.js)
  const slug=String(song?.song||'').toLowerCase().replaceAll(' ','-');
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
    const slug=String(song.song||'').toLowerCase().replace(/\s+/g,'-'),stage=String(song.stage||'').toLowerCase();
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
// Note skins stay full size: their 11px hold strip and 1px hold-end row bleed into neighbouring note art when downscaled.
BFDIWeb.potatoExempt=new WeakSet();
BFDIWeb.textureDivisor=image=>BFDIWeb.potatoSprites && image?.buffer && !BFDIWeb.potatoExempt.has(image.buffer) && !/noteSkins|noteSplashes/i.test(image.buffer.src?.src||'') && (BFDIWeb.potatoTextures.has(image.buffer)||image.buffer.src?.tagName==='IMG')?4:1;
