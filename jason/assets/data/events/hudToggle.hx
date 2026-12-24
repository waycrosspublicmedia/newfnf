import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

var strumTween:FlxTween = null;
var strumAlpha:Float = 1;

function cancelStrumTweens() {
	for (sl in strumLines.members) {
		for (strum in sl.members) {
			FlxTween.cancelTweensOf(strum, ["alpha"]);
		}
	}
}

function setStrumAlpha(a:Float) {
	strumAlpha = a;
	for (sl in strumLines.members) {
		for (strum in sl.members) {
			strum.alpha = a;
		}
	}
}

function postCreate() {
	cancelStrumTweens();
}

function onEvent(e) {
	if (e.event.name != "hudToggle") return;

	var p = e.event.params;
	var v = p[0];
	var show:Bool = true;
	if (v != null) show = (v == true || v == "true");

	var fade = Std.parseFloat(Std.string(p[1] == null ? 1 : p[1]));
	if (fade == null || fade < 0) fade = 1;

	var target:Float = show ? 1 : 0;

	if (strumTween != null) {
		strumTween.cancel();
		strumTween = null;
	}

	cancelStrumTweens();

	if (fade <= 0) {
		setStrumAlpha(target);
		return;
	}

	strumTween = FlxTween.num(strumAlpha, target, fade, {
		ease: FlxEase.quadOut,
		onComplete: function(_) {
			strumTween = null;
		}
	}, setStrumAlpha);
}