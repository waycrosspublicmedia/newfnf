(() => {
 // Web port (Dustin): Haxe inlines Math.isNaN/isFinite on JS, so scripts calling them found undefined.
 if(!Math.isNaN)Math.isNaN=v=>Number.isNaN(+v);
 if(!Math.isFinite)Math.isFinite=v=>Number.isFinite(+v);
 // HScript calls Haxe array methods dynamically; JavaScript arrays need equivalents.
 const arrayCompat={
  remove(value){const index=this.indexOf(value);if(index<0)return false;this.splice(index,1);return true;},
  contains(value){return this.indexOf(value)>=0;},
  insert(position,value){this.splice(position,0,value);},
  copy(){return this.slice();},
  resize(length){this.length=Math.max(0,length|0);},
  iterator(){let index=0,array=this;return {hasNext:()=>index<array.length,next:()=>array[index++]};}
 };
 for(const [name,method] of Object.entries(arrayCompat))if(!Array.prototype[name])
  Object.defineProperty(Array.prototype,name,{value:method,writable:true,configurable:true,enumerable:false});

 const api=window.GrievingWeb={files:{},texts:{},directories:new Set()};
 api.potatoTextures=new WeakSet();
 api.textureDivisor=image=>api.potatoSprites&&image?.buffer&&api.potatoTextures.has(image.buffer)?4:1;

 api.mobileRevision=0;
 api.mobileLayout=localStorage.getItem('mcm-mobile-layout')||'hitboxes';
 api.noteBackgroundOpacity=Math.max(0,Math.min(100,Number(localStorage.getItem('mcm-note-background'))||0));
 api.touchControls=false;
 api.setNoteBackgroundOpacity=value=>{
  api.noteBackgroundOpacity=Math.max(0,Math.min(100,Number(value)||0));
  localStorage.setItem('mcm-note-background',String(api.noteBackgroundOpacity));
  api.mobileRevision++;
 };
 api.setMobilePreferences=(enabled,layout,opacity,confirm=false)=>{
  api.touchControls=!!enabled;api.mobileLayout=layout==='notes'?'notes':'hitboxes';
  localStorage.setItem('mcm-mobile-layout',api.mobileLayout);
  localStorage.setItem('mcm-touch-controls',String(api.touchControls));
  if(confirm)localStorage.setItem('mcm-mobile-choice-confirmed','true');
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
 api.songDifficulty=name=>{
  const prefix='assets/songs/'+String(name).toLowerCase()+'/charts/';
  const charts=Object.keys(api.files).filter(k=>k.toLowerCase().startsWith(prefix)&&k.endsWith('.json'));
  const requested=new URLSearchParams(location.search).get('difficulty')||'hard';
  return (charts.find(k=>k.slice(prefix.length,-5).toLowerCase()===requested.toLowerCase())||charts[0]||prefix+'hard.json').slice(prefix.length,-5);
 };
 let assetIndex;
 api.plan=song=>{
  if(!assetIndex){
   const keys=Object.keys(api.files),entries=Object.entries(api.texts);
   const menuRefs=entries.filter(([k])=>/^assets\/data\/(?:states\/|scripts\/|global\.)/.test(k)).map(x=>x[1]).join(' ').toLowerCase();
   assetIndex={keys,entries,menuRefs};
  }
  const {keys,entries,menuRefs}=assetIndex;
  const menu=k=>{
   if(!k.toLowerCase().endsWith('.png')||api.isLazy(k))return false;
   if(!/\/images\/(characters|stages|bgs|gameovers|editors)\//i.test(k))return true;
   const name=k.replace(/^assets\/images\//,'').slice(0,-4).toLowerCase(),parts=name.split('/');
   const folder=parts.slice(0,-1).join('/'),leaf=parts.at(-1),folderLeaf=parts.at(-2);
   const quoted=value=>menuRefs.includes('"'+value+'"')||menuRefs.includes("'"+value+"'");
   // Web port (Dustin): menus name songs ("cornered", "you-are"), which matched whole character and stage folders;
   // those are only boot-loaded when a menu script names the image's path, otherwise they load with their song.
   if(/^(characters|stages)\//.test(name))return menuRefs.includes(name);
   return menuRefs.includes(name)||quoted(leaf)||(parts.length>2&&(menuRefs.includes(folder)||quoted(folderLeaf)));
  };
  if(!song)return keys.filter(k=>menu(k)||(/^assets\/(music|sounds)\//.test(k)&&k.endsWith('.ogg')));
  const folder='assets/songs/'+String(song.meta.name).toLowerCase()+'/';
  // Web port (Dustin): global scripts name every song, so folder/leaf matches against them pulled every song's
  // characters and stages into each song (~150 MB). Those loose matches use only the song's own files ("own");
  // exact image paths named anywhere (refs) still count.
  let own=JSON.stringify(song,(key,value)=>key==='notes'?undefined:value)+' "bf-dead" '/* webGameOver: default game-over character, so dying never needs a picture that was not downloaded */+entries.filter(([k])=>k.toLowerCase().startsWith(folder)&&!k.includes('/charts/')).map(x=>x[1]).join(' ');
  let refs=own+' '+entries.filter(([k])=>/^assets\/data\/(events|scripts|substates|global)/i.test(k)||k==='assets/songs/global.hx').map(x=>x[1]).join(' ');
  // A chart can name a character the mod does not ship: the engine then draws "bf" instead, so that picture must be there too.
  const has=new Set(entries.map(([k])=>k.toLowerCase())),used=(song.strumLines||[]).flatMap(s=>s&&s.characters||[]).concat((song.events||[]).filter(e=>e&&/character/i.test(e.name)).flatMap(e=>(e.params||[]).filter(p=>typeof p==='string'&&p)));
  if(used.some(c=>!has.has('assets/data/characters/'+String(c).toLowerCase()+'.xml')))refs+=' "bf" ';
  const included=new Set();
  for(let pass=0;pass<4;pass++){
   const lower=own.toLowerCase(); // Web port (Dustin): own files only (see above)
   for(const [key,value] of entries){
    const match=key.match(/^assets\/data\/(?:characters|stages)\/(.+)\.(?:xml|hx)$/i);
    if(match&&(lower.includes('"'+match[1].toLowerCase()+'"')||lower.includes("'"+match[1].toLowerCase()+"'"))&&!included.has(key)){included.add(key);refs+=' '+value;own+=' '+value;}
   }
  }
  const lower=refs.toLowerCase(),ownLower=own.toLowerCase();
  // Scripted filenames such as path + 'globo' + random(1,4) require their
  // explicitly referenced image folder, not just literal full filenames.
  const stageFolders=Array.from(refs.matchAll(/\bfolder\s*=\s*["']([^"']+)["']/gi),m=>m[1].replace(/\/?$/,'/').toLowerCase());
  const imageFolders=Array.from(refs.matchAll(/["']((?:stages|characters)\/[^"']*\/)["']/gi),match=>match[1].toLowerCase());
  return keys.filter(k=>{
   if(menu(k))return true;
   if(k.endsWith('.ogg'))return !k.startsWith('assets/songs/')||k.toLowerCase().startsWith(folder);
   if(!k.toLowerCase().endsWith('.png'))return false;
   const name=k.replace(/^assets\/images\//,'').slice(0,-4).toLowerCase();
   const atlasFolder=name.includes('/')?name.slice(0,name.lastIndexOf('/')):'';
   return (atlasFolder.includes('/') && (ownLower.includes(atlasFolder)||ownLower.includes(atlasFolder.split('/').pop())))||stageFolders.some(prefix=>name.startsWith(prefix))||imageFolders.some(prefix=>name.startsWith(prefix))||lower.includes(name)||ownLower.includes(name.split('/').pop())||name.startsWith('stages/'+String(song.stage).toLowerCase()+'/');
  });
 };
 // Web port (Dustin): images only one menu screen uses are not part of the boot download; the screen loads them
 // when it opens (AssetLoader.stateNeedsLoad / statePlan). Songs also pick them up if their scripts name them.
 // Web port (MCM): the main menu also draws freeplay doors, so menus/freeplay is boot-loaded.
 api.lazyPrefixes=['assets/images/menus/story/','assets/images/menus/covers/','assets/images/menus/shop/','assets/images/menus/eggroom/','assets/images/gallery/','assets/images/overworldscrapped/'];
 api.isLazy=k=>{const l=k.toLowerCase();return api.lazyPrefixes.some(p=>l.startsWith(p));};
 api.statePlan=name=>{
  if(!assetIndex)api.plan(null);
  const {keys,entries}=assetIndex;
  const base=('assets/data/states/'+name).toLowerCase(),dir=base.slice(0,base.lastIndexOf('/')+1);
  const own=entries.filter(([k])=>{const l=k.toLowerCase();return l===base+'.hx'||(dir!=='assets/data/states/'&&l.startsWith(dir));});
  let refs=own.map(x=>x[1]).join(' ').toLowerCase();
  for(const [k,v] of entries){const m=k.toLowerCase().match(/^assets\/data\/scripts\/(.+)\.hx$/);if(m&&refs.includes(m[1].split('/').pop()))refs+=' '+v.toLowerCase();}
  return keys.filter(k=>{
   if(!api.isLazy(k)||!k.toLowerCase().endsWith('.png'))return false;
   const name=k.replace(/^assets\/images\//,'').slice(0,-4).toLowerCase(),parts=name.split('/');
   const folder=parts.slice(0,-1).join('/'),leaf=parts.at(-1);
   const quoted=v=>refs.includes('"'+v+'"')||refs.includes("'"+v+"'");
   return refs.includes(name)||quoted(leaf)||refs.includes(folder+'/')||refs.includes(folder+'"')||refs.includes(folder+"'");
  });
 };
 let menuAssets;
 api.keepMenuAsset=path=>{if(!menuAssets)menuAssets=new Set(api.plan(null));return menuAssets.has(api.canonical(path));};

 api.logicalBitmaps=new WeakMap();
 api.restoreLogicalImage=(bitmap,path)=>{
  const spec=api.logicalImages?.[api.canonical(path)];
  if(!spec || !bitmap?.image || api.logicalBitmaps.has(bitmap))return bitmap;
  bitmap.__resize(spec.width,spec.height);
  bitmap.image.width=spec.width;bitmap.image.height=spec.height;
  api.logicalBitmaps.set(bitmap,spec);
  return bitmap;
 };

 api.init=async()=>{
  const index=await (await fetch('files.json?v='+encodeURIComponent(document.querySelector('meta[name="game-build"]')?.content||''),{cache:'no-cache'})).json();
  api.files=index.files;api.texts=index.texts;api.logicalImages=JSON.parse(api.texts['assets/data/web-logical-images.json']||'{}');
  for(const key of Object.keys(api.files)){
   const parts=key.split('/');parts.pop();
   while(parts.length){api.directories.add(parts.join('/'));parts.pop();}
  }
  lookup=new Map([...Object.keys(api.files),...api.directories].map(k=>[k.toLowerCase(),k]));
  await Promise.all([...document.fonts].map(face=>face.load().catch(e=>console.warn("Font not loaded: "+face.family,e))));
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
  localStorage.setItem('mcm-potato-sprites',String(api.potatoSprites));
  localStorage.setItem('mcm-disable-shaders',String(api.disableShaders));
  localStorage.setItem('mcm-touch-controls',String(touch));
  document.querySelector('#start').hidden=true;
  lime.embed('CodenameEngine','openfl-content',1280,720,{allowHighDPI:false,parameters:{}});
 };
 document.querySelector('#potato-option').checked=new URLSearchParams(location.search).has('potato')||localStorage.getItem('mcm-potato-sprites')==='true';
 document.querySelector('#shaders-option').checked=new URLSearchParams(location.search).get('shaders')==='0'||localStorage.getItem('mcm-disable-shaders')==='true';
 document.querySelector('#touch-option').checked=localStorage.getItem('mcm-touch-controls')==='true'||matchMedia('(pointer:coarse)').matches;
})();
