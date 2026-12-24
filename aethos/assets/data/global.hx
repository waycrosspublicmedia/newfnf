import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import funkin.backend.MusicBeatTransition;
import funkin.backend.system.framerate.Framerate;
import funkin.backend.MusicBeatState;

import funkin.options.Options;
import funkin.savedata.FunkinSave;
import funkin.backend.utils.NativeAPI;
import openfl.text.TextFormat;

import haxe.io.Path;

public static var mainMenuMusic:FlxSound = new FlxSound();
public static var mainMenuNightMusic:FlxSound = new FlxSound();

public static var freeplayMusic:FlxSound = new FlxSound();
public static var optionsMusic:FlxSound = new FlxSound();

public static var editorMusic:FlxSound = new FlxSound();

var clickSound:FlxSound = new FlxSound();

function new() {
    NativeAPI.setWindowBorderColor("changeWindowColor",  FlxColor.BLACK, true, true); // i think this looks cool

    FlxG.mouse.useSystemCursor = false;
    FlxG.mouse.load(Paths.image("cursor/cursorIdle"));

    mainMenuMusic = FlxG.sound.load(Paths.music('mainmenu'), true);
    mainMenuNightMusic = FlxG.sound.load(Paths.music('mainmenunight'), true);

    freeplayMusic = FlxG.sound.load(Paths.music('freeplay'), true);

    optionsMusic = FlxG.sound.load(Paths.music('options'), true);
    optionsNightMusic = FlxG.sound.load(Paths.music('optionsnight'), true);

    editorMusic = FlxG.sound.load(Paths.music('editor'), true);

    for (musicItems in [mainMenuMusic, mainMenuNightMusic, freeplayMusic, optionsMusic, optionsNightMusic, editorMusic]) {
        musicItems.volume = 0;
        musicItems.persist = true;
        musicItems.looped = true;
        FlxG.sound.defaultMusicGroup.add(musicItems);
    }

    clickSound.loadEmbedded(Paths.sound('click'));

    Options.devMode = MusicBeatState.ALLOW_DEV_RELOAD = false;
    initSaves();
}

function initSaves() {
    if (FlxG.save.data.aethosComplete == null) {
        FlxG.save.data.aethosComplete = false;
    }

    if (FlxG.save.data.seenAethosCredits == null) {
        FlxG.save.data.seenAethosCredits = false;
    }
}

// maybe bind a new save for the mod?

public static var isDay:Bool = false;

function preStateSwitch() {
    if ((new Date()).getHours() < 20 && (new Date()).getHours() > 6) isDay = true;
    Framerate.fpsCounter.fpsNum.defaultTextFormat = Framerate.fpsCounter.fpsLabel.defaultTextFormat = Framerate.memoryCounter.memoryText.defaultTextFormat = Framerate.memoryCounter.memoryPeakText.defaultTextFormat = Framerate.codenameBuildField.defaultTextFormat = new TextFormat(Paths.getFontName(Paths.font('arial_black.ttf')));

    checkForTransitionState();
}

function postStateSwitch() {
	webPortCredit(); // Web port: Diesmos port credit
    checkForTransitionState();
}

public static var forceTrans:Bool = false;

function checkForTransitionState() {
    if ((FlxG.state is PlayState) || forceTrans) {
        switch (PlayState.SONG.meta.displayName.toLowerCase()) {
            case 'aethos': MusicBeatTransition.script = "data/transitions/transAethos.hx";
            default: MusicBeatTransition.script = "";
        }
    } else {
        MusicBeatTransition.script = "data/transitions/transMain.hx";
    }
}

var mousePressed:Bool = false;

function postUpdate(elapsed:Float) {
    if (Framerate.offset.y > -1000000) Framerate.offset.y -= 1000000;

    if (!FlxG.mouse.visible) return;
    
    if ((FlxG.mouse.justPressed || FlxG.mouse.justPressedRight) && !mousePressed) {
        mousePressed = true;
        clickSound.play(true);

        FlxG.mouse.load(Paths.image("cursor/cursorPressed"));
    }
    if ((FlxG.mouse.justReleased || FlxG.mouse.justReleasedRight) && mousePressed) {
        mousePressed = false;
        FlxG.mouse.load(Paths.image("cursor/cursorIdle"));
    }
}

public static function playMenuMusic(curMusic:String) {
    if (curMusic == null) {
        for (musicItems in [mainMenuMusic, mainMenuNightMusic, freeplayMusic, optionsMusic, optionsNightMusic, editorMusic]) {
            if (musicItems.playing) {
                FlxTween.cancelTweensOf(musicItems);
                FlxTween.tween(musicItems, {volume: 0}, 0.8, {ease: FlxEase.cubeOut, onComplete: function(_) {
                    musicItems.stop();
                }});
            } else musicItems.volume = 0;
        }
        return;
    }

    // musicDataHandler(curMusic);

    var curSound:FlxSound = switch (curMusic) {
        case 'mainmenu': mainMenuMusic;
        case 'mainmenunight': mainMenuNightMusic;
        case 'freeplay': freeplayMusic;
        case 'options': optionsMusic;
        case 'optionsnight': optionsNightMusic;
        case 'editor': editorMusic;
        default: null;
    };

    if (curSound == null) return;

    for (musicItems in [mainMenuMusic, mainMenuNightMusic, freeplayMusic, optionsMusic, optionsNightMusic, editorMusic]) {
        if (!musicItems.playing) musicItems.play();

        if (musicItems == curSound) {
            FlxTween.cancelTweensOf(musicItems);
            FlxTween.tween(musicItems, {volume: (curMusic == 'editor') ? 0.25 : 1.0}, 0.8, {ease: FlxEase.cubeOut});
        } else {
            if (musicItems.playing) {
                FlxTween.cancelTweensOf(musicItems);
                FlxTween.tween(musicItems, {volume: 0}, 0.8, {ease: FlxEase.cubeOut});
            } else musicItems.volume = 0;
        }
    }
}

// this aint workin but it dont matter
function musicDataHandler(daMusic:String) {
    final iniPath = '${Path.withoutExtension(Paths.music(daMusic))}.ini';
    final data = Assets.exists(iniPath) ? IniUtil.parseAsset(iniPath)["Global"] : null;

    if (data != null) {
		Conductor.changeBPM(Std.parseFloat(data["BPM"]), Flags.DEFAULT_BEATS_PER_MEASURE, Math.floor(Flags.DEFAULT_STEPS_PER_BEAT));
	} else Conductor.changeBPM(Flags.DEFAULT_BPM);
}

function destroy() {
    FlxG.mouse.useSystemCursor = true;
    FlxG.mouse.unload();
}

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["mainmenu"];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 15 - 2026-12-23 17:19", 16);
	credit.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFFFFF, "right", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	credit.borderSize = 1.25;
	credit.scrollFactor.set();
	credit.setPosition(FlxG.width - credit.width - 10, FlxG.height - credit.height - 8);
	credit.cameras = [cam];
	state.add(credit);
}
