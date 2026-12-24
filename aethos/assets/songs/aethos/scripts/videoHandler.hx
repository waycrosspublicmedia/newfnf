import openfl.Lib;
import hxvlc.flixel.FlxVideoSprite;

import openfl.display.BlendMode;

static var camVideo:FlxCamera;
static var camBrain:FlxCamera;
static var camBrainChars:FlxCamera;
static var camFire:FlxCamera;

function postCreate() {
    FlxG.cameras.add(camVideo = new FlxCamera(), false).bgColor = 0;
    FlxG.cameras.add(camBrain = new FlxCamera(), false).bgColor = 0;
    FlxG.cameras.add(camBrainChars = new FlxCamera(), false).bgColor = 0;
    FlxG.cameras.add(camFire = new FlxCamera(), false).bgColor = 0;

    camBrain.alpha = camBrainChars.alpha = camFire.alpha = 0.001;
    for (brainChars in [strumLines.members[1].characters[2], strumLines.members[1].characters[3]]) {
        brainChars.camera = camBrainChars;
    }

    add(camBrainFollow = new FunkinSprite(0, 0).makeGraphic(1, 1, FlxColor.TRANSPARENT));
    camBrainFollow.screenCenter();

    initVideos();
    shaderHandler();
}

var fireShader:CustomShader = new CustomShader('fireShader');
var heatShader:CustomShader = new CustomShader('p3heatwave');

var transparentGradientShader = new CustomShader('transparentGradient');

var zoomBlurShader = new CustomShader("box_blur");

function shaderHandler() {
    fireObject = new FunkinSprite(0, 0).makeGraphic(FlxG.width * 4, FlxG.height * 1.3, FlxColor.GREEN);
    fireObject.screenCenter();
    
    fireObject.blend = BlendMode.ADD;

    fireObject.flipY = true;
    fireObject.alpha = 0.001;
    insert(members.indexOf(strumLines.members[1].characters[3]) + 1, fireObject);

    strumLines.members[1].characters[3].shader = transparentGradientShader;

    heatShader.time = 0;
    heatShader.speed = 0.5;
    heatShader.even = false;
    heatShader.strength = 3;

    camBrain.addShader(heatShader);
    camBrainChars.addShader(heatShader);

    zoomBlurShader.hset("u_radius", 0);
    zoomBlurShader.hset("u_horizontal", true);
}

var theDeed:FlxVideoSprite;
var theBrain1:FlxVideoSprite;
var theBrain2:FlxVideoSprite;
var deedActive:Bool = false;
var brain1Active:Bool = false;
var brain2Active:Bool = false;

function initVideos() {
    theDeed = new FlxVideoSprite(0, 0);
    theDeed.load(Assets.getPath(Paths.video('aethos/thedeed')), [':no-audio']);

    theBrain2 = new FlxVideoSprite(0, 0);
    theBrain2.load(Assets.getPath(Paths.video('aethos/thebrain2')), [':no-audio']);

    theBrain1 = new FlxVideoSprite(0, 0);
    theBrain1.load(Assets.getPath(Paths.video('aethos/thebrain1')), [':no-audio']);

    addVideoThing(theDeed, camVideo);
    addVideoThing(theBrain2, camBrain);
    addVideoThing(theBrain1, camBrain);

    theDeed.bitmap.onEndReached.add(() -> {
        deedActive = false;
        theDeed.destroy();
    });
}

function addVideoThing(video:FlxVideoSprite, camera:FlxCamera) {
    // load() preloads metadata without starting a later-phase cutscene.
    video.cameras = [camera];
    video.alpha = 0.001;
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

function onSongStart() {
    for (videoItems in [theDeed, theBrain1, theBrain2]) {
        videoItems.stop();
        videoItems.bitmap.time = 0;
    }
}

function stepHit(curStep:Int) {
    switch (curStep) {
        case 2206:
            deedActive = true;
            theDeed.play();
        case 2205:
            theDeed.alpha = 1.0;
        case 2452:
            FlxTween.tween(theDeed, {alpha: 0.0}, 1.0, {ease: FlxEase.sineOut});
        case 2463:
            fireObject.shader = fireShader;
            brain1Active = true;
            theBrain1.play();
        case 2470:
            camVideo.alpha = 0.001;
            camBrain.alpha = camBrainChars.alpha = camFire.alpha = 1.0;
            fireObject.alpha = 0.2;

            fireObject.camera = camFire;

            camFire.fade(0xFF000000, 5, true);
            theBrain1.alpha = theBrain2.alpha = camBrainChars.alpha = camFire.alpha = 1.0;
        case 2590:
            brain2Active = true;
            theBrain2.play();
        case 2592:
            brain1Active = false;
            theBrain1.alpha = 0.001;
            theBrain1.destroy();
        case 2652:
            for (brainCamItems in [camBrain, camBrainChars, camFire]) {
                FlxTween.tween(brainCamItems, {zoom: brainCamItems.zoom + 4}, 0.4, {ease: FlxEase.quartIn});

                brainCamItems.follow(camBrainFollow);
            }
            FlxTween.tween(camBrainFollow, {x: strumLines.members[1].characters[3].getPosition().x + 30, y: strumLines.members[1].characters[3].getPosition().y + 40}, 0.4, {ease: FlxEase.quartIn});
        case 2656:
            for (brainCamItems in [camBrain, camBrainChars, camFire]) {
                FlxTween.cancelTweensOf(brainCamItems);
            }

            FlxTween.cancelTweensOf(camBrainFollow);

            camBrain.zoom = camBrainChars.zoom = camFire.zoom = 1.0;
            FlxTween.tween(camBrainFollow, {x: 639.5, y: 359.5}, 0.01);
        case 2720:
            brain2Active = false;
            theBrain2.alpha = 0.001;
            theBrain2.destroy();

            fireObject.alpha = 0.001;
            fireObject.shader = null;
        case 3312:
            fireObject.shader = fireShader;
            fireObject.alpha = 1;
        case 3605:
            fireObject.shader = null;
            fireObject.alpha = 0;
    }
}

var shaderTimer:Float = 0;

function update(elapsed) {
    if (!PlayState.instance.paused) {
        resumeActiveVideos();
    }

    if (Options.gameplayShaders) {
        shaderTimer += elapsed;

        heatShader.hset("iTime", shaderTimer);
        fireShader.hset("iTime", shaderTimer);
    }
}

function onFocus() {
    if (!PlayState.instance.paused) resumeActiveVideos();
}

function onGamePause() {
    if (theDeed?.bitmap != null) theDeed.pause();
    if (theBrain1?.bitmap != null) theBrain1.pause();
    if (theBrain2?.bitmap != null) theBrain2.pause();
}

function resumeActiveVideos() {
    if (deedActive && theDeed?.bitmap != null && !theDeed.bitmap.isPlaying) theDeed.resume();
    if (brain1Active && theBrain1?.bitmap != null && !theBrain1.bitmap.isPlaying) theBrain1.resume();
    if (brain2Active && theBrain2?.bitmap != null && !theBrain2.bitmap.isPlaying) theBrain2.resume();
}
