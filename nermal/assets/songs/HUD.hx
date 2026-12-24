import hxvlc.flixel.FlxVideoSprite;
import flixel.tweens.FlxEase;
import funkin.game.Stage;
var sprite:FunkinSprite;
import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxColor;
import flixel.util.FlxStringUtil;
import funkin.savedata.FunkinSave;
import openfl.filters.BlurFilter;
import flixel.util.FlxStringUtil;
import funkin.game.GameOverSubstate;
import Date;

static var targetBlur = 0;
static var blurFilter:BlurFilter;
var displayScore:Float;
var fakeTime = PlayState.SONG.meta.customValues?.fakeTime;

function create() {
	GameOverSubstate.script = 'data/scripts/Basura';
}

function postCreate() {
	TIMEE = new FunkinSprite(0, -100, Paths.image('game/timeThingNerm'));
	TIMEE.screenCenter(FlxAxes.X);
	TIMEE.camera = camHUD;
	TIMEE.scale.set(0.3, 0.3);
	insert(0, TIMEE);

	remove(healthBarBG);
	insert(10, healthBarBG);
	remove(healthBar);
	insert(5, healthBar);

	if (PlayState.SONG.meta.customValues?.flipHealth == "true")
		healthBar.flipX = iconP1.flipX = iconP2.flipX = true;

	healthBar.scale.set(0.3, 0.25);
	healthBarBG.scale.set(0.3, 0.3);
	healthBar.y = 605;
	healthBarBG.y = 600;

	HEALTH1 = new FunkinSprite(230, 470, Paths.image('game/iconHolderNerm'));
	HEALTH1.camera = camHUD;
	HEALTH1.scale.set(0.3, 0.3);
	insert(15, HEALTH1);

	holder = new FunkinSprite(375, 645, Paths.image('game/textHolderNerm'));
	holder.camera = camHUD;
	holder.scale.set(0.5, 0.3);
	insert(15, holder);

	holder2 = new FunkinSprite(563, 645, Paths.image('game/textHolderNerm'));
	holder2.camera = camHUD;
	holder2.scale.set(0.3, 0.3);
	insert(15, holder2);

	HEALTH2 = new FunkinSprite(670, 470, Paths.image('game/iconHolderNerm'));
	HEALTH2.camera = camHUD;
	HEALTH2.flipX = true;
	HEALTH2.scale.set(0.3, 0.3);
	insert(15, HEALTH2);

	timeTxt = new FlxText(-5, 65, FlxG.width, FlxStringUtil.formatTime((fakeTime != null ? Std.parseFloat(fakeTime) * 1000 : inst.length) / 1000));
	timeTxt.camera = camHUD;
	timeTxt.setFormat(Paths.font("clock.ttf"), 50, FlxColor.WHITE, "center");
	insert(10, timeTxt);

	timeTxt.borderStyle = FlxTextBorderStyle.OUTLINE;
	timeTxt.borderColor = FlxColor.BLACK;
	timeTxt.borderSize = 3;
	timeTxt.angle = -3;

	missesTxt.alignment = 'left';
	scoreTxt.alignment = 'center';
	accuracyTxt.visible = false;
	missesTxt.y = scoreTxt.y = 682;
	scoreTxt.x = 120;
	scoreTxt.scale.set(1.1, 1.1);
	missesTxt.x = 495;
	doIconBop = false;

	remove(iconP1);
	remove(iconP2);
	insert(20, iconP1);
	insert(20, iconP2);

	updateIconPositions = function() {
		iconP1.health = healthBar.percent / 100;
		iconP2.health = 1 - (healthBar.percent / 100);
	};
	iconP1.scale.set(0.7, 0.7);
	iconP2.scale.set(0.7, 0.7);
	var flipHealth:Bool = (PlayState.SONG.meta.customValues?.flipHealth == 'true' ? true : false);
	iconP1.setPosition((flipHealth ? 355 : 790), 570);
	iconP2.setPosition((flipHealth ? 790 : 355), 570);
}

function update(elapsed) {
	updateDiscordPresence();
}

function postUpdate(e) {
	if (!startingSong) {
		var songLen = (fakeTime != null) ? Std.parseFloat(fakeTime) * 1000 : inst.length;
		var tTime = Math.max(0, Std.int(songLen / 1000 - Conductor.songPosition / 1000));
		timeTxt.text = Std.int(tTime / 60) + ":" + CoolUtil.addZeros(Std.string(tTime % 60), 2);
	}
	missesTxt.text = "COMBO BREAKS: " + misses;
	displayScore = Math.round(FlxMath.lerp(displayScore, songScore + 9, 0.05));
	scoreTxt.text = "SCORE: " + FlxStringUtil.formatMoney(displayScore, false, true);
}

function onCountdown(e) {
	e.antialiasing = true;

	e.spritePath = switch (e.swagCounter) {
		case 0: "game/3";
		case 1: "game/2";
		case 2: "game/1";
		case 3: "game/go";
		default: null;
	};
}

function onPostCountdown(e:CountdownEvent) {
	e.spriteTween?.cancel();

	if (e.sprite != null) {
		FlxTween.tween(e.sprite, {y: 1000}, 0.7, {
			ease: FlxEase.backIn
		});
		e.sprite.scale.set(1, 1);
		FlxTween.tween(e.sprite.scale, {x: 0.5, y: 0.5}, 0.5, {
			ease: FlxEase.cubeOut
		});
		FlxTween.tween(e.sprite, {alpha: 0}, 0.7, {
			ease: FlxEase.cubeIn
		});
		FlxTween.tween(e.sprite, {angle: FlxG.random.float(20.0, -20.0)}, 1.5, {
			ease: FlxEase.cubeOut
		});
	}
}
