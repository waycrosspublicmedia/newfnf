import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxColor;

var SOUND_VOLUME:Float = 0.6;
var PITCH_MIN:Float = 0.8;
var PITCH_MAX:Float = 1.25;
var SOUND_WHEN_UNSET:Bool = false;

var subText:FlxText = null;
var fullText:String = "";
var shown:Float = 0;
var lastCount:Int = 0;
var typeSpeed:Float = 30;
var holdTime:Float = 2;
var holdTimer:Float = 0;
var typing:Bool = false;
var holding:Bool = false;
var fadingOut:Bool = false;
var soundOn:Bool = false;

function pick(value, fallback) {
	if (value == null) return fallback;
	return value;
}

function toBool(value, fallback:Bool):Bool {
	if (value == null) return fallback;
	if (value == true) return true;
	if (value == false) return false;
	var s = Std.string(value).toLowerCase();
	return s == "true" || s == "1" || s == "yes";
}

function makeText() {
	subText = new FlxText(FlxG.width * 0.25, 0, FlxG.width * 0.5, "", 32);
	subText.font = Paths.font("NotoSerifTC.ttf");
	subText.color = 0xFFFFFFFF;
	subText.alignment = "left";
	subText.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 2);
	subText.scrollFactor.set();
	subText.cameras = [camHUD];
	subText.alpha = 0;
	add(subText);
}

function typeBlip() {
	var snd = FlxG.sound.play(Paths.sound("type"), SOUND_VOLUME);
	if (snd != null) snd.pitch = FlxG.random.float(PITCH_MIN, PITCH_MAX);
}

function onEvent(e) {
	if (e.event.name != "typewriter") return;

	if (subText == null) makeText();

	var p = e.event.params;
	var text:String = StringTools.replace(Std.string(pick(p[0], "")), "\\n", "\n");
	typeSpeed = Std.parseFloat(Std.string(pick(p[1], 30)));
	holdTime = Std.parseFloat(Std.string(pick(p[2], 2)));
	var size = Std.parseInt(Std.string(pick(p[3], 32)));
	soundOn = toBool(p[5], SOUND_WHEN_UNSET);

	if (typeSpeed == null || typeSpeed <= 0) typeSpeed = 30;
	if (holdTime == null) holdTime = 2;
	if (size == null || size <= 0) size = 32;

	if (text == "") {
		typing = false;
		holding = false;
		fadingOut = true;
		return;
	}
	
	subText.color = p[4];
	subText.size = size;
	subText.text = text;
	subText.y = FlxG.height - subText.height - 600;
	subText.x = FlxG.width - subText.width - 600;
	subText.text = "";

	fullText = text;
	shown = 0;
	lastCount = 0;
	typing = true;
	holding = false;
	fadingOut = false;
	subText.alpha = 1;
}

function update(elapsed:Float) {
	if (subText == null) return;

	if (typing) {
		shown += elapsed * typeSpeed;
		var count:Int = Math.floor(shown);
		if (count >= fullText.length) {
			count = fullText.length;
			typing = false;
			holding = holdTime > 0;
			holdTimer = holdTime;
		}
		if (count > lastCount) {
			if (soundOn) typeBlip();
			lastCount = count;
		}
		subText.text = fullText.substr(0, count);
	}
	else if (holding) {
		holdTimer -= elapsed;
		if (holdTimer <= 0) {
			holding = false;
			fadingOut = true;
		}
	}

	if (fadingOut) {
		subText.alpha -= elapsed * 2;
		if (subText.alpha <= 0) {
			subText.alpha = 0;
			fadingOut = false;
		}
	}
}