import flixel.addons.display.FlxBackdrop;
import funkin.backend.MusicBeatState;

var stripes:FlxBackdrop;
var border:FunkinSprite;
var logo:FunkinSprite;
var doBump:Bool = true;
var canAccept:Bool = true;

function create() {
	CoolUtil.playMenuSong(true);

	FlxG.camera.fade(0xFF000000, 1, true);

	FlxG.camera.bgColor = 0xFFC9FAFF;

	stripes = new FlxBackdrop(null, FlxAxes.XY, 250, -300).makeGraphic(100, 1000, 0xFF6097CF);
	stripes.angle = 45;
	stripes.velocity.set(100, 100);
	stripes.scale.set(0.5, 0.5);
	stripes.updateHitbox();
	stripes.scrollFactor.set();
	add(stripes);

	logo = new FunkinSprite().loadGraphic(Paths.image('menus/logo'));
	logo.screenCenter();
	logo.scale.set(2, 2);
	logo.antialiasing = true;
	add(logo);

	border = new FunkinSprite().loadGraphic(Paths.image('menus/title/border'));
	border.scale.set(FlxG.width/border.width, FlxG.height/border.height);
	border.updateHitbox();
	border.scrollFactor.set();
	border.zoomFactor = 0;
	add(border);
}

function beatHit() {
	if (!doBump) return;
	FlxTween.cancelTweensOf(logo);
	logo.scale.set(2.25, 2.25);
	FlxTween.tween(logo, {'scale.x': 2, 'scale.y': 2}, ((Conductor.stepCrochet/1000)*2)-0.01, {ease: FlxEase.cubeOut});
}

function update(elapsed:Float) {
	if ((controls.ACCEPT || FlxG.mouse.justReleased) && canAccept) {
		FlxG.sound.play(Paths.sound('select'), 1.2);

		doBump = canAccept = false;
		if (Options.flashingMenu) FlxG.camera.flash(0x41FFFFFF);
		FlxTween.tween(FlxG.camera, {zoom: 1.1}, 0.5, {onComplete: () -> {
			FlxTween.tween(FlxG.camera, {zoom: 1}, 1, {startDelay: 0.5, ease: FlxEase.cubeInOut, onComplete: () -> {
				MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
				FlxG.switchState(new ModState('menus/MainMenu'));
			}});
		}, ease: FlxEase.cubeOut});
		FlxTween.tween(FlxG.camera.scroll, {x: FlxG.width}, 1, {startDelay: 1, ease: FlxEase.cubeIn});
	}
}

function onDestroy()
	FlxG.camera.bgColor = 0xFF000000;