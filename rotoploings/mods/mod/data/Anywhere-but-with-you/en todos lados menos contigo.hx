import objects.VideoSprite;
import substates.GameOverSubstate;
import psychlua.LuaUtils;

import objects.VideoSprite;
import sys.FileSystem;

function onCreate() {
	try {
		var dummyPath:String = Paths.video('maximo');
		if (!FileSystem.exists(dummyPath)) {
			trace('VideoWarmUp: dummy video missing (' + dummyPath + '), skipping warm-up');
			return;
		}
		var dummyVideo:VideoSprite = new VideoSprite(dummyPath, true, false, false);
		if (dummyVideo.videoSprite != null) {
			dummyVideo.videoSprite.visible = false;
			if (dummyVideo.videoSprite.bitmap != null)
				dummyVideo.videoSprite.bitmap.visible = false;
		}
		game.add(dummyVideo);
		dummyVideo.play();
		trace('VideoWarmUp: primed VLC decoder pipeline (self-destroys on end)');
	} catch (e:Dynamic) {
		trace('VideoWarmUp: warm-up skipped (' + e + ')');
	}
}

var video:VideoSprite;

var camVideo:FlxCamera;
var fxCam:FlxCamera;

var distort = game.createRuntimeShader("distort");
var color = game.createRuntimeShader("ColorCorrection");

function onCreate()
{
    game.skipCountdown = true;

    fxCam = new FlxCamera();
    fxCam.bgColor = 0x0;
    
    color.setFloat("saturation", 0);
    color.setFloat("brightness", -100);
    color.setFloat("contrast", 0);

    fxCam.setFilters([new ShaderFilter(color), new ShaderFilter(distort)]);
    camGame.setFilters([new ShaderFilter(color)]);
    camHUD.setFilters([new ShaderFilter(color)]);

    distort.setFloat("Amp", 0);

    FlxG.camera.bgColor = 0x0;

    camVideo = new FlxCamera();
    camVideo.bgColor = 0x0;

    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.remove(camOther, false);
    FlxG.cameras.remove(camGame, false);

    FlxG.cameras.add(fxCam, false);
    FlxG.cameras.add(camGame, true);
    FlxG.cameras.add(camVideo, false);
    FlxG.cameras.add(camHUD, false);
    FlxG.cameras.add(camOther, false);

    video = startVideo("maximo", true, false, false, false, camVideo);
    video.finishCallback = function()
    {
        camHUD.flash(0xFF000000, 4);
        for(cams in [fxCam, camHUD, camGame]) cams.alpha = 1;

        game.camZooming = true;
    };

    camHUD.bgColor = 0x22000000;
    for(cams in [fxCam, camHUD, camGame]) cams.alpha = 0;

    for(i in [game.getLuaObject("segundafase1"), game.getLuaObject("segundafase2"), game.getLuaObject("segundafase3"), game.getLuaObject("sprite1"), game.getLuaObject("sprite2"), game.getLuaObject("sprite3")])
        i.camera = fxCam;

    for(i in 1...9)
        game.getLuaObject("ojo" + i).visible = false;
}

var coso = 0;
var centerX = 0.5;
var centerY = 0.5;
var targetBrightness = 0;
var enabled = true;

function onBeatHit()
{
    if(curBeat % 3 == 0 && enabled)
        color.setFloat("contrast", 100);
}

function onUpdatePost(elapsed)
{
    coso += elapsed;
    distort.setFloat("iTime", coso);
    distort.setFloatArray("Center", [centerX, centerY]);
    //-100
    color.setFloat("contrast", FlxMath.lerp(1, color.getFloat("contrast"), Math.exp(-elapsed)));
    color.setFloat("brightness", FlxMath.lerp(targetBrightness, color.getFloat("brightness"), Math.exp(-elapsed)));
    color.setFloat("saturation", FlxMath.lerp(1, color.getFloat("saturation"), Math.exp(-elapsed / 10)));

    fxCam.zoom = game.camGame.zoom;
    fxCam.scroll = game.camGame.scroll;
    fxCam._fxShakeIntensity = game.camGame._fxShakeIntensity;
    fxCam._fxShakeDuration = game.camGame._fxShakeDuration;
    fxCam._fxShakeComplete = game.camGame._fxShakeComplete;

    camHUD.setScale(camHUD.zoom / 2, camHUD.zoom / 2);
}

