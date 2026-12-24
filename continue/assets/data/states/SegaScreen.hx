import funkin.backend.MusicBeatState;
import hxvlc.flixel.FlxVideoSprite;

var video = new FlxVideoSprite(0, 0);

function postCreate() {
    MusicBeatState.skipTransIn = true;
    bg = new FlxSprite().makeGraphic(200, 200, 0xFFDFDFDF);
    bg.scale.set(20, 20);
	add(bg);
    bg.alpha = 0;

    daVidya();
}

function onFocus() {
    if (video != null) {
      
    }
}

function update() {
 if (controls.ACCEPT) {video.destroy(); FlxG.switchState(new ModState("TitleScreen"));return;}

}

function daVidya() {
	video.load(Paths.video('top 10 yt to mp4 downloads of all time'), [(':no-audio')]);
    video.antialiasing = false;
	video.scale.set(2.5, 2.5);
	video.visible = true;
	video.play();

	video.bitmap.onFormatSetup.add(function():Void {
        if (video.bitmap != null && video.bitmap.bitmapData != null) {
            video.updateHitbox();
            video.screenCenter();
            new FlxTimer().start(0.4, () -> {
                bg.alpha = 1;
            });

            new FlxTimer().start(1.5, () -> {
                FlxG.sound.play(Paths.sound('sega'));
            });
     	}
    }); 

	add(video);

    video.bitmap.onEndReached.add(() -> {
        video.destroy();
        MusicBeatState.skipTransOut = true;
        FlxG.switchState(new ModState("TitleScreen"));
    });
}