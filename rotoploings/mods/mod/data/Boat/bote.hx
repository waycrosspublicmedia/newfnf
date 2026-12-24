import flixel.math.FlxBasePoint;

var ogPos = [
    "pene" => FlxBasePoint.get(0, 0),
];

var fxCam:FlxCamera;
var swirl = game.createRuntimeShader("swirlShi");

function onCreatePost()
{
    camFollow.setPosition(650, 500);

    camGame.bgColor = 0x0;
    camGame.snapToTarget();

    fxCam = new FlxCamera();
    fxCam.bgColor = 0xFFFFFFFF;

    swirl.setFloatArray("bgColor", [0, 0, 0]);
    swirl.setFloatArray("lineColor", [0.2, 0.2, 0.2]);

    fxCam.setFilters([new ShaderFilter(swirl)]);

    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.remove(camOther, false);
    FlxG.cameras.remove(camGame, false);

    FlxG.cameras.add(fxCam, false);
    FlxG.cameras.add(camGame, true);
    FlxG.cameras.add(camHUD, false);
    FlxG.cameras.add(camOther, false);

    for (bye in [game.comboGroup, game.iconP1,game.iconP2,game.scoreTxt, game.healthBar]) {
        bye.alpha = 0;
    }

    game.camZoomingMult = 0;
    game.cameraSpeed = 2;
    game.camZoomingDecay = 0.6;

    boyfriend.y += 300;
    dad.y += 300;

    gf.scrollFactor.set(0.6, 0.6);
    gf.scale.set(0.8, 0.8);
    dad.scrollFactor.set(1.4, 1.4);
    boyfriend.scrollFactor.set(1.4, 1.4);

    opponentCameraOffset[1] = -100;

    ogPos.set("dad", FlxBasePoint.get(dad.x, dad.y));
    ogPos.set("bf", FlxBasePoint.get(boyfriend.x, boyfriend.y));

    game.getLuaObject("sprite1").camera = fxCam;
}

var coso = 20;

function opponentNoteHit(note){ 
    if(note.isSustainNote)
        return;

    switch(note.noteData)
    {
        case 0:
            dad.x -= coso;
        case 1:
            dad.y += coso / 2;
        case 2:
            dad.y -= coso / 2;
        case 3:
            dad.x += coso;
    }
}

function goodNoteHit(note){ 
    if(note.isSustainNote)
        return;

    switch(note.noteData)
    {
        case 3:
            boyfriend.x -= coso;
        case 1:
            boyfriend.y += coso / 2;
        case 2:
            boyfriend.y -= coso / 2;
        case 0:
            boyfriend.x += coso;
    }
}

var numBeats = 4;
var tiempo = 0;
function onUpdatePost(e)
{
    tiempo += e;

    if(numBeats == 0)
        swirl.setFloat("time", tiempo);
    else
        swirl.setFloat("time", tiempo / numBeats);

    boyfriend.setPosition(FlxMath.lerp(ogPos.get("bf").x, boyfriend.x, Math.exp(-e * 10)), FlxMath.lerp(ogPos.get("bf").y, boyfriend.y, Math.exp(-e * 10)));
    dad.setPosition(FlxMath.lerp(ogPos.get("dad").x, dad.x, Math.exp(-e * 10)), FlxMath.lerp(ogPos.get("dad").y, dad.y, Math.exp(-e * 10)));

    game.moveCameraSection();

    if(curStep > 655)
    {
        swirl.setFloatArray("bgColor", [0, 0, 0]);
        swirl.setFloatArray("lineColor", [0.2, 0.2, 0.2]);
    }
}

function onEvent(e, v1, v2)
{
    if(e == "Camera Modulo Change")
    {
        numBeats = Std.int(v1);
    }
}
var enableShit = false;

function onMoveCamera(char)
{
    if(!enableShit)
        return;

    switch(char)
    {
        case "dad":
            tweenRGB("bgColor", 255, 255, 255, 1);
            tweenRGB("lineColor", 213, 83, 83, 1);
        default:
            tweenRGB("bgColor", 0, 0, 0, 1);
            tweenRGB("lineColor", 80 * 0.9, 116 * 0.9, 76 * 0.9, 1, 1);
    }
}

function onStepHit()
{
    switch(curStep)
    {
        case 128:
            FlxTween.num(swirl.getFloatArray("bgColor")[0], 0, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.quartOut}, function(num) { 
                swirl.setFloatArray("bgColor", [num, num, num]);
            });

            FlxTween.num(swirl.getFloatArray("lineColor")[0], 0, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.quartOut}, function(num) { 
                swirl.setFloatArray("lineColor", [num, num, num]);
            });
        case 144:
            swirl.setFloatArray("bgColor", [1, 1, 1]);
            swirl.setFloatArray("lineColor", [1, 1, 1]);

            FlxTween.num(swirl.getFloatArray("bgColor")[0], 0.85, 2, {ease: FlxEase.quartOut}, function(num) { 
                swirl.setFloatArray("bgColor", [num, num, num]);
            });

            FlxTween.num(swirl.getFloatArray("lineColor")[0], 0.7, 2, {ease: FlxEase.quartOut}, function(num) { 
                swirl.setFloatArray("lineColor", [num, num, num]);
            });
        case 399:
            enableShit = true;
        case 624:
            enableShit = false;
        case 640:
            camGame.fade(0xFFFFFFFF, (Conductor.stepCrochet / 1000) * 16, false, function(){ camGame._fxFadeAlpha = 0; });
            tweenRGB("bgColor", 255, 255, 255, (Conductor.stepCrochet / 1000) * 16);
            tweenRGB("lineColor", 255, 255, 255, (Conductor.stepCrochet / 1000) * 16);
        case 656:
            swirl.setFloatArray("bgColor", [0, 0, 0]);
            swirl.setFloatArray("lineColor", [0.2, 0.2, 0.2]);
        case 736:
            camGame.fade(0xFF000000, 4);
    }
}

var trackedShaders = [
    swirl => new FlxTween(),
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

function tweenRGB(param, r, g, b, duration)
{
    FlxTween.num(swirl.getFloatArray(param)[0], r / 255, duration, {ease: FlxEase.quartOut}, function(num) { 
        swirl.setFloatArray(param, [num, swirl.getFloatArray(param)[1], swirl.getFloatArray(param)[2]]);
    });
    FlxTween.num(swirl.getFloatArray(param)[1], g / 255, duration, {ease: FlxEase.quartOut}, function(num) { 
        swirl.setFloatArray(param, [swirl.getFloatArray(param)[0], num, swirl.getFloatArray(param)[2]]);
    });
    FlxTween.num(swirl.getFloatArray(param)[2], b / 255, duration, {ease: FlxEase.quartOut}, function(num) { 
        swirl.setFloatArray(param, [swirl.getFloatArray(param)[0], swirl.getFloatArray(param)[1], num]);
    });
}