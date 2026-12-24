import funkin.game.PlayState;
import funkin.backend.utils.DiscordUtil;
import hxvlc.flixel.FlxVideoSprite;

canSkip = false;

video = new FlxVideoSprite(0, 0);

function create(event) {
	DiscordUtil.changePresenceAdvanced({
		state: "DEAD",
		details: "R.I.P R.I.P R.I.P R.I.P R.I.P R.I.P R.I.P R.I.P",
		largeImageText: "R.I.P",
		largeImageKey: "nothing"
	});

	event.cancel();
	
	deathCam = new FlxCamera();
   deathCam.bgColor = FlxColor.BLACK;
   FlxG.cameras.add(deathCam, false);

   video.load(Paths.video('couldntbeme'), [':input-repeat=65535']);
	video.scale.set(0.8, 0.8);
	video.cameras = [deathCam];
	video.bitmap.onFormatSetup.add(function():Void {
      if (video.bitmap != null && video.bitmap.bitmapData != null) {
         video.updateHitbox();
         video.screenCenter();
     	}
   }); 
   add(video);
	
	video.alpha = 0;
  
   video.play();

	scary = new FlxSprite().loadGraphic(Paths.image('stages/continue/scary'));
   scary.antialiasing = false;
	scary.scale.set(1.75, 1.75);
	scary.cameras = [deathCam];
	scary.screenCenter();
	scary.alpha = 0;
	add(scary);

	scary2 = new FlxSprite().loadGraphic(Paths.image('stages/continue/scary2'));
   scary2.antialiasing = false;
	scary2.scale.set(1.25, 1.25);
	scary2.cameras = [deathCam];
	scary2.screenCenter();
	scary2.alpha = 0;
	add(scary2);

	if (Options.flashingMenu) { // wtf am i doing
		FlxG.sound.playMusic(Paths.music('buzz'), 0.9, false);
		scary.alpha = 1;
		new FlxTimer().start(0.25, () -> {
			scary2.alpha = 1;
			new FlxTimer().start(0.25, () -> {
				scary2.alpha = 0;
				new FlxTimer().start(0.25, () -> {
					scary2.alpha = 1;
				});
			});
		});

		new FlxTimer().start(1, () -> {
			FlxG.sound.music.volume = 0;
			scary.alpha = 0;
			scary2.alpha = 0;
			deathCam.flash(FlxColor.WHITE, 3);
			new FlxTimer().start(4, () -> {
				video.alpha = 1;
				canSkip = true;
			});
		});
	}
	else {
		new FlxTimer().start(2, () -> {
			video.alpha = 1;
			canSkip = true;
		});
	}
}

function update() {
	

	if (controls.ACCEPT && canSkip) {
		video.destroy();
		FlxG.switchState(new PlayState());
 	}

  	if (controls.BACK) {
		video.destroy();
		FlxG.switchState(new MainMenuState());
 	}
}

function onFocus() {
   if (video != null) {
      
   }
}