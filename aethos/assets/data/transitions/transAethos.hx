import openfl.Lib;
import hxvlc.flixel.FlxVideoSprite;

var loadingVideo:FlxVideoSprite;

function create(event) {
    event.cancel();
    transitionTween?.cancel();

    remove(blackSpr);
	remove(transitionSprite);

    add(blackout = new FunkinSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK));

    loadingVideo = new FlxVideoSprite(0, 0);
    loadingVideo.load(Assets.getPath(Paths.video('loadingscreen')), [':no-audio', ':input-repeat=65535']);
    addVideoThing(loadingVideo);
    
    transHandler();
}

function addVideoThing(video:FlxVideoSprite) {
    video.play();
    add(video);

    video.bitmap.onFormatSetup.add(function():Void {
        if (video.bitmap != null && video.bitmap.bitmapData != null) {
            var scale:Float = Math.min(FlxG.width / video.bitmap.bitmapData.width, FlxG.height / video.bitmap.bitmapData.height * 1.007);
            video.setGraphicSize(video.bitmap.bitmapData.width * scale, video.bitmap.bitmapData.height * scale);
            video.updateHitbox();
            video.screenCenter();
        }
    });
}

function transHandler() {
    var newstate = newState != null;

    blackout.alpha = newstate ? 0.0 : 1.0;
    if (newstate) loadingVideo.alpha = 0.001;
    
    FlxTween.tween(blackout, {alpha: newstate ? 1.0 : 0.0}, 0.8, {ease: FlxEase.quadInOut, onComplete: function() {
        if (newstate) runVideo();
		else stopVideo();
	}});
}

function runVideo() {
    loadingVideo.stop();
    loadingVideo.bitmap.time = 0;

    loadingVideo.play();
    FlxTween.tween(loadingVideo, {alpha: 1.0}, 0.4, {ease: FlxEase.sineOut, onComplete: function() {
        goToState();
    }});
}

function stopVideo() {
    FlxTween.tween(loadingVideo, {alpha: 0.0}, 0.4, {ease: FlxEase.sineOut, onComplete: function() {
        goToState();
    }});
}

function goToState() {
    finish();
}

function onFocus() {
    if (loadingVideo != null) {
        if (PlayState.instance != null && PlayState.instance.paused) {
            loadingVideo?.pause();
        } else {
            loadingVideo?.resume();
        }
    }
}

function onGamePause() {
    loadingVideo?.pause();
}
