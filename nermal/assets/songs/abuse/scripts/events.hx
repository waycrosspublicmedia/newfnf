import flixel.addons.effects.FlxSkewedSprite;
importScript('data/scripts/HandyDandy');
var lasangaGroup:FlxSpriteGroup;
var gfAnim:FunkinSprite;
var odie:FunkinSprite;
var boomerang:FunkinSprite;
var color = new CustomShader('ColorCorrection');

function postCreate() {
	lasangaGroup = new FlxSpriteGroup();
	if (!PlayState.isStoryMode)
		camGame.visible = false;

	for (i in 0...5) {
		var shadow = new FunkinSprite(0, 0, Paths.image('stages/Kitchen/shadow'));
		shadow.antialiasing = true;
		shadow.alpha = 0.5;
		shadow.y = 620;
		shadow.x = 2400 + i * 200;
		shadow.scale.set(0.5, 0.5);
		shadow.updateHitbox();

		var shadowOffset:Float = -40;
		var lasagna = new FunkinSprite(0, 0, Paths.image('stages/Kitchen/lasagnabg'));
		if (i == 0) {
			lasagna.addAnim('LasagnaSergeant', 'LasagnaSergeant', 24, true);
			lasagna.playAnim('LasagnaSergeant', true);
			lasagna.y = (shadow.y - 90) + shadowOffset;
		} else {
			lasagna.addAnim('LasagnaGoons', 'LasagnaGoons', 24, true);
			lasagna.playAnim('LasagnaGoons', true);
			lasagna.y = (shadow.y - 60) + shadowOffset;
		}

		lasagna.x = (shadow.x - -30);
		lasagna.scale.set(1, 1);
		lasagna.updateHitbox();
		lasagna.moves = true;
		lasangaGroup.add(shadow);
		lasangaGroup.add(lasagna);
	}

	odie = new FunkinSprite(-90, 370, Paths.image('stages/Kitchen/Odie'));
	odie.addAnim('anim', 'ODIERUN', 24, true);
	odie.playAnim('anim');
	insert(members.indexOf(stage.getSprite('kitchen_left')), odie);

	remove(gf);
	insert(members.indexOf(odie), gf);

	insert(members.indexOf(gf) + 1, lasangaGroup);

	gfAnim = new FunkinSprite(gf.x, gf.y, Paths.image('stages/Kitchen/GfCatchAni'));
	gfAnim.addAnim('anim', 'GfCatch', 24, false, true, CoolUtil.numberArray(28, 0));
	gfAnim.addAnim('fall', 'GfCatch', 24, false, true, [29]);
	gfAnim.visible = false;
	insert(members.indexOf(gf), gfAnim);

	boomerang = new FunkinSprite(odie.x, odie.y - 100, Paths.image('stages/Kitchen/Boomerang'));
	boomerang.moves = true;
	boomerang.angularVelocity = 1700;
	insert(members.indexOf(odie) + 1, boomerang);

	camGame.addShader(color);

	color.hue = 0;
	color.contrast = 0;
	color.saturation = 0;
	color.brightness = 0;


}

public function makeWalk() {
	for (a in 0...lasangaGroup.length) {
		lasangaGroup.members[a].velocity.x = -200;
		lasangaGroup.members[a].moves = true;
	}
}

function onEvent(e) {
	if (e.event.name == 'STAGE_EVENT') {
		switch (e.event.params[0]) {
			case 'lasagna walk':
				makeWalk(); // couldve just used hscript call but whatever
				stage.getSprite('door').playAnim('open');
			case 'odie':
				gf.visible = false;
				gfAnim.visible = true;
				gfAnim.playAnim('anim');
				FlxTween.tween(boomerang, {x: 1900}, 0.45, {
					onComplete: function() {
						boomerang.visible = false;
					}
				});
				FlxTween.tween(odie, {x: 1200}, 0.5, {
					onComplete: function() {
						FlxTween.tween(odie, {x: 2500}, 0.7);
						new FlxTimer().start(0.33, function() {
							gfAnim.playAnim('fall');
							FlxTween.tween(gfAnim, {x: 2500}, 0.45);
							FlxTween.tween(gfAnim, {y: gfAnim.y + 200}, 0.45, {ease: FlxEase.cubeIn});
						});
						FlxTween.tween(odie, {y: odie.y - 200}, 0.45, {
							ease: FlxEase.cubeOut,
							onComplete: function() {
								FlxTween.tween(odie, {y: odie.y + 200}, 0.3, {ease: FlxEase.cubeIn});
							}
						});
					}
				});
		}
	}
}

function postUpdate(elapsed:Float) {
	// trace(gfAnim.globalCurFrame);
}

function beatHit(beat) {
	switch (beat) {
		case 280:
			color.saturation = -100;
		case 284:
			color.saturation = 0;
		case 464:
			color.contrast = 40;
			color.hue = -10;
	}
}
function onSongStart() {
	if (PlayState.isStoryMode && FlxG.save.data.mechanicWarning && !FlxG.save.data.pussyMode && !weekSongsPlayed.contains(curSong.toLowerCase())) {
		mechWarn = true;
		warning = new FunkinSprite(0, 0, Paths.image('game/warning' + (FlxG.save.data.useOldNotes ? "_OLD" : "")));
		warning.addAnim('warn', 'warn', 12, false);
		warning.playAnim('warn');
		warning.scale.set(0.8, 0.8);
		warning.antialiasing = true;
		warning.screenCenter();
		warning.cameras = [camHUD];
		insert(50, warning);
		new FlxTimer().start(5, function() {
			FlxTween.tween(warning, {alpha: 0}, 1, {ease: FlxEase.linear});
		});
	}

	camGame.visible = true;
}

