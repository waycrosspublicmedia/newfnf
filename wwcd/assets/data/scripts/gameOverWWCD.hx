import hxvlc.flixel.FlxVideoSprite;
import sys.FileSystem;

var camFag:FlxCamera;
var deathVideo:FlxVideoSprite;

function create(event){
    event.cancel();

    camFag = new FlxCamera();
    camFag.bgColor = FlxColor.TRANSPARENT;
    FlxG.cameras.add(camFag, false);

    if (PlayState.SONG.meta.name == "To You") { //TEMPORARY FIX CUZ FOR SOME REAOSN IT WONT FUCKING RECONGISE WHEN THERE ISNT A VIDEO THERE
        FlxG.switchState(new PlayState());
        return;
    }

    deathVideo = new FlxVideoSprite();
    deathVideo.load(Paths.video("death/" + PlayState.SONG.meta.name));
    deathVideo.antialiasing = false;
    // Web port: removed `deathVideo.setGraphicSize(deathVideo.width/FlxG.width, deathVideo.height/FlxG.height);`
    // (a no-op on desktop, where the sprite is still 0x0 here; on the web it shrank the video to one pixel)
    deathVideo.cameras = [camFag];

    deathVideo.bitmap.onEndReached.add(function() {
        FlxG.switchState(new PlayState());
    });

    add(deathVideo);
    deathVideo.play();
}

function update(){
    if (FlxG.keys.justPressed.ENTER) {
        FlxG.switchState(new PlayState());
    }
}