import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import hxvlc.util.Handle;
import lime.graphics.Image;
import funkin.backend.utils.WindowUtils;
import funkin.savedata.FunkinSave;
if (FunkinSave.getSongHighscore("Humiliation", "HARD").score > 0) FlxG.save.data.randomActive = true; else FlxG.save.data.randomActive = false;

public static var previousTransitionTime:Float = 0;
public static var optionMenuReturn:Bool = false;
public static var randomlandTransition:Bool = false;
public static var windowResized:Bool = false;
public static var lastSongPlayed:Int = 0;
public static var playedDripWad:Bool = false;
public static var inIntro:Bool = true;
public static var finishedSong:Bool = false;
public static var introMusic = FlxG.sound.load(Paths.music('freakyMenuIntro'));
introMusic.persist = true;

function new(){
    if (FlxG.save.data.mcm_nocountdown == null)
		FlxG.save.data.mcm_nocountdown = false;

    Handle.init([]);
}

var redirectStates:Map<FlxState, String> = [
    TitleState => (FlxG.save.data.randomActive ? "MCMTitleState2" : "MCMTitleState"),
    MainMenuState => "MCMMainMenuState",
	FreeplayState => "MCMFreeplayState",
];

function preStateSwitch() {
    if (windowResized && !(FlxG.game._requestedState is PlayState)) { // Web port: back to 1280x720 after Propaganda
        FlxG.initialWidth = FlxG.width = 1280; FlxG.initialHeight = FlxG.height = 720;
        windowResized = false;
        FlxG.game.onResize(null);
        webSizeRestored = true;
    }
	WindowUtils.winTitle = window.title = "Mistful Crimson Morning";
    // Web port: removed window.setIcon(...) (a browser tab has no window icon)
    // Web port: removed the FPS-overlay build label (no such field on the web build)
    FlxG.camera.bgColor = 0xFF000000;
    if ((FlxG.game._state is PlayState) && (FlxG.game._requestedState is FreeplayState) && !FlxG.save.data.randomActive) 
        FlxG.game._requestedState = new ModState('MCMMainMenuState');
    for (redirectState in redirectStates.keys())
        if (FlxG.game._requestedState is redirectState)
            FlxG.game._requestedState = new ModState(redirectStates.get(redirectState));
}

var webSizeRestored = false; // Web port
function preStateCreate(state) {
    if (!webSizeRestored) return;
    webSizeRestored = false;
    for (cam in FlxG.cameras.list) cam.setSize(FlxG.width, FlxG.height);
}

function destroy() WindowUtils.winTitle = window.title = "Friday Night Funkin' - Codename Engine";


// (Dev / Debug controls, make sure these are commented-out before release.)

/*
function update(elapsed) {
	if (FlxG.keys.justPressed.T && FlxG.keys.justPressed.Y)
		FlxG.switchState(new ModState("MCMTitleState2"));

    if (FlxG.keys.justPressed.F5) FlxG.resetState();
}
*/

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["MCMMainMenuState"];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 35 - 2026-12-23 17:18", 16);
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
