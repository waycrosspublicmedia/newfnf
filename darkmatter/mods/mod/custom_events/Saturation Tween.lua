function onSongStart()
 if not shadersEnabled then close(); return end
 runHaxeCode([[
 import shaders.ColorSwap;
 var webColorSwap=new ColorSwap();
 var webSaturation={value:0.0};
 var webSatTween=null;
 function webClearSaturation(){
  var filters=game.camGame.flashSprite.filters;
  if(filters!=null)game.camGame.setFilters([for(f in filters) if(f.shader!=webColorSwap.shader) f]);
 }
 function webSetSaturation(value,duration){
  if(webSatTween!=null)webSatTween.cancel();
  var filters=game.camGame.flashSprite.filters;
  if(filters==null)filters=[];
  var found=false;for(f in filters)if(f.shader==webColorSwap.shader)found=true;
  if(!found){filters.push(new ShaderFilter(webColorSwap.shader));game.camGame.setFilters(filters);}
  webSatTween=FlxTween.tween(webSaturation,{value:value},Math.max(0.0001,duration/game.playbackRate),{
   onUpdate:function(t){webColorSwap.shader.uTime.value[1]=webSaturation.value;},
   onComplete:function(t){webColorSwap.shader.uTime.value[1]=value;if(Math.abs(value)<0.001)webClearSaturation();}
  });
 }
 ]])
end
function onEvent(n,v1,v2)
 if n=='Saturation Tween' and shadersEnabled then runHaxeFunction('webSetSaturation',{tonumber(v1) or 0,tonumber(v2) or 0}) end
end
