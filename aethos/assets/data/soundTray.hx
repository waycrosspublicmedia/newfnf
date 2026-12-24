import flixel.system.ui.FlxSoundTray;
import openfl.text.TextFormat;

function postCreate() {
    FlxSoundTray.volumeDownChangeSFX = Paths.sound('menu/volumeDown');
	FlxSoundTray.volumeUpChangeSFX = Paths.sound('menu/volumeUp');
	FlxSoundTray.volumeMaxChangeSFX = Paths.sound('menu/volumeMax');

	text.setTextFormat(new TextFormat(Paths.getFontName("fonts/arial_black.ttf")));
}

function destroy(){
    text.setTextFormat(new TextFormat(Paths.font("vcr.ttf")));
}