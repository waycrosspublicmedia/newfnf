import hxvlc.flixel.FlxVideoSprite;
var video:FlxVideoSprite;
var vidPlaying:Bool = false;
function postCreate(){
 video=new FlxVideoSprite();
 video.cameras=[camHUD];video.scrollFactor.set();video.visible=false;video.autoVolumeHandle=true;
 video.bitmap.onFormatSetup.add(function(){video.setGraphicSize(FlxG.width,FlxG.height);video.updateHitbox();});
 video.bitmap.onEndReached.add(function(){vidPlaying=false;remove(video);video.destroy();video=null;});
 video.load(Paths.video("ending_cutscene"));add(video);
}
function onEvent(event){
 if(event.event.name=="Cutscene" && video!=null){vidPlaying=true;video.visible=true;video.play();}
}
function onSubstateOpen(event){if(Std.isOfType(event.substate,PauseSubState) && vidPlaying && video!=null)video.pause();}
function onSubstateClose(event){if(Std.isOfType(event.substate,PauseSubState) && vidPlaying && video!=null)video.resume();}
function onFocusLost(){if(vidPlaying && video!=null)video.pause();}
function onFocus(){if(vidPlaying && video!=null && !paused)video.resume();}
