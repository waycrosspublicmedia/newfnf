import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
importScript("data/scripts/fpsCounter");
importScript("data/scripts/HandlerPreloadVideos");
function new() {
	if(!FlxG.save.data.EEPvfpsCounter == null) FlxG.save.data.EEPvfpsCounter = true;
}
function preStateSwitch() {
    FlxG.camera.bgColor = FlxColor.BLACK;

    @:privateAccess
	if (_nextResolution != null && (FlxG.initialWidth != _nextResolution.width || FlxG.initialHeight != _nextResolution.height)) {
		Main.scaleMode.updateGameSize(FlxG.initialWidth = _nextResolution.width, FlxG.initialHeight = _nextResolution.height);
		_nextResolution = {width: 1280, height: 960};
	}
}

var _nextResolution = {width: 1280, height: 960};
public static function resizeGame(width:Int, height:Int) {
	_nextResolution = {width: width, height: height}
}

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["MainMenu"];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 15 - 2026-12-23 17:01", 16);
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
