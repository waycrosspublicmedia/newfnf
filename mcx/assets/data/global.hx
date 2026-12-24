import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import funkin.backend.utils.WindowUtils;

var redirectStates:Map<FlxState, String> = [
    FreeplayState => "mcx/FreeplayState"
];

function new()
{
    WindowUtils.winTitle = "Friday Night Funkin' - Come Out To Play";

    FlxG.save.data.freeplayChar ??= 'bf'; // either bf or mcx
}

function preStateSwitch()
{
    FlxSprite.defaultAntialiasing = Options.antialiasing;
    FlxG.camera.bgColor = FlxColor.BLACK;
    
    for (redirectState in redirectStates.keys())
    	if (Std.isOfType(FlxG.game._requestedState, redirectState))
    	    FlxG.game._requestedState = new ModState(redirectStates.get(redirectState));
}

function destroy()
{
    WindowUtils.winTitle = "Friday Night Funkin' - Codename Engine";
}

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = [];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 20 - 2026-12-23 17:07", 16);
	credit.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFFFFF, "right", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	credit.borderSize = 1.25;
	credit.scrollFactor.set();
	credit.setPosition(FlxG.width - credit.width - 10, FlxG.height - credit.height - 8);
	credit.cameras = [cam];
	state.add(credit);
}

function postStateSwitch() {
	webPortCredit();
}
