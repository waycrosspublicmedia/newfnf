import flixel.addons.display.FlxBackdrop;
import flixel.text.FlxTextAlign;
import lime.graphics.Image;
import hxvlc.flixel.FlxVideoSprite;
import funkin.backend.utils.DiscordUtil;

doIconBop = false;
timerStart = false;
isAwesome = false;
isLast = false;
isFlickering = false;

introLength = 2;

video = new FlxVideoSprite(0, 0);

function onCountdown(event) event.cancel();

function postCreate() {
	FlxG.camera.followLerp *= 1.5;

	camOther = new FlxCamera();
   camOther.bgColor = 0;
   FlxG.cameras.add(camOther, false);

	titleCard = new FlxSprite(3000).loadGraphic(Paths.image('stages/continue/sonic1zonething'));
   titleCard.antialiasing = false;
	titleCard.cameras = [camOther];
	titleCard.screenCenter(FlxAxes.Y);
	titleCard.y -= 90;
	titleCard.scale.set(3, 3);
	add(titleCard);

	evilTitleCard = new FlxSprite(3000).loadGraphic(Paths.image('stages/continue/evilzonething'));
   evilTitleCard.antialiasing = false;
	evilTitleCard.cameras = [camOther];
	evilTitleCard.screenCenter(FlxAxes.Y);
	evilTitleCard.y -= 90;
	evilTitleCard.scale.set(3, 3);
	add(evilTitleCard);

	greenHill = new FlxSprite(-3000).loadGraphic(Paths.image('stages/continue/greenHillZone'));
   greenHill.antialiasing = false;
	greenHill.cameras = [camOther];
	greenHill.screenCenter(FlxAxes.Y);
	greenHill.y -= 110;
	greenHill.scale.set(3, 3);
	add(greenHill);

	marble = new FlxSprite(-3000).loadGraphic(Paths.image('stages/continue/marbleWtf'));
   marble.antialiasing = false;
	marble.cameras = [camOther];
	marble.screenCenter(FlxAxes.Y);
	marble.y -= 90;
	marble.scale.set(1.8, 1.8);
	add(marble);

	scary = new FlxSprite().loadGraphic(Paths.image('stages/continue/scary'));
   scary.antialiasing = false;
	scary.screenCenter(FlxAxes.X);
	scary.x -= 200; 
	scary.y -= 90;
	scary.alpha = 0;
	scary.scale.set(4, 4);

	sky = new FlxBackdrop(Paths.image('stages/continue/sky'));
	sky.scale.set(3.35, 3.35);
	sky.x = -370;
	sky.y = 90;
	sky.velocity.y = 25;
	insert(members.indexOf(dad), sky);
	sky.alpha = 0;

	bg = new FlxBackdrop(Paths.image('stages/continue/bg'));
	bg.scale.set(4.5, 4.5);
	bg.y += 100;
	bg.antialiasing = false;
	bg.velocity.x = -75;
	insert(members.indexOf(dad), bg);
	bg.alpha = 0;

	clouds = new FlxBackdrop(Paths.image('stages/continue/clouds'));
	clouds.scale.set(8, 8);
	clouds.scrollFactor.set(0.8, 0.8);
	clouds.antialiasing = false;
	clouds.y += 325;
	clouds.velocity.x = -300;
	insert(members.indexOf(stage.getSprite('moutains')), clouds);
	clouds.alpha = 0;
	
	timeScareShadow = new FlxText(-445, 500, 400, "218");
   timeScareShadow.setFormat(Paths.font("sonic-1-hud-font.otf"), 164, FlxColor.BLACK, "center");
   timeScareShadow.updateHitbox();
	timeScareShadow.scale.set(1, 1.25);
	add(timeScareShadow);
	timeScareShadow.alpha = 0;
	timeScare = new FlxText(-460, 500, 400, "218");
   timeScare.setFormat(Paths.font("sonic-1-hud-font.otf"), 164, FlxColor.WHITE, "center");
   timeScare.updateHitbox();
	timeScare.scale.set(1, 1.25);
	add(timeScare);
	timeScare.alpha = 0;

	star1 = new FlxSprite(timeScare.x, timeScare.y + 75).loadGraphic(Paths.image('stages/continue/countstar'));
	star1.scale.set(1.5, 1.5);
	insert(members.indexOf(timeScare), star1);
	star1.alpha = 0;
	star2 = new FlxSprite(timeScare.x + 340, timeScare.y + 75).loadGraphic(Paths.image('stages/continue/countstar'));
	star2.scale.set(1.5, 1.5);
	insert(members.indexOf(timeScare), star2);
	star2.alpha = 0;

	window.title = 'SONICTHEHEDGEHOG';

	DiscordUtil.changePresenceAdvanced({
		state: window.title,
		details: (PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
		largeImageText: "continue.",
		largeImageKey: "menu"
	});

	camGame.alpha = 0;
	camHUD.alpha = 0;

	FlxTween.tween(greenHill, {x: 440}, 0.75);
	FlxTween.tween(titleCard, {x: 650}, 0.75);

	new FlxTimer().start(1.5, function(tmr:FlxTimer) {
	 	FlxTween.tween(camGame, {alpha: 1}, 1, {ease: FlxEase.quintOut});
	 	FlxTween.tween(camHUD, {alpha: 1}, 1, {ease: FlxEase.quintOut});
	});
	new FlxTimer().start(3, function(tmr:FlxTimer) {
	 	FlxTween.tween(greenHill, {x: -3000}, 0.5);
	 	FlxTween.tween(titleCard, {x: 3000}, 0.5);
	});
}

function stepHit(curStep) {
	switch(curStep) {
		case 1446, 1490, 1535, 1564, 1590, 1601, 1657, 1700, 1704, 1720, 1736, 1745, 1750, 1772, 1783, 1792, 1796, 1811, 1822, 1825: // aw jeez
			addRIP();

		case 528:
			FlxTween.tween(camGame, {alpha: 0}, 4, {ease: FlxEase.fadeIn});
			FlxTween.tween(camHUD, {alpha: 0}, 4, {ease: FlxEase.fadeIn});

		case 577:
			defaultCamZoom = 0.6;
			for (e in [stage.getSprite('ghbg'), stage.getSprite('ghwaterfall'), stage.getSprite('ghwater'), stage.getSprite('flowers'), stage.getSprite('ghground'), boyfriend, dad, hudSprite2])
				e.alpha = 0;

			window.title = '';

			camGame.alpha = 1;

		case 592:
			for (e in [timeScareShadow, timeScare, star1, star2])
				FlxTween.tween(e, {alpha: 1}, 1);

			window.title = '218';

		case 640:
			if (Options.flashingMenu)
				camHUD.flash(FlxColor.RED, 0.5);

			camHUD.alpha = 1;

			if (health > 1)
				health = 1;

			if (downscroll)
				hudSprite.y += 65;
			else
				hudSprite.y -= 65;

			dad.alpha = 1;
			
			for (i in 0...4)
				strumLines.members[1].members[i].x -= 210;
			for (e in [healthBar, healthBarBG])
				e.x -= 150;
			iconP1.alpha = 0;

		case 641:
			timerStart = true;

		case 768, 784, 800, 816, 832, 848, 864, 880, 896:
			sky.alpha = 0.6;
			FlxTween.tween(sky, {alpha: 0}, 0.5);

		case 932:
			if (Options.flashingMenu)
				camGame.flash(FlxColor.RED, 1);

			sky.alpha = 1;	

		case 1920:
			FlxTween.tween(camGame, {alpha: 0}, 1, {ease: FlxEase.fadeIn});

			for (i in 0...4)
				FlxTween.tween(strumLines.members[1].members[i], {x: strumLines.members[1].members[i].x + 210}, 1, {ease: FlxEase.circOut});
			for (e in [healthBar, healthBarBG])
				FlxTween.tween(e, {x: e.x + 150}, 0.25, {ease: FlxEase.circInOut});

			FlxTween.tween(marble, {x: 500}, 0.75);
			FlxTween.tween(titleCard, {x: 650}, 0.75);

			new FlxTimer().start(2, function(tmr:FlxTimer) {
			 	FlxTween.tween(marble, {x: -3000}, 0.5);
			 	FlxTween.tween(titleCard, {x: 3000}, 0.5);
			});

		case 1952:
			camGame.alpha = 1;

			sky.alpha = 0;
			defaultCamZoom = 0.45;
			for (e in [stage.getSprite('light'), stage.getSprite('lightning'), stage.getSprite('mclouds'), stage.getSprite('mmoutains'), stage.getSprite('mground'), boyfriend, iconP1, hudSprite2])
				e.alpha = 1;

			if (downscroll)
				hudSprite.y -= 65;
			else
				hudSprite.y += 65;

			dad.y -= 16;
			boyfriend.x += 250;
			boyfriend.y -= 28;

			for (e in [timeScareShadow, timeScare, star1, star2])
			 	e.alpha = 0;
			
			timerStart = false;
			window.title = '';
			
			lightningStrike();
			
		case 2080, 2336:
			lightningStrike();

		case 2208:
			defaultCamZoom = 0.35;
			isAwesome = true;

			lightningStrike();
		
		case 2448:
			for (e in [camGame, healthBar, healthBarBG, iconP1, hudSprite, hudSprite2]) {
			 	FlxTween.tween(e, {alpha: 0}, 0.5, {ease: FlxEase.fadeIn, onComplete: function() {
			 		for (e in [stage.getSprite('light'), stage.getSprite('lightning'), stage.getSprite('mclouds'), stage.getSprite('mmoutains'), stage.getSprite('mground')])
						e.alpha = 0;
				}});
			}

			for (i in 0...4)
				FlxTween.tween(strumLines.members[1].members[i], {x: strumLines.members[1].members[i].x - 210}, 1, {ease: FlxEase.circOut});

			isAwesome = false;
			defaultCamZoom = 0.6;


		case 2464:
			daVidya();

		case 2720:
			dad.alpha = 0;
			if (health > 1)
				health = 1;

			timerStart = true;

			for (e in [healthBar, healthBarBG])
				e.x -= 150;
			
		case 2736:
			camGame.alpha = 1;

			if (downscroll)
				hudSprite.y += 65;
			else
				hudSprite.y -= 65;

			hudSprite.alpha = 1;

			for (e in [timeScareShadow, timeScare, star1, star2, bg, healthBar, healthBarBG])
				e.alpha += 0.2;

		case 2740, 2744, 2748:			
			for (e in [timeScareShadow, timeScare, star1, star2, bg, healthBar, healthBarBG, dad])
				e.alpha += 0.2;

		case 2752:
			for (e in [timeScareShadow, timeScare, star1, star2, bg, healthBar, healthBarBG, dad])
				e.alpha = 1;

		case 3264:
			for (e in [camGame, camHUD])
				FlxTween.tween(e, {alpha: 0}, 0.5, {ease: FlxEase.fadeIn});

		case 3288:
			for (e in [timeScareShadow, timeScare, star1, star2]) {
				e.scrollFactor.set(0, 0);
				e.y += 50;
			}

			FlxTween.tween(evilTitleCard, {x: 650}, 0.75);

			new FlxTimer().start(3, function(tmr:FlxTimer) {
			 	FlxTween.tween(evilTitleCard, {x: 3000}, 0.5);
			});

			if (downscroll)
				hudSprite.y -= 65;
			else
				hudSprite.y += 65;
				
			timeScare.screenCenter(FlxAxes.X);
			timeScareShadow.x = timeScare.x + 15;
			star1.x = timeScare.x;
			star2.x = timeScare.x + 340;
			
			bg.alpha = 0;

			defaultCamZoom = 0.5;

			for (e in [clouds, stage.getSprite('moutains'), stage.getSprite('ground'), stage.getSprite('tree'), iconP1, hudSprite2])
				e.alpha = 1;

			for (e in [healthBar, healthBarBG])
				e.x += 150;

			boyfriend.x -= 50;
			boyfriend.y += 150;
			dad.x += 200;
			dad.y += 132;

		case 3296:
			for (e in [camGame, camHUD])
				e.alpha = 1;

			for (i in 0...4)
				strumLines.members[1].members[i].x += 210;

			isLast = true;

		case 3552:
			isAwesome = true;

		case 3568:
			stage.getSprite('pc2').alpha = 1;

		case 3584:
			if (downscroll)
				FlxTween.tween(camHUD, {alpha: 0}, 0.5, {ease: FlxEase.fadeIn});
			else {
				for (e in [strumLines.members[1], healthBar, healthBarBG, hudSprite, hudSprite2, iconP1])
					e.cameras = [camGame];

				for (i in 0...4) {
					strumLines.members[1].members[i].scale.set(12, 12);
					strumLines.members[1].members[i].x = 210 * i;
					strumLines.members[1].members[i].x += 560;
					strumLines.members[1].members[i].y -= 250;
				}
					
				for (note in strumLines.members[1].notes)
					note.scale.set(12, 12);

				remove(strumLines);
				insert(members.indexOf(stage.getSprite('pc2')), strumLines);

				for (e in [healthBar, healthBarBG]) {
					e.x += 150;
					e.y += 300;
				}

				healthBar.scale.set(1.662, 1.636);
				healthBarBG.scale.set(1.668, 1.79);
				remove(healthBar);
				remove(healthBarBG);
				insert(members.indexOf(stage.getSprite('pc2')), healthBar);
				insert(members.indexOf(healthBar), healthBarBG);
				
				hudSprite.x -= 370;
				hudSprite.y -= 315;
				remove(hudSprite);
				insert(members.indexOf(stage.getSprite('pc2')), hudSprite);

				hudSprite2.x -= 370;
				hudSprite2.y += 315;
				remove(hudSprite2);
				insert(members.indexOf(stage.getSprite('pc2')), hudSprite2);

				remove(iconP1);
				iconP1.scale.set(1.2, 1.2);
				insert(members.indexOf(stage.getSprite('pc2')), iconP1);
				defaultCamZoom = 0.15;
			}

		case 3596:
			timerStart = false;
			window.title = '';
			
		case 3600:
			isFlickering = true;
			new FlxTimer().start(1, function(tmr:FlxTimer) {
					isFlickering = false;
					insert(members.indexOf(stage.getSprite('pc2')), scary);
			 		scary.alpha = 1;
					for (e in [timeScareShadow, timeScare, star1, star2, dad, boyfriend, clouds, stage.getSprite('moutains'), stage.getSprite('ground'), stage.getSprite('tree'), strumLines.members[1], healthBar, healthBarBG, hudSprite, hudSprite2, iconP1])
						e.alpha = 0;
			}); 				
	}
}

function beatHit(curBeat) {
	if (curBeat >= 752 && curBeat <= 803 && curBeat % 2 == 0) {
		addRIP();
	}
}

function onCameraMove(e) {
	if (isAwesome) {
		if (isLast)
			e.position.set(250, 100);
		else
			e.position.set(250, -250);
	}
}

function postUpdate() {
	if (curStep < 592) {
		DiscordUtil.changePresenceAdvanced({
			state: (PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
			details: "SONICTHEHEDGEHOG",
			largeImageText: "continue.",
			largeImageKey: "fakependrive1"
		});
	}
	if (curStep >= 592 && curStep < 1952 || curStep >= 2720 && curStep < 3296) {
		DiscordUtil.changePresenceAdvanced({
			state: (PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
			details: "IT COUNTS DOWN",
			largeImageText: window.title,
			largeImageKey: "pendrive3d"
		});
	}
	if (curStep >= 1952 && curStep < 2720) {
		DiscordUtil.changePresenceAdvanced({
			state: (PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
			details: "",
			largeImageText: "continue.",
			largeImageKey: "fakependrive2"
		});
	}
	if (curStep >= 3296 && curStep < 3596) {
		DiscordUtil.changePresenceAdvanced({
			state: (PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
			details: "do you want to see me like this?",
			largeImageText: window.title,
			largeImageKey: "fakependrive3"
		});
	}
	if (curStep >= 3596) {
		DiscordUtil.changePresenceAdvanced({
			state: (PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
			details: "",
			largeImageText: "0",
			largeImageKey: "nothing"
		});
	}


	if (curStep >= 3584) {
		iconP1.x = -405;

		if (downscroll)
			iconP1.y = 285;
		else
			iconP1.y = 885;
	}
	else {
		iconP1.x = 0;

		if (downscroll)
			iconP1.y = -15;
		else
			iconP1.y = 585;
	}

	if (timerStart) {
		timeScareShadow.text = Std.string(Std.int(inst.length / 1000 - (inst.time / 1000)) - 5);
		timeScare.text = Std.string(Std.int(inst.length / 1000 - (inst.time / 1000)) - 5);
		if (isLast)
			window.title = timeScare.text + '                                                                                                                                                                                  do you want to see me like this?';
		else
			window.title = timeScare.text;
	}

	if (isFlickering && Options.flashingMenu) {
		for (e in [timeScareShadow, timeScare, star1, star2, dad, boyfriend, clouds, stage.getSprite('moutains'), stage.getSprite('ground'), stage.getSprite('tree'), strumLines.members[1], healthBar, healthBarBG, hudSprite, hudSprite2, iconP1])
			e.alpha = FlxG.random.float(0,1);
	}
}

function addRIP() {
	var rip:FlxText = new FlxText(0, 0, 400, "R.I.P");
	rip.cameras = [camHUD];
   rip.setFormat(Paths.font("sonic-1-title-card.ttf"), 64, FlxColor.RED, "center");
   rip.updateHitbox();
	rip.alpha = 0;
	insert(members.indexOf(healthBar) + 1, rip);

	var ripShadow:FlxText = new FlxText(10, 0, 400, "R.I.P");
	ripShadow.cameras = [camHUD];
   ripShadow.setFormat(Paths.font("sonic-1-title-card.ttf"), 64, FlxColor.BLACK, "center");
   ripShadow.updateHitbox();
	ripShadow.alpha = 0;
	insert(members.indexOf(rip), ripShadow);

	rip.x = FlxG.random.int(-50, 600);
	rip.y = FlxG.random.int(0, 500);
	ripShadow.x = rip.x + 10;
	ripShadow.y = rip.y;

	FlxTween.tween(ripShadow, {alpha: 1}, 1);
	FlxTween.tween(rip, {alpha: 1}, 1, {onComplete: function() {
		new FlxTimer().start(4, function() {
			FlxTween.tween(ripShadow, {alpha: 0}, 1);
			FlxTween.tween(rip, {alpha: 0}, 1, {onComplete: function() {
					remove(ripShadow);
					remove(rip);
			}});
		});
	}});
}

function lightningStrike() { // what a mess
	stage.getSprite('light').animation.play('light');
	stage.getSprite('lightning').animation.play('lightning');

	var white:FlxSprite = new FlxSprite().makeGraphic(200, 200, FlxColor.WHITE); // i made the size 8000 x 8000 before and it increased memory by 300mb holy shit NEVER AGAIN
	white.screenCenter();
	white.scale.set(20, 20);

	if (Options.flashingMenu)
		insert(members.indexOf(dad), white);

	dad.colorTransform.color = FlxColor.BLACK;
	boyfriend.colorTransform.color = FlxColor.BLACK;

	for (e in [hudSprite, hudSprite2, healthBar, healthBarBG, iconP1])
		e.color = FlxColor.BLACK;

	for (i in 0...4)
		strumLines.members[1].members[i].color = FlxColor.BLACK;
	for (note in strumLines.members[1].notes)
		note.color = FlxColor.BLACK;

	for (e in [dad, boyfriend, hudSprite, hudSprite2, healthBar, healthBarBG, iconP1])
		FlxTween.color(e, 4.5, FlxColor.BLACK, FlxColor.WHITE);

	for (i in 0...4)
		FlxTween.color(strumLines.members[1].members[i], 4.5, FlxColor.BLACK, FlxColor.WHITE);
	for (note in strumLines.members[1].notes)
		FlxTween.color(note, 4.5, FlxColor.BLACK, FlxColor.WHITE);

	FlxTween.tween(white, {alpha: 0}, 4.5);
}

function onFocus() {
   if (video != null) {
      if (paused)
         video.pause();
      else
      	video.resume();
   }
}

function onGamePause() {
   paused = true;
   persistentUpdate = false;
   persistentDraw = true;
   if (video != null)
      video.pause();
}

function update(elapsed) {
   if (!paused && video != null)
      video.resume();
}

function daVidya() {
	video.load(Paths.video('continueLyrics'), [':no-audio']);
	video.scale.set(2, 2);

	video.visible = true;
	video.play();

	video.bitmap.onFormatSetup.add(function():Void {
      if (video.bitmap != null && video.bitmap.bitmapData != null) {
         video.updateHitbox();
         video.screenCenter();
     	}
   }); 

	insert(members.indexOf(boyfriend), video);
   video.cameras = [camHUD];

   video.bitmap.onEndReached.add(() -> {
      video.destroy();
   });
}

function onSongEnd() {
	FlxG.save.data.continueBeat = true;
}