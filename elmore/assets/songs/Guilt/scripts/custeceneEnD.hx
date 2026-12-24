import hxvlc.flixel.FlxVideoSprite;

var playVideo:Bool = true;
var video:FlxVideoSprite = new FlxVideoSprite();

function postCreate() {
    video = new FlxVideoSprite(0, 0);
    video.load(Assets.getPath(Paths.video('thegrieving')), [':input-repeat=65535']);
    video.bitmap.onFormatSetup.add(() -> {
    video.setGraphicSize(FlxG.width, FlxG.height);
    video.screenCenter();
    });
    video.bitmap.onEndReached.add(function() {
    video.destroy();  
    });
    video.camera = camVideos;
    add(video);
}

function onSongEnd(event:CancellableEvent) {
    if (playVideo) {
    event.cancel();
    
    // Web port: window.fullscreen removed (needs a user gesture in browsers).
    playVideo = false;
    video.play();
  }
  trace(video,"mola si estoy reproducido xdddd");
}