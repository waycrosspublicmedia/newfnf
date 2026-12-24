import hxvlc.flixel.FlxVideoSprite;

var camOver:FlxCamera = new FlxCamera();
var restart:Bool = false;

function create(event) {
    event.cancel();

    // Web port: was `FlxG.sound.music = false;` (native turns that into null; in JavaScript it stays `false`
    // and the engine crashed calling music.get_time()).
    if (FlxG.sound.music != null) FlxG.sound.music.stop();
    FlxG.sound.music = null;
    camOver.bgColor = 0x0;
    FlxG.cameras.add(camOver, false);

    add(sprite = new FlxSprite().loadGraphic(Paths.image("game/gameover/image-49")));
    sprite.camera = camOver;
    sprite.visible = false;
    sprite.setGraphicSize(FlxG.width, FlxG.height);
    sprite.screenCenter();

    add(sprite_2 = new FlxSprite().loadGraphic(Paths.image("game/gameover/Void")));
    sprite_2.camera = camOver;
    sprite_2.visible = false;
    sprite_2.setGraphicSize(FlxG.width, FlxG.height);
    sprite_2.screenCenter();

    var video = new FlxVideoSprite(0, 0);
    video.load(Assets.getPath(Paths.video('Static-Death')));
    video.play();
    video.alpha = 0;
    video.bitmap.onFormatSetup.add(() -> {
        video.setGraphicSize(FlxG.width, FlxG.height);
        video.screenCenter();
    });
    video.bitmap.onEndReached.add(function() {
       video.destroy();  
       gameOverLoop();
    });
    video.camera = camOver;
    add(video);

    FlxTween.tween(video, {alpha: 1}, 2, {startDelay: 1});
    FlxTween.tween(video, {alpha: 0}, 2, {startDelay: 12});
    new FlxTimer().start(11, function(ola:FlxTimer) {
        sprite.visible = true;
    });
}

function gameOverLoop() {
    FlxG.sound.playMusic(Paths.music("gameOver"));
}

function update(elpased:Float) {
    if (controls.ACCEPT && !restart) {
        restart = true;
        sprite.visible = false;
        sprite_2.visible = true;
        if (FlxG.sound.music != null)
		FlxG.sound.music.stop();
	    FlxG.sound.music = null;
        new FlxTimer().start(1.5, function(tmr:FlxTimer) {
			FlxG.switchState(new PlayState());
	});
    }

    if (controls.BACK) FlxG.switchState(new ModState("MainMenu"));
}