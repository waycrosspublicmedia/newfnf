import funkin.backend.shaders.WiggleEffect;
import openfl.filters.ShaderFilter;

var wiggleEffect:WiggleEffect = new WiggleEffect();
var camIntro = new FlxCamera();

var contrastShader = new CustomShader('contrast');

function postCreate() {
    wiggleEffect.waveFrequency = 4.2;
    wiggleEffect.waveSpeed = 3.0;
    wiggleEffect.waveAmplitude = 0.0015;

    contrastShader.data.brightness.value = [-1.0];
    contrastShader.data.contrast.value = [1.0];
    contrastShader.data.saturation.value = [1.0];

    camIntro.bgColor = 0;
    FlxG.cameras.add(camIntro, false);
    camIntro.setFilters([new ShaderFilter(wiggleEffect.shader)]);

    jerryIntro = new FunkinSprite(0, 0, Paths.image('jerryIntro'));
    jerryIntro.antialiasing = true;
    jerryIntro.scrollFactor.set(0, 0);
    jerryIntro.camera = camIntro;
    jerryIntro.shader = contrastShader;

    jerryIntro.setGraphicSize(Std.int(jerryIntro.width * 0.5));
    jerryIntro.screenCenter();
    add(jerryIntro);
    jerryIntro.alpha = 0.25;
}

function stepHit(curStep:Int) {
    switch (curStep) {
        case 32:
            FlxTween.tween(jerryIntro.scale, {x: 0.65, y: 0.65}, 5.0, {ease: FlxEase.quintOut});

            FlxTween.num(-1.0, 0.3, 4.0, {ease: FlxEase.quadIn}, function(num) {
                contrastShader.data.brightness.value = [num];
            });
        case 64:
            camIntro.alpha = 0.001;
    }
}

function postUpdate(elapsed:Float) {
    wiggleEffect.shader.uTime.value = [Conductor.songPosition / 1000];
}