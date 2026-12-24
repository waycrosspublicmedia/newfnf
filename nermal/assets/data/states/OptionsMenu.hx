import flixel.addons.display.FlxBackdrop;
import flixel.util.FlxGradient;
import openfl.display.BlendMode;

// presets for vis effect in options
var preSettingOLDNOTES:Bool = false;
var preSettingCURSOR:Bool = false;

function create() {
	preSettingOLDNOTES = FlxG.save.data.useOldNotes;
	preSettingCURSOR = FlxG.save.data.regularMouse;
}

// lasagna note
var oldLasag:FlxSprite;
var newLasag:FlxSprite;
var oldTwn:FlxTween;
var newTwn:FlxTween;

function postCreate() {
	remove(bg);
	bg = FlxGradient.createGradientFlxSprite(Math.round(FlxG.width), 720, [0xFFe35610, 0xFFf58c2a], 1, 90, true);
	bg.scrollFactor.set();
	add(bg);

	pattern = new FlxBackdrop(Paths.image('pattern'), FlxAxes.XY);
	pattern.velocity.x = 20;
	pattern.velocity.y = 20;
	pattern.alpha = 0.3;
	pattern.blend = BlendMode.MULTIPLY;
	insert(2, pattern);
	pattern.x = 500;
	pattern.y = 80;
	pattern.scale.set(1.1, 1.1);

	// lasagna note
	oldLasag = new FlxSprite(0, 0);
	oldLasag.frames = Paths.getSparrowAtlas('game/notes/lasagNoteOld');
	add(oldLasag);

	newLasag = new FlxSprite(0, 0);
	newLasag.frames = Paths.getSparrowAtlas('game/notes/lasagNote');
	add(newLasag);

	for (i in [oldLasag, newLasag]) {
		i.animation.addByPrefix('up', 'green0', 24);
		i.animation.play('up');
		i.scale.set(1, 1);
		i.updateHitbox();
		i.scrollFactor.set(0, 0);
		i.setPosition(1090, 465);
		i.alpha = 0;
	}
}

function update(elapsed:Float) {
	// lasagna note
	if (preSettingOLDNOTES != FlxG.save.data.useOldNotes) {
		preSettingOLDNOTES = FlxG.save.data.useOldNotes;
		trace("CALLED SETTING: " + preSettingOLDNOTES);
		if (preSettingOLDNOTES) {
			oldLasag.scale.set(1, 1);
			oldLasag.alpha = 1;
			FlxTween.cancelTweensOf(oldLasag);
			oldTween = FlxTween.tween(oldLasag, {"scale.x": 0.5, "scale.y": 0.5, alpha: 0}, 0.6, {ease: FlxEase.quadOut});
		} else {
			newLasag.scale.set(1, 1);
			newLasag.alpha = 1;
			FlxTween.cancelTweensOf(newLasag);
			newTween = FlxTween.tween(newLasag, {"scale.x": 0.5, "scale.y": 0.5, alpha: 0}, 0.6, {ease: FlxEase.quadOut});
		}
	}
	if (preSettingCURSOR != FlxG.save.data.regularMouse) {
		preSettingCURSOR = FlxG.save.data.regularMouse;
		if (preSettingCURSOR) {
			FlxG.mouse.useSystemCursor = true;
		} else {
			var daCursor = Assets.getBitmapData(Paths.image('cursor'));
			FlxG.mouse.load(daCursor, 0.2);
			FlxG.mouse.useSystemCursor = false;
		}
	}
}
