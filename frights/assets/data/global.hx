import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import funkin.backend.utils.WindowUtils;
import lime.graphics.Image;
import funkin.backend.system.framerate.Framerate;
import openfl.text.TextFormat;
import openfl.text.TextField;
import funkin.backend.MusicBeatTransition;
import funkin.backend.scripting.GlobalScript;
import funkin.backend.assets.ModsFolder;
import openfl.display.Sprite;

public static var cursor = Assets.getBitmapData(Paths.image('cursor'));
public static var click = Assets.getBitmapData(Paths.image('click'));

FlxG.mouseControls = FlxG.mouse.enabled = FlxG.mouse.visible = true;
FlxG.mouse.load(cursor, 0.3);
FlxG.mouse.useSystemCursor = false;

static var init:Bool = false;

public static var fpsText:TextField;
public static var solidSprite:Sprite;

function preStateSwitch() {
    FlxG.mouse.visible = true;
    if (!init) {
        init = true;
        Framerate.instance.visible = false;
    }
    Framerate.instance.visible = false;
}

function new() {
    FlxG.sound.soundTrayEnabled = false;
    FlxG.save.data.lastPlayedHalloween ??= ['noob', 'roadblocks', 'helperbot', 'hat dawg', 'headless', 'curse of eddy'];
    FlxG.save.data.lastChar ??= 'bf';
    FlxG.save.data.unlockedChars ??= ['bf', 'pico'];
    window.setIcon(Image.fromBytes(Assets.getBytes(Paths.image('icon-11'))));

    solidSprite = new Sprite();
    solidSprite.graphics.beginFill(0x000000);
    solidSprite.graphics.drawRect(0, 0, 100, 100);
    solidSprite.graphics.endFill();
    solidSprite.alpha = 0.4;
    solidSprite.x = 10;
    solidSprite.y = 10;
    Main.instance.addChild(solidSprite);

    fpsText = new TextField();
    fpsText.defaultTextFormat = new TextFormat(Paths.getFontName(Paths.font('newRobloxBold.ttf')), 15, 0xFFFFFF);
    fpsText.height = 30;
    fpsText.selectable = false;
    fpsText.x = 10;
    fpsText.y = 10;
    Main.instance.addChild(fpsText);
}

var volBox:FunkinSprite;
var vol:FunkinSprite;
public static var volSFX = FlxG.sound.load(Paths.sound('volume'));
public static var soundTrayCam:FlxCamera;
function postStateSwitch() {
	webPortCredit(); // Web port: Diesmos port credit
    soundTrayCam = new FlxCamera();
    FlxG.cameras.add(soundTrayCam, false).bgColor = 0;

    soundTrayGroup = new FlxSpriteGroup();

    volBox = new FunkinSprite(0, 25, Paths.image('soundTray/volumebox')).screenCenter(FlxAxes.X);
    soundTrayGroup.add(volBox);

    vol = new FunkinSprite(0, 35, Paths.image('soundTray/bar')).screenCenter(FlxAxes.X);
    for (a in 0...10) vol.addAnim(a, a);
    vol.addAnim('max', 'max'); //i had to change 10 bruh
    soundTrayGroup.add(vol);

	volSFX.persist = true;
    
    FlxG.state.add(soundTrayGroup).camera = soundTrayCam;
    soundTrayGroup.alpha = 0;
}

var t:FlxTimer = null;
function update(elapsed:Float) {
    fpsText.text = 'FPS: ' + Framerate.fpsCounter.fpsNum.text + ' ~ ' + Framerate.memoryCounter.memoryText.text + Framerate.memoryCounter.memoryPeakText.text;
    fpsText.setTextFormat(fpsText.defaultTextFormat);
    fpsText.width = fpsText.textWidth + 10;
    setSize(fpsText.width - 3, fpsText.height - 6);

    // wow
    if (Framerate.debugMode == 0) Framerate.debugMode = 1;

    if (FlxG.keys.anyJustReleased(FlxG.sound.volumeDownKeys.concat(FlxG.sound.volumeUpKeys).concat(FlxG.sound.muteKeys))) {
		new FlxTimer().start(0.01, ()->{
            if (t != null) t.cancel();

            var volInt = FlxG.sound.muted ? 0 : Math.round(FlxG.sound.volume * 10);
            vol.playAnim(FlxG.sound.muted ? '0' : (volInt == 10 ? 'max' : Std.string(volInt)));
            volSFX.play(true);
            soundTrayGroup.alpha = 1;

            fuck();

            t = new FlxTimer().start(1.5, () -> soundTrayGroup.alpha = 0);
        });
    }
    if (FlxG.keys.justPressed.F6)
        GlobalScript.onModSwitch(ModsFolder.currentModFolder);
}

function setSize(width, height) {
    solidSprite.graphics.clear();
    solidSprite.graphics.beginFill(0x000000);
    solidSprite.graphics.drawRect(0, 0, width, height);
    solidSprite.graphics.endFill();
}

function destroy() {
    WindowUtils.winTitle = "Friday Night Funkin' - Codename Engine";
    Main.instance.removeChild(solidSprite);
    Main.instance.removeChild(fpsText);
    FlxG.sound.soundTrayEnabled = Framerate.instance.visible = true;
}

function fuck() {
	FlxG.cameras.remove(soundTrayCam, false);
	FlxG.cameras.add(soundTrayCam, false);
}

public static function changeMouse(mouse:String) FlxG.mouse.load(mouse, 0.3);

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["mainMenu"];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 12 - 2026-12-23 17:13", 16);
	credit.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFFFFF, "right", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	credit.borderSize = 1.25;
	credit.scrollFactor.set();
	credit.setPosition(FlxG.width - credit.width - 10, FlxG.height - credit.height - 8);
	credit.cameras = [cam];
	state.add(credit);
}
