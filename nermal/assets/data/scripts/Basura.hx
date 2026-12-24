import hxvlc.flixel.FlxVideoSprite;
import funkin.backend.MusicBeatState;
import funkin.editors.charter.Charter;
import funkin.menus.StoryMenuState;

var canPress:Bool = false;
var goText:FlxText;
var txtGrp:FlxTypedGroup<FlxText>;

function create(event) {
	event.cancel();
	if (!PlayState.instance.camGame.visible)
		PlayState.instance.camGame.visible = true;
	PlayState.instance.camHUD.zoom = 1;
	PlayState.instance.camGame.zoom = 1;
	FlxG.camera.zoom = 1;
	FlxG.camera.angle = 0;
	deathVideo = new FlxVideoSprite(-100, -50);
	deathVideo.load(Paths.video('basura'));
	deathVideo.bitmap.onFormatSetup.add(function() {
		deathVideo.scrollFactor.set(0, 0);
		var vidScl:Float = 2.275;
		deathVideo.setGraphicSize(deathVideo.bitmap.bitmapData.width * vidScl, deathVideo.bitmap.bitmapData.height * vidScl);
		deathVideo.updateHitbox();
	});
	deathVideo.play();
	deathVideo.bitmap.onEndReached.add(function() {
		deathVideo.destroy();
		remove(deathVideo);
		gameOver();
	});
	add(deathVideo);

	txtGrp = new FlxTypedGroup();
	add(txtGrp);

	var basura:FlxText = new FlxText(0, 0, FlxG.width, "GAME OVER");
	basura.setFormat(Paths.font('vcr.ttf'), 95, FlxColor.WHITE, "center");
	basura.screenCenter();
	basura.ID = 0;
	txtGrp.add(basura);

	var contoexit:FlxText = new FlxText(0, 0, FlxG.width, " CONTINUE (ENTER)    or     GIVE UP (ESCAPE)");
	contoexit.setFormat(Paths.font('vcr.ttf'), 45, FlxColor.WHITE, "center");
	contoexit.y = basura.y + 200;
	contoexit.screenCenter(FlxAxes.X);
	contoexit.ID = 1;
	txtGrp.add(contoexit);

	txtGrp.visible = false;
	for (member in txtGrp.members)
		member.scrollFactor.set(0, 0);
}

var twn:Array<FlxTween>;

function exitLol() {
	var cactus:FlxSprite = new FlxSprite();
	cactus.loadGraphic(Paths.image('cactus'));
	cactus.screenCenter();
	cactus.scrollFactor.set(0, 0);
	add(cactus);
	txtGrp.visible = false;

	new FlxTimer().start(0.1, function(tmr:FlxTimer) {
		if (PlayState.chartingMode && Charter.undos.unsaved)
			PlayState.instance.saveWarn(false);
		else {
			if (Charter.instance != null)
				Charter.instance.__clearStatics();

			if (FlxG.sound.music != null)
				FlxG.sound.music.stop();
			FlxG.sound.music = null;

			FlxG.switchState(PlayState.isStoryMode ? new StoryMenuState() : new FreeplayState());
		}
	});
}

function gameOver() {
	canPress = true;
	txtGrp.visible = true;
	FlxG.sound.playMusic(Paths.music('gameOver'));
	var pos:Array<Float> = [];
	for (member in txtGrp.members) {
		pos.push(member.y);
		member.y = 1080;
	}
	for (member in txtGrp.members)
		FlxTween.tween(member, {y: pos[member.ID]}, 1.75 * (member.ID + 1), {ease: FlxEase.quadOut});
}

function update(elapsed:Float) {
	if (canPress) {
		if (controls.ACCEPT)
			backToSong();
		else if (controls.BACK)
			exitLol();
	}
}

function backToSong() {
	canPress = false;
	for (member in txtGrp.members) {
		FlxTween.cancelTweensOf(member);
		FlxTween.tween(member, {y: -2000}, 0.75 * (member.ID + 1), {ease: FlxEase.quadIn});
	}

	if (FlxG.sound.music != null)
		FlxG.sound.music.stop();
	FlxG.sound.music = null;
	var sound = FlxG.sound.play(Paths.sound('gameOverEnd'));
	var secsLength:Float = sound.length / 1000;
	var wait = 0.7;
	var fadeOut = secsLength - 0.7;
	if (fadeOut < 0.5) {
		fadeOut = secsLength;
		wait = 0;
	}
	new FlxTimer().start(wait, function(tmr:FlxTimer) {
		FlxG.camera.fade(FlxColor.BLACK, fadeOut, false, function() {
			MusicBeatState.skipTransOut = true;
			FlxG.switchState(new PlayState());
		});
	});
}
