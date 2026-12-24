import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import funkin.backend.system.framerate.Framerate;
import openfl.text.TextFormat;

var green:CustomShader = new CustomShader("purple");
var greenLerp:Float;

var addedFPSshit:Bool = false;
var greenAttached:Bool=false;

function new() {
    FlxG.save.data.iridaSeenIntro ??= false;
    FlxG.save.data.iridaCutscenes ??= true;

    FlxG.save.data.iridaFPS ??= false;
    FlxG.save.data.iridaTimer ??= false;
    FlxG.save.data.iridaCombos ??= true;
    FlxG.save.data.iridaGreen ??= false;
    FlxG.save.data.iridaSirvkoMode ??= false;

    FlxG.save.data.iridaBloom ??= true;
    FlxG.save.data.iridaColorCorrect ??= true;

    if (FlxG.save.data.iridaForced != true) {
        Options.streamedMusic = Options.streamedVocals = true;
        Options.downscroll = false; // didnt test for downscroll ok

        FlxG.save.data.iridaForced = true;
    }

    green.g = 1.0;
    green.threshold = 0.15;
    greenLerp = FlxG.save.data.iridaGreen ? 0 : 1;
    green.intensity = greenLerp;
    if(Options.gameplayShaders && FlxG.save.data.iridaGreen){FlxG.game.addShader(green);greenAttached=true;}

    FlxG.mouse.useSystemCursor = FlxG.mouse.visible = false;
    FlxG.mouse.load(Assets.getBitmapData(Paths.image("cursor")), 0.75);
}

function update() {
    var wantGreen=Options.gameplayShaders && FlxG.save.data.iridaGreen;
    if(wantGreen && !greenAttached){FlxG.game.addShader(green);greenAttached=true;}
    if(!wantGreen && greenAttached && (!Options.gameplayShaders || greenLerp>=0.999)){FlxG.game.removeShader(green);greenAttached=false;}

    if (FlxG.keys.justPressed.F3) FlxG.save.data.iridaFPS = !FlxG.save.data.iridaFPS;
    if (Framerate.debugMode != (FlxG.save.data.iridaFPS ? 1 : 0))
        Framerate.debugMode = (FlxG.save.data.iridaFPS ? 1 : 0);

    if (greenLerp != (FlxG.save.data.iridaGreen ? 0 : 1)) {
        greenLerp = FlxMath.lerp(greenLerp, FlxG.save.data.iridaGreen ? 0 : 1, 0.11);
        green.intensity = greenLerp;
    }
}

function preStateSwitch() {
    FlxG.mouse.visible = false;
}

function postStateSwitch() {
	webPortCredit(); // Web port: Diesmos port credit
    if (!addedFPSshit) {
        Framerate.fpsCounter.fpsNum.defaultTextFormat = new TextFormat(Paths.getFontName(Paths.font('SuperMario256.ttf')), 18, -1);
        Framerate.fpsCounter.fpsLabel.defaultTextFormat = Framerate.memoryCounter.memoryText.defaultTextFormat = Framerate.memoryCounter.memoryPeakText.defaultTextFormat = Framerate.codenameBuildField.defaultTextFormat = new TextFormat(Paths.getFontName(Paths.font('SuperMario256.ttf')), 12, -1);
        addedFPSshit = true;
    }
}

function destroy() {
    FlxG.game.removeShader(green);
    Framerate.fpsCounter.fpsNum.defaultTextFormat = new TextFormat(Framerate.fontName, 18, -1);
    Framerate.fpsCounter.fpsLabel.defaultTextFormat = Framerate.memoryCounter.memoryText.defaultTextFormat = Framerate.memoryCounter.memoryPeakText.defaultTextFormat = Framerate.codenameBuildField.defaultTextFormat = Framerate.textFormat;
}

// Web port: Diesmos port credit
var webCreditMenus:Array<String> = ["irida/maindemo"];
function webPortCredit() {
	var state = FlxG.state;
	var name = Reflect.field(state, "scriptName");
	if (Type.getClassName(Type.getClass(state)) != "funkin.menus.MainMenuState" && !webCreditMenus.contains(name)) return;
	var cam = new FlxCamera();
	cam.bgColor = 0;
	FlxG.cameras.add(cam, false);
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 20 - 2026-12-23 17:21", 16);
	credit.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFFFFFF, "right", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	credit.borderSize = 1.25;
	credit.scrollFactor.set();
	credit.setPosition(FlxG.width - credit.width - 10, FlxG.height - credit.height - 8);
	credit.cameras = [cam];
	state.add(credit);
}
