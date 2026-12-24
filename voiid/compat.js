(() => {
const api=BFDIWeb,fs=api.fs;
const symbols=new Map();
api.potatoTextures=new WeakSet();
api.textureDivisor=image=>image?.buffer &&
  (api.potatoTextures.has(image.buffer) || image.buffer.__srcImage)
  ? (api.potatoSprites ? 4 : 2)
  : 1;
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

const bare=p=>String(p).replace(/^[^/:]+:/,'');
const canon=fs.canonical;
fs.canonical=p=>canon(bare(p));
api.plan=song=>{
 const keys=Object.keys(fs.files),slug=String(song.song).toLowerCase();
 const entries=Object.entries(fs.texts);
 const texts=entries.filter(([k])=>k.toLowerCase().includes('/song data/'+slug+'/')||k.includes('/globalScripts/')||k.includes('/event data/')||k.includes('/arrow types/')||(song.modchartPath&&k.toLowerCase().endsWith('/'+String(song.modchartPath).toLowerCase()+'.lua')));
 let refs=JSON.stringify([song.player1,song.player2,song.gf,song.stage,song.events])+texts.map(x=>x[1]).join(' ');
 const stages=new Set([String(song.stage).toLowerCase()]);
 const stageNames=new Set(keys.filter(k=>k.startsWith('assets/stages/images/')).map(k=>k.split('/')[3].toLowerCase()));
 for(const name of stageNames)if(refs.toLowerCase().includes('"'+name+'"')||refs.toLowerCase().includes("'"+name+"'"))stages.add(name);
 for(const [key,value] of entries)if(key.includes('/stage data/')&&stages.has(key.split('/').pop().split('.')[0].toLowerCase()))refs+=' '+value;
 const ids=new Set(['bf','bf-dead','dad','gf','empty',song.player1,song.player2,song.gf].filter(Boolean).map(x=>String(x).toLowerCase()));
 const sheets=new Set(),expanded=new Set();
 for(let pass=0;pass<8;pass++){
  const lower=refs.toLowerCase();
  for(const [key,value] of entries){
   const match=key.match(/\/character data\/([^/]+)\/config\.json$/i);
   if(!match)continue;
   const id=match[1].toLowerCase();
   if(expanded.has(id))continue;
   if(!ids.has(id)&&!(id.startsWith("optimized_")&&ids.has(id.slice(10)))&&!lower.includes('"'+id+'"')&&!lower.includes("'"+id+"'"))continue;
   try{const data=JSON.parse(value);if(data.imagePath)sheets.add(String(data.imagePath).toLowerCase());expanded.add(id);ids.add(id);refs+=' '+value;}catch{}
  }
 }
 const lower=refs.toLowerCase();
 const sheetPaths=[...sheets];
 return keys.filter(k=>{
  const l=k.toLowerCase();
  if(l.endsWith('.ogg'))return l.startsWith('assets/shared/') || l.startsWith('assets/stages/');
  if(!l.endsWith('.png'))return false;
  if(l.startsWith('assets/stages/images/'))return stages.has(l.split('/')[3]);
  if(!l.startsWith('assets/shared/images/'))return false;
  const image=l.slice('assets/shared/images/'.length,-4);
  if(!image.startsWith('characters/'))return true;
  const char=image.slice(11);
  return sheetPaths.some(s=>char===s||char.startsWith(s+'/'))||lower.includes('"'+image+'"')||lower.includes("'"+image+"'");
 }).map(k=>k.split('/')[1]+':'+k);
};
})();


BFDIWeb.registerNative=(L,name,fn,types)=>{
 const api=BFDIWeb,lua=api.lua;
 lua.lua_pushcfunction(L,state=>{
  try{
   const args=[];
   for(let i=1;i<=lua.lua_gettop(state);i++){
    let v=api.fromLua(state,i);
    const type=types[i-1];
    if(v!=null){
     if(type==='integer'||type==='number'){
      const n=Number(v);v=Number.isFinite(n)?(type==='integer'?Math.trunc(n):n):0;
     }else if(type==='string')v=String(v);
    }
    args.push(v);
   }
   const result=fn(...args);
   if(result===undefined)return 0;
   api.toLua(state,result);return 1;
  }catch(e){
   lua.lua_pushstring(state,api.str(name+': '+String(e)));return lua.lua_error(state);
  }
 });
 lua.lua_setglobal(L,api.keyStr(name));
};