function onSongStart()
{
    video.play();
}

function onCreatePost()
{
    for(i in [game.healthBar, game.scoreTxt, game.timeBar, game.timeTxt, game.comboGroup, game.grpNoteSplashes, game.iconP1, game.iconP2])
        i.visible = false;

    game.camZoomingMult = 0;

    camHUD.flashSprite.scaleX = 2;
    camHUD.flashSprite.scaleY = 2;
}

var lagNet = false;
var lagNet2 = false;

function onStepHit()
{
    if(!lagNet && curStep > 275)
    {
        lagNet = true;

        video.destroy();
        video.visible = false;

        camHUD.flash(0xFF000000, 4);

        for(cams in [fxCam, camHUD, camGame]) cams.alpha = 1;

        game.camZooming = true;
    }

    if(curStep > 843 && !lagNet2)
    {
        lagNet2 = true;

        enabled = false;
        camHUD.flash(0xFF000000, 20);
        camGame.flash(0xFF000000, 20);

        color.setFloat("contrast", 100);
        
        for(i in [game.getLuaObject("segundafase1"), game.getLuaObject("segundafase2"), game.getLuaObject("segundafase3")])
            i.visible = true;

        for(i in [game.getLuaObject("sprite1"), game.getLuaObject("sprite2"), game.getLuaObject("sprite3")])
            i.visible = false;

        for(i in 1...9)
            game.getLuaObject("ojo" + i).visible = true;

        color.setFloat("saturation", -500);
    }

    if(curStep > 1119)
    {
        camGame.alpha = 0;
        fxCam.alpha = 0;
        camHUD.alpha = 0;
    }
}

function onMoveCamera(char)
{
    moveShit(char);
}

var distortTweenX:FlxTween;
var distortTweenY:FlxTween;

function moveShit(char)
{
    if(curStep < 273)
        return;

    if(distortTweenX != null)
        distortTweenX.cancel();

    if(distortTweenY != null)
        distortTweenY.cancel();

    switch(char)
    {
        case "dad":
            targetBrightness = -80;
            game.defaultCamZoom = 0.5;

            tweenShaderFloat(distort, "Amp", 5, 1);

            distortTweenX = FlxTween.num(distort.getFloatArray("Center")[0], 0.48, 1, {ease: FlxEase.quartOut}, function(num) { 
                centerX = num;
            });

            distortTweenY = FlxTween.num(distort.getFloatArray("Center")[1], 0.5, 1, {ease: FlxEase.quartOut}, function(num) { 
                centerY = num;
            });
        default:
            targetBrightness = 0;
            game.defaultCamZoom = 0.4;

            tweenShaderFloat(distort, "Amp", 2, 1);

            distortTweenX = FlxTween.num(distort.getFloatArray("Center")[0], 0.2, 1.2, {ease: FlxEase.quartOut}, function(num) { 
                centerX = num;
            });

            distortTweenY = FlxTween.num(distort.getFloatArray("Center")[1], 0.4, 1.2, {ease: FlxEase.quartOut}, function(num) { 
                centerY = num;
            });
    }
}

var trackedShaders = [
    color => new FlxTween(),
];
function tweenShaderFloat(shader, param, value, duration, ?delay = 0)
{
    if(trackedShaders.get(shader) != null)
        trackedShaders.get(shader).cancel();

    var shTween = FlxTween.num(shader.getFloat(param), value, duration, {startDelay: delay, ease: FlxEase.smoothStepInOut}, function(num) { 
        shader.setFloat(param, num);
    });

    trackedShaders.set(shader, shTween);
}

function onEvent(e, value1, value2)
{
    switch(e)
    {
        case "(STEPS) Target Camera":
            var value1Parts:Array<String> = value1.split(',');
            var target:String = value1Parts[0].toLowerCase();

            moveShit(target);
    }
}