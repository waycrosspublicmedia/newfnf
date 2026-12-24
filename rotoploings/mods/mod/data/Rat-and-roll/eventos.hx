import StringTools;
import openfl.Lib;
import flixel.math.FlxBasePoint;
import backend.ClientPrefs;

var windowPos;
var fish = game.createRuntimeShader("fisheye");
var color = game.createRuntimeShader("bloom");
var fxColor = game.createRuntimeShader("bloom");

var fxCam:FlxCamera;

function onCreate()
{
    game.skipCountdown = true;
    for (bye in [game.comboGroup, game.iconP1,game.iconP2,game.timeBar,game.scoreTxt, game.healthBar]) {
        bye.alpha = 0;
    }
}

function onCreatePost()
{
    fxCam = new FlxCamera();
    fxCam.bgColor = 0x0;
    
    FlxG.cameras.remove(game.camOther, false);
    FlxG.cameras.remove(game.camHUD, false);
    FlxG.cameras.remove(game.camGame, false);

    FlxG.cameras.add(fxCam, false);
    FlxG.cameras.add(game.camGame, true);
    FlxG.cameras.add(game.camHUD, false);
    FlxG.cameras.add(game.camOther, false);

    FlxG.camera.bgColor = 0x0;

    fish.setFloat("MAX_POWER", .2);

    fxCam.setFilters([new ShaderFilter(fish), new ShaderFilter(fxColor)]);
    camGame.setFilters([new ShaderFilter(color)]);

    for (i in 0...opponentStrums.length)
    {
        opponentStrums.members[i].x -= 9999;
        playerStrums.members[i].alpha = 1;
    }

    dad.color = 0xFF000000;
    boyfriend.color = 0xFF000000;

    FlxTween.color(dad, 1, 0xFF000000, 0xFFFFFFFF);

    game.girlfriendCameraOffset = [100, 0];

    var whiteFloor = getVar("pisillo");
    var cedric = getVar("bgdemierda");

    cedric.camera = fxCam;
    whiteFloor.camera = fxCam;
}

function onUpdatePost(e)
{
    if(color != null)
    {
        color.setFloat("bloomIntensity", FlxMath.lerp(0.2, color.getFloat("bloomIntensity"), Math.exp(-e)));
        color.setFloat("bloomBlur", FlxMath.lerp(1., color.getFloat("bloomBlur"), Math.exp(-e)));
    }

    if(fxColor != null)
    {
        fxColor.setFloat("bloomIntensity", FlxMath.lerp(0.2, fxColor.getFloat("bloomIntensity"), Math.exp(-e / 2)));
        fxColor.setFloat("bloomBlur", FlxMath.lerp(1., fxColor.getFloat("bloomBlur"), Math.exp(-e / 2)));
    }

    fxCam.zoom = game.camGame.zoom;
    fxCam.scroll = game.camGame.scroll;
}

function onStepHit()
{
    switch(curStep)
    {
        case 14:
            game.camGame.fade(0xFF000000, (Conductor.stepCrochet / 1000) * 6);
        case 32:
            game.camGame.fade(0xFF000000, (Conductor.stepCrochet / 1000) * 6, true);
        case 122:
            game.camGame.fade(0xFF000000, (Conductor.stepCrochet / 1000) * 6, false, function(){ camGame._fxFadeAlpha = 0; });
            FlxTween.color(boyfriend, 1, boyfriend.color, 0xFFFFFFFF);
            FlxTween.color(dad, 1, dad.color, 0xFFFFFFFF);
        case 130:
            color.setFloat("bloomIntensity", 2.2);
            color.setFloat("bloomBlur", 11);
        case 140:
            for(i in [getVar("bgdemierda"), getVar("pisillo")])
                FlxTween.color(i, 1, i.color, 0xFFFFFFFF);

            getVar("bgdemierda").velocity.x = 600;
        case 143:
            color.setFloat("bloomIntensity", 2.2);
            color.setFloat("bloomBlur", 11);

            fxColor.setFloat("bloomIntensity", 8.2);
            fxColor.setFloat("bloomBlur", 22);
            
        case 863:
            game.camGame.fade(0xFF000000, (Conductor.stepCrochet / 1000) * 16);
    }

    if(curStep > 129 && curStep < 863 && game.camGame._fxFadeAlpha > 0)
        game.camGame._fxFadeAlpha = 0;
}

var ultimowei = "dad";
function onMoveCamera(who:String)
{
    if(curStep < 122 && who != ultimowei)
    {
        if(who == "dad")
        {
            FlxTween.color(dad, 2, 0xFF000000, 0xFFFFFFFF);
            FlxTween.color(boyfriend, 2, 0xFFFFFFFF, 0xFF000000);
        }
        else
        {
            FlxTween.color(boyfriend, 2, 0xFF000000, 0xFFFFFFFF);
            FlxTween.color(dad, 2, 0xFFFFFFFF, 0xFF000000);
        }

        ultimowei = who;
    }
}

function onEvent(e, value1, value2)
{
    switch(e)
    {
        case "(STEPS) Target Camera":
            var value1Parts:Array<String> = value1.split(',');
            var target:String = value1Parts[0].toLowerCase();

            switch(target)
            {
                case 'bf' | 'boyfriend':
                    game.callOnScripts('onMoveCamera', ['boyfriend']);
                case 'dad' | 'opponent':
                    game.callOnScripts('onMoveCamera', ['dad']);
                case 'gf' | 'girlfriend':
                    game.callOnScripts('onMoveCamera', ['gf']);
            }
    }
}

function centerWindowOnPoint(?point:FlxBasePoint) {
    Lib.application.window.x = Std.int(point.x - (Lib.application.window.width / 2));
    Lib.application.window.y = Std.int(point.y - (Lib.application.window.height / 2));
}

function getCenterWindowPoint():FlxBasePoint {
    return FlxBasePoint.get(
        Lib.application.window.x + (Lib.application.window.width / 2),
        Lib.application.window.y + (Lib.application.window.height / 2)
    );
}

function onSongStart()
{
    color.setFloat("exposure", 0);
    color.setFloat("bloomThreshold", 0.2);
    color.setFloat("bloomIntensity", 4.2);
    color.setFloat("bloomBlur", 11);
    
    fxColor.setFloat("exposure", 0);
    fxColor.setFloat("bloomThreshold", 0.2);
    fxColor.setFloat("bloomIntensity", 8.2);
    fxColor.setFloat("bloomBlur", 22);
}

function tweenShaderFloat(shader, param, value, duration)
{
    FlxTween.num(shader.getFloat(param), value, duration, {ease: FlxEase.quadIn}, function(num) { 
        shader.setFloat(param, num);
    });
}