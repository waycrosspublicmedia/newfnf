import funkin.backend.utils.WindowUtils;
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

function new() {
    boxSolidSprite = new Sprite();
    boxSolidSprite.graphics.beginFill(0x00000000);
	boxSolidSprite.graphics.drawRect(0, 0, 100, 100);
	boxSolidSprite.graphics.endFill();
	boxSolidSprite.alpha = 0.5;
	boxSolidSprite.visible = !FlxG.save.data.EEPvfpsCounter;
	boxSolidSprite.x = 180;
	boxSolidSprite.y = 8;
	Main.instance.addChild(boxSolidSprite);

    fpsText = new TextField();
	fpsText.defaultTextFormat = new TextFormat(Paths.getFontName(Paths.font('fpsCounter.ttf')), 16, 0xffffff);
	fpsText.height = 30;
	fpsText.selectable = false;
	fpsText.visible = !FlxG.save.data.EEPvfpsCounter;
	fpsText.x = 182;
	fpsText.y = 6;
	Main.instance.addChild(fpsText);
}

function preStateSwitch() {
    Framerate.instance.visible = false;
}

function update(elapsed) {
    fpsText.text = "FPS: " + Framerate.fpsCounter.fpsNum.text + " ~ " + "MEM: " + Framerate.memoryCounter.memoryText.text + Framerate.memoryCounter.memoryPeakText.text;
    fpsText.setTextFormat(fpsText.defaultTextFormat);
	fpsText.width = fpsText.textWidth + 15;
    setScaleSize(fpsText.width - 5, fpsText.height - 13);
}

function setScaleSize(width, height) {
	boxSolidSprite.graphics.clear();
	boxSolidSprite.graphics.beginFill(0x242424);
	boxSolidSprite.graphics.drawRect(0, 0, width, height);
	boxSolidSprite.graphics.endFill();
}

function destroy() {
	Framerate.instance.visible = true;

	Main.instance.removeChild(boxSolidSprite);
	Main.instance.removeChild(fpsText);
}