import flixel.text.FlxTextFormat;
import flixel.text.FlxTextFormatMarkerPair;
import funkin.backend.system.framerate.Framerate;
function postCreate() {
	Framerate.instance.visible = false;
    Framerate.debugMode = 0;
	
    disclaimer.text = "\n\n #max design pro# is *SCARY*.";

		disclaimer.applyMarkup(disclaimer.text,
			[
				new FlxTextFormatMarkerPair(new FlxTextFormat(0xFFFF4444), "*"),
				new FlxTextFormatMarkerPair(new FlxTextFormat(0xFFFFFF44), "#")
			]
		);
}