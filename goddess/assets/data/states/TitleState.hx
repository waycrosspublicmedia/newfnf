import flixel.addons.util.FlxSimplex;
import openfl.display.BitmapData;
import openfl.display3D.Context3DWrapMode;

var logo:FunkinSprite;
var iTime:Array<Float> = [0.0];
var time:Float = 0;

function postCreate() {
    
    logo = new FunkinSprite(-325, -240);
    logo.loadGraphic(Paths.image("menus/titlescreen/drunknessLogo"));
    logo.scale.set(0.55, 0.55);
    logo.scrollFactor.set(0.3, 0.3);
    logo.alpha = 0;
    titleScreenSprites.add(logo);

    if (Options.gameplayShaders){
        boilShader = new CustomShader("lineboil");
        boilShader.data.scale.value = [1.0, 1.0];
        boilShader.data.strength.value = [0.2];
        boilShader.data.fps.value = [6.0];
        boilShader.data.time.value = iTime;
        boilNoise = new BitmapData(256, 256, false, 0xFFFFFFFF);
        boilNoise.perlinNoise(24, 24, 4, 1337, false, true, 1, true);
        boilShader.data.noise.input = boilNoise;
        boilShader.data.noise.wrap = Context3DWrapMode.REPEAT;
        FlxG.game.addShader(boilShader);
    }

    darkenShader = new CustomShader('darkenbutlights');
    darkenShader.tint = [0.042, 0.032, 0.15, 0.9];
    darkenShader.threshold = 0.105;
    darkenShader.gradientY = 0.5;
    darkenShader.gradientHeight = 0.125;
    darkenShader.strength = 0.6;
    FlxG.game.addShader(darkenShader);
}

function beatHit(beat:Int)
{
    if (logo != null) logo.scale.set(0.65, 0.65);
}

function update(elapsed:Float){
    if (skippedIntro) logo.alpha = 1;

    var logoScale:Float = CoolUtil.fpsLerp(logo.scale.x, 0.55, 0.25);
    logo.scale.set(logoScale, logoScale);

    var motionTime = Conductor.songPosition / 3000;
    var motionLerp = 1 - Math.pow(0.95, elapsed * 60);
    FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, FlxSimplex.simplex(motionTime, 0) * 4, motionLerp);
    FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, FlxSimplex.simplex(motionTime, 1) * 4, motionLerp);

    if (Options.gameplayShaders){
        iTime[0] = time += elapsed;
    }
}

function destroy() {
    FlxG.camera.scroll.set();
}
