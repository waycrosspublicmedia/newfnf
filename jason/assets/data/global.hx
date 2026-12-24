import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import haxe.io.Path;
import funkin.backend.system.framerate.Framerate;
import funkin.backend.utils.NativeAPI;

import funkin.menus.TitleState;
import funkin.backend.scripting.ModState;
import funkin.backend.system.Controls;
import openfl.system.Capabilities;
import funkin.backend.MusicBeatTransition;
import funkin.backend.MusicBeatState;
import funkin.editors.charter.Charter;
import openfl.text.TextFormat;
import openfl.text.TextField;
import openfl.display.Sprite;
import funkin.backend.utils.WindowUtils;
import lime.app.Application;
import lime.graphics.Image;

import funkin.backend.system.modules.FunkinCache;
import openfl.text.TextFieldAutoSize;

static var loadingShown:Bool = false;

FlxG.mouseControls = FlxG.mouse.enabled = FlxG.mouse.visible = true;
FlxG.mouse.useSystemCursor = true;

function new(){
    FunkinCache.instance.clearSecondLayer();
    Framerate.debugMode = 0;
    window.setIcon(Image.fromBytes(Assets.getBytes(Paths.image('icon'))));
    NativeAPI.setWindowBorderColor("Friday Night Funkin'", FlxColor.WHITE, true, false);
}


function preStateSwitch() {
    WindowUtils.winTitle = window.title = "Friday Night Funkin': Kade Engine";
    if (!loadingShown && Std.isOfType(FlxG.game._requestedState, TitleState)) {
        loadingShown = true;
        FlxG.game._requestedState = new ModState("LoadingState");
    }
}

function update(elapsed) {
    Framerate.memoryCounter.visible = false;
    Framerate.codenameBuildField.visible = false;
    Framerate.fpsCounter.visible = false;
}

FlxG.enableAntialiasing = true;

function destroy() {
    resizeWindow(1280, 720);
    FlxG.sound.soundTrayEnabled = false;
    FlxG.enableAntialiasing = true;
    Framerate.instance.visible = true;
    Main.instance.removeChild(fpsText);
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
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 12 - 2026-12-23 17:18", 16);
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
