import flixel.text.FlxTextBorderStyle; // Web port: Diesmos port credit
import funkin.backend.system.framerate.Framerate;
import flixel.util.FlxSave;

public static var save:FlxSave;
public static var songEndings:Map<String, Bool> = [];


function new() {
	Framerate.instance.visible = false;
	Framerate.debugMode = 0;

	FlxG.mouse.useSystemCursor = false;
	FlxG.mouse.load(Assets.getBitmapData(Paths.image("cursor")), 0.5);

	save = new FlxSave();
	save.bind('WwcdSave');

	if (save.data.songEndings == null) {
		songEndings = [
            'OLB_GoodEnd' => false, 
            'OLB_BadEnd' => false
        ];
		save.data.songEndings = songEndings;
		save.flush();
	} else {
		songEndings = save.data.songEndings;
	}

    if (save.data.soccerHighScore == null) {
        save.data.soccerHighScore = 0;
    }
    if (save.data.soccerMostWins == null) {
        save.data.soccerMostWins = 0;
    }

	//turning on lyrics by default i think
	if (FlxG.save.data.lyricSubs == null) {
        FlxG.save.data.lyricSubs = true;
        FlxG.save.flush();
    }

}

public static function getEnding(endingName:String):Bool {
	if (songEndings.exists(endingName)) {
		return songEndings[endingName];
	}
	return false;
}

public static function setEnding(endingName:String, value:Bool) {
	if (songEndings.exists(endingName)) {
		songEndings[endingName] = value;
		save.data.songEndings = songEndings;
		save.flush();
	}
}

function update(e) {
 if (FlxG.save.data.resetWWCD == true) {
        songEndings = [
            'OLB_GoodEnd' => false, 
            'OLB_BadEnd' => false
        ];
        save.data.songEndings = songEndings;
        save.flush();

        FlxG.save.data.resetWWCD = false;
        FlxG.save.flush();
        trace("AYO WE JUST DELET UR THING");
    }

    if (FlxG.save.data.resetSoccer == true) {
        save.data.soccerHighScore = 0;
        save.data.soccerMostWins = 0;
        save.flush();

        FlxG.save.data.resetSoccer = false;
        FlxG.save.flush();
        trace("soccah. it gone, bro.. godbye tyler.");
    }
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
	var credit = new FlxText(0, 0, 0, "Ported by Diesmos Games - Build 15 - 2026-12-23 17:15", 16);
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
