import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import funkin.backend.utils.WindowUtils;
import lime.graphics.Image;
import funkin.backend.system.framerate.Framerate;
import openfl.text.TextFormat;
import openfl.text.TextField;
import funkin.backend.MusicBeatTransition;
import funkin.backend.utils.DiscordUtil;
import funkin.game.GameOverSubstate;
import openfl.Lib;
import openfl.display.Sprite;

import funkin.backend.MusicBeatState;
import openfl.Lib;
import funkin.backend.utils.NativeAPI;
import flixel.util.FlxColor;
import flixel.group.FlxTypedSpriteGroup;

// // libraries
// import funkin.backend.utils.WindowUtils;
// import lime.graphics.Image;
// // variables
// static var catbotEnabled:Bool = false;
static var titleInitialized:Bool = false;
public static var cursor = Assets.getBitmapData(Paths.image('cursor'));

FlxG.mouseControls = FlxG.mouse.enabled = FlxG.mouse.visible = true;
FlxG.mouse.load(cursor, 0.2);
FlxG.mouse.useSystemCursor = false;
static var redirectStatesNN:Map<FlxState, String> = [
	MainMenuState => 'nermal/MainMenuState',
	StoryMenuState => 'nermal/MainMenuState',
	FreeplayState => 'nermal/FreeplayState',
	TitleState => 'nermal/TitleState'
];

// soundbar shit wow
var STBar:FlxSprite;
var BarShown:Bool;
var dingDone:Bool = false;
var BarShownTimer = new FlxTimer();
var STCam:FlxCamera;
var STGroup;

function new() {
	solidSprite = new Sprite();
	solidSprite.graphics.beginFill(0x00000000);
	solidSprite.graphics.drawRect(0, 0, 100, 100);
	solidSprite.graphics.endFill();
	solidSprite.alpha = 0.5;
	solidSprite.x = 10;
	solidSprite.y = 5;
	Main.instance.addChild(solidSprite);

	fpsText = new TextField();
	fpsText.defaultTextFormat = new TextFormat(Paths.getFontName(Paths.font('VCR.ttf')), 13, 0xffffff);
	fpsText.height = 30;
	fpsText.selectable = false;
	fpsText.x = 10;
	fpsText.y = 5;
	Main.instance.addChild(fpsText);
	// SAVE DATA GOES HERE

	BarShown = false;

	// SAVEDATA
	FlxG.save.data.mainWeekBeaten = true;
	if (FlxG.save.data.useOldNotes == null)
		FlxG.save.data.useOldNotes = false;
	if (FlxG.save.data.pussyMode == null)
		FlxG.save.data.pussyMode = false;
	if (FlxG.save.data.mechanicWarning == null)
		FlxG.save.data.mechanicWarning = true;
	if (FlxG.save.data.lowresTV == null)
		FlxG.save.data.lowresTV = false;
	if (FlxG.save.data.regularMouse == null)
		FlxG.save.data.regularMouse = false;
}

function preStateSwitch() {
	FlxG.mouse.visible = true;
	WindowUtils.winTitle = window.title = "Nermal Nermal Nermallin'";
	MusicBeatTransition.script = "data/states/transition";
	Framerate.instance.visible = false;
	FlxG.sound.soundTrayEnabled = false;
	BarShown = false;
	for (redirectState in redirectStatesNN.keys())
		if (Std.isOfType(FlxG.game._requestedState, redirectState))
			FlxG.game._requestedState = new ModState(redirectStatesNN.get(redirectState));
}

function postStateSwitch() {
	webPortCredit(); // Web port: Diesmos port credit
	STGroup = new FlxTypedSpriteGroup();

	STBar = new FlxSprite(0, 20);
	STBar.frames = Paths.getSparrowAtlas("soundtray/SOUNDTRAY");
	STBar.animation.addByPrefix("soundtray", "soundtray", 24, true);
	STBar.animation.play("soundtray", true);
	STBar.animation.stop();
	STBar.scale.set(0.8, 0.8);
	STBar.updateHitbox();
	STBar.screenCenter(0x01);
	STGroup.add(STBar);

	FlxG.state.add(STGroup);

	STCam = new FlxCamera();
	STCam.bgColor = 0;
	FlxG.cameras.add(STCam, false);

	STGroup.camera = STCam;
}

function update(elapsed) {
	Framerate.memoryCounter.visible = false;
	Framerate.codenameBuildField.visible = false;
	Framerate.fpsCounter.visible = false;

	fpsText.text = 'FPS: ' + Framerate.fpsCounter.fpsNum.text + ' ~ ' + 'MEMORY: ' + Framerate.memoryCounter.memoryText.text
		+ Framerate.memoryCounter.memoryPeakText.text;
	fpsText.setTextFormat(fpsText.defaultTextFormat);
	fpsText.width = fpsText.textWidth + 10;
	setSize(fpsText.width - 5, fpsText.height - 13);

	if (Framerate.debugMode == 0)
		Framerate.debugMode = 1;

	STBar.animation.curAnim.curFrame = FlxMath.roundDecimal(FlxG.sound.volume * 10, 0);
	STBar.alpha = BarShown ? 1 : 0;

	if (FlxG.keys.anyJustReleased(FlxG.sound.volumeUpKeys)
		|| FlxG.keys.anyJustReleased(FlxG.sound.volumeDownKeys)
		|| FlxG.keys.anyJustReleased(FlxG.sound.muteKeys)) {
		if (FlxG.sound.volume != 1)
			FlxG.sound.play(Paths.sound("bite" + FlxG.random.int(1, 3)));
		if (FlxG.sound.volume < 0.9)
			dingDone = false;
		if (FlxG.sound.volume >= 0.9 && dingDone == false) {
			FlxG.sound.play(Paths.sound('ding'));
			dingDone = true;
		}
		BarShown = true;
		STBar.y = 20;
		BarShownTimer.cancel();
		BarShownTimer.start(2, () -> {
			FlxTween.tween(STBar, {y: -200}, 0.2, {
				onComplete: () -> {
					BarShown = false;
				}
			});
		});
	}

	// trace(FlxG.sound.volume*10);
}

function setSize(width, height) {
	solidSprite.graphics.clear();
	solidSprite.graphics.beginFill(0x242424);
	solidSprite.graphics.drawRect(0, 0, width, height);
	solidSprite.graphics.endFill();
}

function destroy() {
	WindowUtils.winTitle = "Friday Night Funkin' - Codename Engine";
	FlxG.sound.soundTrayEnabled = true;
	FlxG.camera.bgColor = 0xFF000000;
	Framerate.instance.visible = true;

	Main.instance.removeChild(solidSprite);
	Main.instance.removeChild(fpsText);
}

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["nermal/MainMenuState"];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 12 - 2026-12-23 17:22", 16);
	credit.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFFFFF, "right", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	credit.borderSize = 1.25;
	credit.scrollFactor.set();
	credit.setPosition(FlxG.width - credit.width - 10, FlxG.height - credit.height - 8);
	credit.cameras = [cam];
	state.add(credit);
}
