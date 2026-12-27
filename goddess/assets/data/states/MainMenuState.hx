import flixel.addons.util.FlxSimplex;
import openfl.display.BitmapData;
import openfl.display3D.Context3DWrapMode;

var iTime:Array<Float> = [0.0];
var time:Float = 0;

function postCreate() {
    for (item in menuItems.members) item.y += 80;
    camFollow.y += 80;

    versionText.visible = false;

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
    darkenShader.strength = 0.4;
    FlxG.game.addShader(darkenShader);
}

function update(elapsed:Float){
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