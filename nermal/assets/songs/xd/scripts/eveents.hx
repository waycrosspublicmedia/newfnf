import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import openfl.display.BlendMode;
import flixel.util.FlxSpriteUtil;

var color = new CustomShader('ColorCorrection');

function create(){

        oppshadow = new FunkinSprite(380, 740).loadGraphic(Paths.image('stages/Kitchen/shadow'));
        oppshadow.scale.set(1,1);
	oppshadow.alpha = 0.5;
	oppshadow.cameras = [camGame];
	insert(15,oppshadow);

    camGame.addShader(color);

    color.hue = 0;
    color.contrast = 0;
    color.saturation = 0;
    color.brightness = 0;
    FlxTween.num(-300, 0, (Conductor.stepCrochet / 1000) * 120, {ease: FlxEase.linear}, (val:Float) -> {color.brightness= val;});
}


function beatHit(beat) {
    switch (beat) {
        case 295:
        color.saturation = -100;
        case 296:
        color.saturation = 0;
        case 504:
        FlxTween.num(0, -100, (Conductor.stepCrochet / 1000) * 60, {ease: FlxEase.linear}, (val:Float) -> {color.saturation= val;});
        FlxTween.num(0, -300, (Conductor.stepCrochet / 1000) * 80, {ease: FlxEase.linear}, (val:Float) -> {color.brightness= val;});
	}
}