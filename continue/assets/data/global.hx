import funkin.backend.utils.WindowUtils;
import lime.graphics.Image;
import funkin.backend.system.framerate.Framerate;
import funkin.menus.BetaWarningState;
import funkin.backend.MusicBeatState;

var redirectStates:Map<FlxState, String> = [TitleState => "SegaScreen", MainMenuState => "MainMenu", FreeplayState => "MainMenu"];

static var warningSeen = false;

public static var global_stateName = null;
public static function set_stateName(name:String) {
	global_stateName = name;
}

function new() {
   allowGitaroo = false; //I pray it doesnt show up

	FlxG.save.data.menuReset ??= false;
	FlxG.save.data.continueBeat ??= false;
   FlxG.save.data.windowMovement ??= true;
	FlxG.save.data.noteQuantization ??= false;

	Framerate.debugMode = 0;

	window.title = '';
}

function update(elapsed) {
 window.render();
   if (FlxG.keys.justPressed.F5)
	   FlxG.resetState();
}

function preStateSwitch() {
 window.reset();
	if (FlxG.save.data.menuReset == true) {
		FlxG.save.data.continueBeat = false;
		FlxG.save.data.menuReset = false;
	}

	for (redirectState in redirectStates.keys()) {
		if (Std.isOfType(FlxG.game._requestedState, redirectState)) {
			set_stateName(redirectStates.get(redirectState));
			if (global_stateName == null)
				return;

			var nextState = new ModState(global_stateName);
			FlxG.game._requestedState = nextState;

			break;
		} else {
			global_stateName = null;
		}
	}

	if (!warningSeen) {
		warningSeen = true;
		MusicBeatState.skipTransIn = true;
		MusicBeatState.skipTransOut = true;
		FlxG.game._requestedState = new ModState("BetaWarningState");
	}
}

function destroy() {
	Framerate.debugMode = 1;
	warningSeen = null;
}