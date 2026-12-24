BFDIWeb.register=(L,name,fn)=>{
 BFDIWeb.lua.lua_pushcfunction(L,state=>{
  try {
   const args=[];for(let i=1;i<=BFDIWeb.lua.lua_gettop(state);i++)args.push(BFDIWeb.fromLua(state,i));
   const result=fn(...BFDIWeb.coerceArgs(fn,args));
   if(result===undefined)return 0;
   BFDIWeb.toLua(state,result);return 1;
  }catch(e){BFDIWeb.lua.lua_pushstring(state,BFDIWeb.str(String(e)));return BFDIWeb.lua.lua_error(state);}
 });BFDIWeb.lua.lua_setglobal(L,BFDIWeb.str(name));
};
const videos=new Map();
BFDIWeb.videoSource=p=>videos.get(BFDIWeb.fs.canonical(p))||p;
// Boot / error overlay in the HIT SINGLE REAL hero style (art and font from diesmos-theme, see theme.py).
BFDIWeb.loading=text=>{
 const host=document.getElementById('openfl-content');if(host)host.setAttribute('data-loading',String(Boolean(text)));
 if(text){const controls=document.getElementById('touch-controls');if(controls)controls.hidden=true;}
 let el=document.getElementById('song-loading');
 if(!el){el=document.createElement('div');el.id='song-loading';el.style.cssText="position:fixed;inset:0;z-index:40;background:#0b1216 url('diesmos-theme/loading.webp') center/cover no-repeat;color:white";
 const card=document.createElement('div');card.className='loading-card';card.style.cssText='position:absolute;left:0;right:0;bottom:0;box-sizing:border-box;padding:16px 5vw max(18px,env(safe-area-inset-bottom));background:#0b1216ee;border-top:4px solid #4fe3d2;font:clamp(16px,2.4vw,26px) DTMod,system-ui,sans-serif;text-transform:uppercase;letter-spacing:.06em;text-shadow:0 2px 0 #000';
 const row=document.createElement('div');row.style.cssText='display:flex;justify-content:space-between;align-items:baseline;gap:16px';
 const label=document.createElement('div');label.id='loading-label';const pct=document.createElement('div');pct.id='loading-pct';pct.style.cssText='color:#4fe3d2;font-size:1.5em';
 row.append(label,pct);card.appendChild(row);
 const track=document.createElement('div');track.style.cssText='height:12px;background:#1e3a3a;margin-top:10px;border:3px solid #050a0c;overflow:hidden';
 const bar=document.createElement('div');bar.id='loading-progress';bar.style.cssText='height:100%;background:#4fe3d2;width:0%;transition:width .15s;box-shadow:inset -4px 0 #fff';track.appendChild(bar);card.appendChild(track);el.appendChild(card);document.body.appendChild(el);}
 el.hidden=!text;
 const counts=String(text).match(/(\d+)\s*\/\s*(\d+)/),percent=String(text).match(/(\d+)%/);
 const progress=counts?100*Number(counts[1])/Math.max(1,Number(counts[2])):percent?Number(percent[1]):0;
 const p=Math.max(0,Math.min(100,Number.isFinite(progress)?progress:0));
 document.getElementById('loading-label').textContent=String(text||'').replace(/:?\s*\d+%$/,'');
 document.getElementById('loading-pct').textContent=(counts||percent)?Math.round(p)+'%':'';
 document.getElementById('loading-progress').style.width=p+'%';
};
function scriptValues(text){return [...String(text).matchAll(/(['"])((?:\\.|(?!\1)[^\\\r\n])*)\1/g)].map(m=>m[2]);}
// Carti port: several Nightmare Vision content packs live side by side under content/<PACK>/.
const imageKey=p=>p.replace(/^(?:content\/[^\/]+|assets)\/images\//,'').replace(/\.(png|jpg|jpeg)$/i,'').toLowerCase();
let menuRefs=null;
BFDIWeb.menuAsset=p=>{
 if(!menuRefs){menuRefs=new Set();for(const [key,text] of Object.entries(BFDIWeb.fs.texts)){if(key.includes('/scripts/menus/')||key.includes('/scripts/transitions/'))for(const v of scriptValues(text))if(v.length>2)menuRefs.add(v.toLowerCase());}}
 if(p.endsWith('.mp4')||p.includes('/songs/'))return false;
 if(!p.startsWith('content/'))return !/\/images\/(characters|stages|conanOverworld)\//i.test(p);
 if(/\/(fonts)\//.test(p))return true;
 const image=imageKey(p);
 return [...menuRefs].some(ref=>image===ref||image.startsWith(ref+'/'))||/\/images\/(menus|titleScreen|transition|icons|credits)\//.test(p);
};
BFDIWeb.songPack=song=>{
 const slug=String(song.song).toLowerCase().replaceAll(' ','-');
 for(const p of Object.keys(BFDIWeb.fs.files)){const m=p.match(/^content\/([^\/]+)\/songs\/([^\/]+)\//);if(m&&m[2]===slug)return 'content/'+m[1]+'/';}
 return null;
};
BFDIWeb.plan=song=>{
 const fs=BFDIWeb.fs,slug=String(song.song).toLowerCase().replaceAll(' ','-'),root=BFDIWeb.songPack(song)||'assets/';
 const stage=song.stage||(()=>{try{return JSON.parse(fs.read(root+'songs/'+slug+'/'+slug+'.json')).song.stage;}catch{return '';}})();
 const eventNames=new Set((song.events||[]).flatMap(e=>(e[1]||[]).map(x=>x[0])));
 const noteTypes=new Set();for(const s of song.notes||[])for(const n of s.sectionNotes||[])if(typeof n[3]==='string')noteTypes.add(n[3]);
 for(const [p,t] of Object.entries(fs.texts))if(p.startsWith(root+'songs/'+slug+'/')&&p.endsWith('.json')){
  try{for(const e of JSON.parse(t).song?.events||JSON.parse(t).events||[])for(const item of e[1]||[])eventNames.add(item[0]);}catch{}
 }
 let source=JSON.stringify(song);
 for(const [p,t] of Object.entries(fs.texts)){
  if(p.startsWith(root+'songs/'+slug+'/')||p.startsWith(root+'stages/'+stage+'.')||p.startsWith('assets/stages/'+stage+'.')||p.startsWith(root+'scripts/')||p.startsWith(root+'noteskins/')
   ||((p.startsWith(root+'custom_events/')||p.startsWith('assets/custom_events/'))&&[...eventNames].some(n=>p.includes('/'+n+'.')))
   ||(p.startsWith(root+'custom_notetypes/')&&[...noteTypes].some(n=>p.includes('/'+n+'.'))))source+='\n'+t;
 }
 const values=new Set(scriptValues(source));
 for(const c of [song.player1,song.player2,song.gfVersion,'bf-dead',...values]){
  const key=fs.texts[root+'characters/'+c+'.json']?root+'characters/'+c+'.json':'assets/characters/'+c+'.json';if(fs.texts[key]){source+='\n'+fs.texts[key];for(const v of scriptValues(fs.texts[key]))values.add(v);}
 }
 const refs=[...values].map(s=>s.replace(/^images\//,'').replace(/\.(png|jpg|jpeg)$/i,'').toLowerCase()).filter(s=>s.length>2&&!['characters/','stages/','images/','menus/'].includes(s));
 return Object.keys(fs.files).filter(p=>{
  if(p.endsWith('.ogg'))return p.startsWith(root+'songs/'+slug+'/')||p.startsWith(root+'sounds/')||p.startsWith(root+'music/')||(p.startsWith('assets/sounds/')&&refs.some(r=>p.toLowerCase().endsWith('/'+r+'.ogg')));
  if(!/\.(png|jpg|jpeg)$/i.test(p))return false;
  if(/\/images\/ratings\//.test(p))return true;
  // Pack images are song/stage scenery for this pack's songs; scripts build many paths dynamically.
  if(root.startsWith('content/')&&p.startsWith(root+'images/'))return true;
  if(p.startsWith('content/')||BFDIWeb.menuAsset(p))return false;
  const key=imageKey(p);
  return /\/images\/(noteskins|notesplashes|ratings)\//.test(p)||refs.some(ref=>key===ref||key.startsWith(ref+'/')||key.startsWith(ref));
 });
};
BFDIWeb.videoPaths=song=>{
 const slug=String(song.song).toLowerCase().replaceAll(' ','-'),root=BFDIWeb.songPack(song)||'assets/';
 const texts=Object.entries(BFDIWeb.fs.texts).filter(([p])=>p.startsWith(root+'songs/'+slug+'/')||p.includes('/stages/'+song.stage+'.')||p.startsWith(root+'scripts/')).map(([,t])=>t).join('\n');
 const refs=scriptValues(texts).map(r=>r.replace(/^videos\//,'').replace(/\.mp4$/i,''));
 return Object.keys(BFDIWeb.fs.files).filter(p=>p.endsWith('.mp4')&&(p.startsWith(root)||p.startsWith('assets/'))&&(p.endsWith('/gameovers/'+slug+'.mp4')||refs.some(ref=>p.endsWith('/'+ref+'.mp4'))));
};
// Videos stream into blob URLs with byte progress for the in-game loader (web.LoadingScreen).
// A video that fails, or sends nothing for 20 s, is skipped: BFDIWeb.videoSource then plays it from its URL.
BFDIWeb.preloadVideos=async(song,progress)=>{
 const paths=BFDIWeb.videoPaths(song);
 for(const [path,url] of videos){if(!paths.includes(path)){URL.revokeObjectURL(url);videos.delete(path);}}
 for(const path of paths){
  if(videos.has(path)){progress?.(path,(BFDIWeb.sizes||{})[path]||0,true);continue;}
  const ctrl=new AbortController();let timer=null;const arm=()=>{clearTimeout(timer);timer=setTimeout(()=>ctrl.abort(),20000);};
  try{
   arm();
   const response=await fetch(path,{signal:ctrl.signal});if(!response.ok)throw Error('HTTP '+response.status);
   const reader=response.body.getReader(),chunks=[];let got=0;
   for(;;){const {done,value}=await reader.read();if(done)break;chunks.push(value);got+=value.length;arm();progress?.(path,got,false);}
   videos.set(path,URL.createObjectURL(new Blob(chunks,{type:'video/mp4'})));
  }catch(e){console.warn('Video preload skipped, it will stream instead:',path,String(e));}
  finally{clearTimeout(timer);progress?.(path,(BFDIWeb.sizes||{})[path]||0,true);}
 }
};

const scriptErrors=new Set();
BFDIWeb.reportScriptError=message=>{
 if(scriptErrors.has(message))return false;
 scriptErrors.add(message);console.error(message);
 let el=document.getElementById('script-error-log');
 if(!el){el=document.createElement('pre');el.id='script-error-log';el.hidden=true;document.body.appendChild(el);}
 el.textContent+=message+'\n';return true;
};
const rawExists=BFDIWeb.fs.exists;
BFDIWeb.fs.exists=function(path){return rawExists.call(this,this.canonical(path));};

// Boot options shared with the th2l / choclo ports. Potato sprites: decoded image files (<img>) upload at 1/4 size;
// note skins and splashes stay sharp. Canvases (text, video, generated graphics) are never reduced.
BFDIWeb.potatoSprites=false;BFDIWeb.disableShaders=false;BFDIWeb.potatoTextures=new WeakSet();
BFDIWeb.textureDivisor=image=>{
  if(!BFDIWeb.potatoSprites||!image||!image.buffer)return 1;
  const b=image.buffer,s=b.__srcImage||b.__srcCanvas; // Lime's src is a Haxe property
  if(!s)return 1;
  // image files marked by FunkinAssets (cloned to canvases), or raw <img> files outside note skins / splashes
  const eligible=BFDIWeb.potatoTextures.has(b)||(s.tagName==='IMG'&&!/note|splash|strum|arrow/i.test(s.getAttribute('src')||''));
  if(!eligible)return 1;
  BFDIWeb.potatoCount=(BFDIWeb.potatoCount||0)+1;
  return 4;
};
