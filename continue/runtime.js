(() => {
 const api=window.GrievingWeb={files:{},texts:{},directories:new Set()};
 const desktop=document.createElement('div');desktop.id='virtual-desktop';document.body.prepend(desktop);
 const caption=document.createElement('div');caption.id='virtual-caption';document.body.append(caption);
 let desktopKey='',desktopSize='';
 api.desktopWindow=(active,x,y,w,h,opacity,title)=>{
  const host=document.getElementById('openfl-content');
  const key=[active,x,y,w,h,opacity,title,innerWidth,innerHeight].join('|');
  if(key===desktopKey)return;desktopKey=key;
  document.body.classList.toggle('desktop-active',active);
  if(!active){host.style.cssText='';caption.style.cssText='';if(desktopSize){desktopSize='';window.dispatchEvent(new Event('resize'));}return;}
  const s=Math.min(innerWidth/1920,innerHeight/1080),ox=(innerWidth-1920*s)/2,oy=(innerHeight-1080*s)/2;
  const left=ox+x*s,top=oy+y*s;
  host.style.cssText=`position:absolute!important;left:${left}px!important;top:${top}px!important;width:${w*s}px!important;height:${h*s}px!important;transform:none!important;opacity:${Math.max(0,Math.min(1,opacity))};`;
  const size=[w*s,h*s].join('|');if(size!==desktopSize){desktopSize=size;window.dispatchEvent(new Event('resize'));}
  caption.textContent=(title||'Continue V2').trim();
  caption.style.cssText=`left:${left}px;top:${top-28*s}px;width:${w*s}px;height:${28*s}px;font-size:${14*s}px;opacity:${Math.max(0,Math.min(1,opacity))}`;
 };

 api.videoURLs=new Map();
 api.preloadVideos=async done=>{
  try{
   const paths=Object.keys(api.files).filter(p=>p.endsWith('.mp4'));
   await Promise.all(paths.map(async p=>{if(api.videoURLs.has(p))return;const response=await fetch(p);if(!response.ok)throw Error('Video '+p+': '+response.status);api.videoURLs.set(p,URL.createObjectURL(await response.blob()));}));
   done();
  }catch(e){api.fail(e);}
 };
 api.potatoTextures=new WeakSet();
 api.textureDivisor=image=>api.potatoSprites&&image?.buffer&&api.potatoTextures.has(image.buffer)?4:1;

 api.mobileRevision=0;
 api.mobileLayout='hitboxes';
 api.noteBackgroundOpacity=Math.max(0,Math.min(100,Number(localStorage.getItem('continue-note-background'))||0));
 api.touchControls=false;
 api.setNoteBackgroundOpacity=value=>{
  api.noteBackgroundOpacity=Math.max(0,Math.min(100,Number(value)||0));
  localStorage.setItem('continue-note-background',String(api.noteBackgroundOpacity));
  api.mobileRevision++;
 };
 api.setMobilePreferences=(enabled,layout,opacity,confirm=false)=>{
  api.touchControls=!!enabled;api.mobileLayout='hitboxes';
  localStorage.setItem('continue-mobile-layout',api.mobileLayout);
  localStorage.setItem('continue-touch-controls',String(api.touchControls));
  if(confirm)localStorage.setItem('continue-mobile-choice-confirmed','true');
  document.querySelector('#touch-option').checked=api.touchControls;
  api.setNoteBackgroundOpacity(opacity);
 };
 const originalLog=console.log.bind(console), scriptErrors=new Set();
 console.log=(...args)=>{
  const message=args.map(String).join(' ');
  if(message.includes('|    ERROR')){
   const key=message.replace(/\[\s*\d+:\d+:\d+\s*\|/g,'[');
   if(scriptErrors.has(key))return;
   scriptErrors.add(key);
  }
  originalLog(...args);
 };

 const normalize=p=>String(p).replace(/^[^/:]+:/,'').replaceAll('\\','/').replace(/^\.\//,'').replace(/\/+$/,'');
 let lookup;
 api.canonical=p=>lookup?.get(normalize(p).toLowerCase())||normalize(p);
 api.exists=p=>Object.hasOwn(api.files,api.canonical(p))||api.directories.has(api.canonical(p));
 api.isDirectory=p=>api.directories.has(api.canonical(p));
 api.read=p=>{const key=api.canonical(p);if(Object.hasOwn(api.texts,key))return api.texts[key];throw Error('Missing text '+key)};
 api.readDirectory=p=>api.filesIn(p,false).concat(api.filesIn(p,true));
 api.filesIn=(p,folders)=>{
  p=api.canonical(p).replace(/\/+$/,'')+'/';
  const keys=folders?[...api.directories]:Object.keys(api.files);
  return keys.filter(k=>k.startsWith(p)&&k!==p&&!k.slice(p.length).includes('/')).map(k=>k.slice(p.length));
 };
 api.fail=error=>{
  document.querySelector('#loading').hidden=true;
  const panel=document.querySelector('#error');
  panel.textContent=error?.stack||String(error);panel.hidden=false;
  console.error(error);
 };
 const loaderNodes={};
 let loaderFrame=0,loaderState,loadedBytes=0,totalBytes=0;
 api.loading=(message,count,total,bytes,byteTotal)=>{
  if(bytes!=null){loadedBytes=bytes;totalBytes=byteTotal||0;}
  loaderState={message,count,total};
  if(loaderFrame)return;
  loaderFrame=requestAnimationFrame(()=>{
   loaderFrame=0;
   const {message,count,total}=loaderState;
   for(const id of ['loading','status','progress','load-percent','load-bytes'])
    loaderNodes[id] ||= document.getElementById(id);
   if(message!=null && loaderNodes.loading.hidden)loaderNodes.loading.classList.add("bump");
   loaderNodes.loading.hidden=message==null;
   if(message==null)return;
   loaderNodes.status.textContent=message;
   const ratio=total>0?Math.max(0,Math.min(1,count/total)):0;
   loaderNodes['load-percent'].textContent=Math.floor(ratio*100)+'%';
   loaderNodes['load-bytes'].textContent=(loadedBytes/1048576).toFixed(1)+' / '+(totalBytes/1048576).toFixed(1)+' MB';
   loaderNodes.progress.max=1;
   if(total>0)loaderNodes.progress.value=ratio;else loaderNodes.progress.removeAttribute('value');
  });
 };
 let assetIndex;
 api.plan=song=>{
  if(!assetIndex){
   const keys=Object.keys(api.files),entries=Object.entries(api.texts);
   const menuRefs=entries.filter(([k])=>/^assets\/data\/states\//.test(k)).map(x=>x[1]).join(' ').toLowerCase();
   assetIndex={keys,entries,menuRefs};
  }
  const {keys,entries,menuRefs}=assetIndex;
  const menu=k=>k.endsWith('.png')&&(!/\/images\/(characters|stages|bgs|gameovers|editors)\//i.test(k)||menuRefs.includes(k.replace(/^assets\/images\//,'').slice(0,-4).toLowerCase()));
  if(!song)return keys.filter(k=>menu(k)||(/^assets\/(music|sounds)\//.test(k)&&k.endsWith('.ogg')));
  const folder='assets/songs/'+String(song.meta.name).toLowerCase()+'/';
  let refs=JSON.stringify(song,(key,value)=>key==='notes'?undefined:value)+' "bf-dead" '/* webGameOver: default game-over character, so dying never needs a picture that was not downloaded */+entries.filter(([k])=>(k.toLowerCase().startsWith(folder)&&!k.includes('/charts/'))||/^assets\/data\/(events|scripts|substates|global)/i.test(k)||k==='assets/songs/global.hx').map(x=>x[1]).join(' ');
  // A chart can name a character the mod does not ship: the engine then draws "bf" instead, so that picture must be there too.
  const has=new Set(entries.map(([k])=>k.toLowerCase())),used=(song.strumLines||[]).flatMap(s=>s&&s.characters||[]).concat((song.events||[]).filter(e=>e&&/character/i.test(e.name)).flatMap(e=>(e.params||[]).filter(p=>typeof p==='string'&&p)));
  if(used.some(c=>!has.has('assets/data/characters/'+String(c).toLowerCase()+'.xml')))refs+=' "bf" ';
  const included=new Set();
  for(let pass=0;pass<4;pass++){
   const lower=refs.toLowerCase();
   for(const [key,value] of entries){
    const match=key.match(/^assets\/data\/(?:characters|stages)\/(.+)\.(?:xml|hx)$/i);
    if(match&&(lower.includes('"'+match[1].toLowerCase()+'"')||lower.includes("'"+match[1].toLowerCase()+"'"))&&!included.has(key)){included.add(key);refs+=' '+value;}
   }
  }
  const lower=refs.toLowerCase();
  // Scripted filenames such as path + 'globo' + random(1,4) require their
  // explicitly referenced image folder, not just literal full filenames.
  const stageFolders=Array.from(refs.matchAll(/\bfolder\s*=\s*["']([^"']+)["']/gi),m=>m[1].replace(/\/?$/,'/').toLowerCase());
  const imageFolders=Array.from(refs.matchAll(/["']((?:stages|characters)\/[^"']*\/)["']/gi),match=>match[1].toLowerCase());
  return keys.filter(k=>{
   if(menu(k))return true;
   if(k.endsWith('.ogg'))return !k.startsWith('assets/songs/')||k.toLowerCase().startsWith(folder);
   if(!k.endsWith('.png'))return false;
   const name=k.replace(/^assets\/images\//,'').slice(0,-4).toLowerCase();
   return stageFolders.some(prefix=>name.startsWith(prefix))||imageFolders.some(prefix=>name.startsWith(prefix))||lower.includes(name)||lower.includes(name.split('/').pop())||name.startsWith('stages/'+String(song.stage).toLowerCase()+'/');
  });
 };
 api.init=async()=>{
  const index=await (await fetch('files.json?v='+encodeURIComponent(document.querySelector('meta[name="game-build"]')?.content||''),{cache:'no-cache'})).json();
  api.files=index.files;api.texts=index.texts;
  for(const key of Object.keys(api.files)){
   const parts=key.split('/');parts.pop();
   while(parts.length){api.directories.add(parts.join('/'));parts.pop();}
  }
  lookup=new Map([...Object.keys(api.files),...api.directories].map(k=>[k.toLowerCase(),k]));
  await Promise.all([...document.fonts].map(face=>face.load()));
  const button=document.querySelector('#play');button.disabled=false;button.textContent='Play';

 };
 window.addEventListener('keydown',event=>{
  if(event.key!=='Enter'||event.repeat)return;
  const overlay=document.getElementById('loading');
  if(!overlay.hidden){return;}
  else if(!document.getElementById('start').hidden){const play=document.getElementById('play');if(!play.disabled)play.click();}
 });
 window.addEventListener('error',e=>api.fail(e.error||e.message));
 window.addEventListener('unhandledrejection',e=>api.fail(e.reason));
 if(typeof window.alert!=='function')window.alert=api.fail;
 api.init().catch(api.fail);
 document.querySelector('#play').onclick=()=>{
  const touch=document.querySelector('#touch-option').checked;
  api.touchControls=touch;api.mobileRevision++;
  api.potatoSprites=document.querySelector('#potato-option').checked;
  api.disableShaders=document.querySelector('#shaders-option').checked;
  localStorage.setItem('continue-potato-sprites',String(api.potatoSprites));
  localStorage.setItem('continue-disable-shaders',String(api.disableShaders));
  localStorage.setItem('continue-touch-controls',String(touch));
  document.querySelector('#start').hidden=true;
  lime.embed('CodenameEngine','openfl-content',1280,720,{allowHighDPI:false,parameters:{}});
 };
 document.querySelector('#potato-option').checked=new URLSearchParams(location.search).has('potato')||localStorage.getItem('continue-potato-sprites')==='true';
 document.querySelector('#shaders-option').checked=new URLSearchParams(location.search).get('shaders')==='0'||localStorage.getItem('continue-disable-shaders')==='true';
 document.querySelector('#touch-option').checked=localStorage.getItem('continue-touch-controls')==='true'||matchMedia('(pointer:coarse)').matches;
})();
