import flixel.text.FlxTextBorderStyle;

var redirectStates:Map<FlxState, String> = [
	TitleState => 'menus/Title',
	MainMenuState => 'menus/MainMenu',
	FreeplayState => 'menus/Freeplay',
	StoryMenuState => 'menus/MainMenu'
];

function preStateSwitch() {
	for (stupid => smart in redirectStates)
		if (FlxG.game._requestedState is stupid) {
			FlxG.game._requestedState = new ModState(smart);
		}
}

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["menus/MainMenu"];
function postStateSwitch() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games\nBuild 2 | Dec 26, 2026, 11:26 PM", 16);
	credit.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFFFFF, "right", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	credit.borderSize = 1.25;
	credit.scrollFactor.set();
	credit.setPosition(FlxG.width - credit.width - 10, FlxG.height - credit.height - 8);
	credit.cameras = [cam];
	state.add(credit);
}
