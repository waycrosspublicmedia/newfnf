import openfl.display.BlendMode;
var white:FlxSprite=null;
var whitecam:FlxCamera=null;
function onEvent(e){
 if(e.event.name!='lightflash')return;
 var alpha=Std.parseFloat(Std.string(e.event.params[0]));
 var duration=Std.parseFloat(Std.string(e.event.params[1]));
 if(alpha!=alpha)alpha=0.1;
 if(duration!=duration)duration=1;
 alpha=Math.max(0,Math.min(1,alpha));duration=Math.max(0,duration);
 if(whitecam==null){
  whitecam=new FlxCamera();whitecam.bgColor=0;FlxG.cameras.add(whitecam,false);
  white=new FlxSprite().makeGraphic(1,1,FlxColor.WHITE);
  white.scale.set(FlxG.width,FlxG.height);white.updateHitbox();white.scrollFactor.set();
  white.cameras=[whitecam];white.blend=BlendMode.ADD;white.active=false;white.alpha=0;add(white);
 }
 FlxTween.cancelTweensOf(white);
 white.alpha=Math.max(white.alpha,alpha);whitecam.visible=duration>0 && alpha>0;
 if(duration<=0){white.alpha=0;return;}
 FlxTween.tween(white,{alpha:0},duration,{ease:FlxEase.linear,onComplete:function(_){whitecam.visible=false;}});
}
function destroy(){
 if(white!=null)FlxTween.cancelTweensOf(white);
 if(whitecam!=null && FlxG.cameras.list.contains(whitecam))FlxG.cameras.remove(whitecam,true);
 whitecam=null;
}
