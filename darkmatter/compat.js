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
  const slug=String(song?.song||'').toLowerCase().replaceAll(' ','-');
  const values=new Set(),chars=new Set([song?.player1,song?.player2,song?.gfVersion||'gf']);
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
    if(fs.texts[key]){const data=JSON.parse(fs.texts[key]);if(data.image)values.add(data.image);}
  }
  const said=[...values].join('\n').toLowerCase();
  const refs=[...values].filter(v=>v&&v.length>2).map(v=>v.replace(/^images\//,'').replace(/\.(png|jpg|jpeg)$/i,'').toLowerCase());
  return Object.keys(fs.files).filter(path=>{
    const key=path.toLowerCase();
    if(/\.(ogg|wav)$/.test(key))return key.startsWith(`mods/mod/songs/${slug}/`)||key.startsWith(`assets/songs/${slug}/`)||diesmosSongSound(path,key,said);
    if(!/\.(png|jpg|jpeg)$/.test(key))return false;
    if(key.startsWith('mods/mod/images/'))return !key.includes('/mainmenu/');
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
BFDIWeb.preloadVideos=async()=>{
  const paths=Object.keys(BFDIWeb.fs.files).filter(p=>p.startsWith('mods/mod/videos/')&&p.endsWith('.mp4'));
  await Promise.all(paths.map(async path=>{
    if(gumballVideos.has(path))return;
    const response=await fetch(path);
    if(!response.ok)throw new Error('Video download failed: '+path+' ('+response.status+')');
    const url=URL.createObjectURL(await response.blob());
    gumballVideos.set(path,url);
  }));
};

// Shared port boot preferences; only decoded file textures are eligible for Potato uploads.
BFDIWeb.potatoTextures=new WeakSet();
BFDIWeb.textureDivisor=image=>BFDIWeb.potatoSprites && image?.buffer && (BFDIWeb.potatoTextures.has(image.buffer)||image.buffer.src?.tagName==='IMG')?4:1;
