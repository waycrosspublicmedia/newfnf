import funkin.backend.utils.WindowUtils;
import funkin.backend.system.framerate.Framerate;
import lime.graphics.Image;

var redirectStates:Map<FlxState, String> = [
	TitleState => "oddities-title",
	MainMenuState => "menu",
	FreeplayState => "freeplay"
];

function preStateSwitch() {
    FlxG.game.setFilters([]);
	for (redirectState in redirectStates.keys()) 
		if (Std.isOfType(FlxG.game._requestedState, redirectState)) 
			FlxG.game._requestedState = new ModState(redirectStates.get(redirectState));
}

function new(){
    windowShit('Internet Oddities');

	if (FlxG.save.data.rainbow == null) FlxG.save.data.rainbow = true;
    if (FlxG.save.data.flashing == null) FlxG.save.data.flashing = true;
}

function windowShit(title:String, ?icon) WindowUtils.winTitle = window.title = title;

function preStateCreate(){if(Framerate.codenameBuildField!=null)Framerate.codenameBuildField.text="";}
public static function oddityTapPoint(tap:Dynamic){
 var c=FlxG.camera;var dx=tap.x-FlxG.width/2,dy=tap.y-FlxG.height/2;
 var r=c.angle*Math.PI/180;
 return FlxPoint.get(c.scroll.x+(dx*Math.cos(r)+dy*Math.sin(r))/c.zoom+FlxG.width/2,c.scroll.y+(-dx*Math.sin(r)+dy*Math.cos(r))/c.zoom+FlxG.height/2);
}
