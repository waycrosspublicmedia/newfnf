import funkin.backend.MusicBeatTransition;
import funkin.backend.utils.WindowUtils;
static var redirectStates:Map<FlxState,String>=[TitleState=>'title',MainMenuState=>'main',StoryMenuState=>'story',FreeplayState=>'freeplay'];
function preStateSwitch(){
 FlxG.game.setFilters([]);
 WindowUtils.winTitle=window.title='FNF: Meet the Simpsons!';
 MusicBeatTransition.script='';
 FlxG.mouse.enabled=FlxG.mouse.visible=true;
 FlxG.mouse.useSystemCursor=false;
 FlxG.mouse.load(Paths.image('actualCursor'));
 for(state in redirectStates.keys())if(Std.isOfType(FlxG.game._requestedState,state))FlxG.game._requestedState=new ModState(redirectStates.get(state));
}
public static function centerOnSprite(a:FlxSprite,b:FlxSprite){a.x=b.x+(b.width-a.width)/2;a.y=b.y+(b.height-a.height)/2;}
