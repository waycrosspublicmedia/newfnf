import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import openfl.display.BlendMode;
import flixel.util.FlxSpriteUtil;

var stars = [];

var color = new CustomShader('ColorCorrection');

var black:FlxSprite;

function postCreate(){

    oppshadow = new FunkinSprite(380, 740).loadGraphic(Paths.image('stages/Kitchen/shadow'));
    oppshadow.scale.set(1,1);
    oppshadow.alpha = 0.5;
    oppshadow.cameras = [camGame];
    insert(15,oppshadow);

    BLEND = new FunkinSprite(0, 0).loadGraphic(Paths.image('stages/Kitchen/BLUEMULTIPLY'));
    BLEND.blend = BlendMode.MULTIPLY;
    BLEND.scale.set(2,2);
    BLEND.alpha = 0;
    BLEND.cameras = [camGame];
    insert(20,BLEND);

    spotlight = new FunkinSprite(-1000, -300).loadGraphic(Paths.image('stages/Kitchen/LightADD'));
    spotlight.blend = BlendMode.ADD;
    spotlight.alpha = 0;
    spotlight.scale.set(0.6,0.8);
    spotlight.cameras = [camGame];
    insert(21,spotlight);

    black = new FlxSprite();
    black.makeGraphic(2500, 1200, 0xff000000);
    black.cameras = [camGame];
    black.x = -100;
    black.alpha = 0;
    insert(23,black);

    scratch = new FlxSprite(1300, 520).loadGraphic(Paths.image("stages/Kitchen/Scratch"));
    scratch.frames = Paths.getSparrowAtlas("stages/Kitchen/Scratch");
    scratch.scale.set(1.8, 1.8);
    scratch.alpha = 0;
    scratch.animation.addByPrefix('scratch', "scratch", 24, false);   
    scratch.cameras = [camGame];
    insert(32,scratch);

    camGame.addShader(color);

    color.hue = 0;
    color.contrast = 0;
    color.saturation = 0;
    color.brightness = 0;
}


function beatHit(beat) {
    switch (beat) {
        case 68:
        FlxTween.num(0, -100, (Conductor.stepCrochet / 1000) * 1, {ease: FlxEase.quartOut}, (val:Float) -> {color.saturation= val;});
        case 72:
        FlxTween.num(-100, 0, (Conductor.stepCrochet / 1000) * 1, {ease: FlxEase.quartOut}, (val:Float) -> {color.saturation= val;});
		case 146:
		camGame.visible = false;
		case 148:
        FlxTween.num(20, 40, (Conductor.stepCrochet / 1000) * 12, {ease: FlxEase.quartIn}, (val:Float) -> {color.contrast= val;});
        createStars();
        camGame.visible = true;
        spotlight.alpha = 1;
        BLEND.alpha = 1;
        FlxTween.tween(spotlight, {alpha: 0.5}, 0.45, {ease: FlxEase.cubeOut});
        case 164:
        FlxTween.tween(spotlight, {x: -60}, 2, {ease: FlxEase.cubeInOut});
        case 180:
        FlxTween.num(40, 0, (Conductor.stepCrochet / 1000) * 12, {ease: FlxEase.quartIn}, (val:Float) -> {color.contrast= val;});
        spotlight.alpha = 0;
        BLEND.alpha = 0;
        case 304:
        camGame.visible = false;
	}
}

function createStars()
{
    for (i in 0...30)
    {
        star = new FunkinSprite(
            FlxG.random.int(0, 2080),
            FlxG.random.int(0, 720)
        );

        star.loadGraphic(Paths.image("stages/Kitchen/star"));
        star.scale.set(0.5,0.5);
        star.blend = BlendMode.ADD;
        FlxTween.tween(star, {alpha: 0}, 0.45, {ease: FlxEase.cubeOut, startDelay: FlxG.random.float(0, 5), type: FlxTween.PINGPONG});
        star.alpha = FlxG.random.float(0.1, 1);

        insert(32,star);
        stars.push(star);
    }
}

function stepHit(step) {
    switch (step) {
        case 700:
         // FlxTween.tween(dad, {x: dad.x + 700}, 2, {ease:FlxEase.expoIn});
          //FlxTween.tween(oppshadow, {x: oppshadow.x + 700}, 2, {ease:FlxEase.expoIn});
        case 712:
        FlxTween.tween(black, {alpha: 1}, 0.5, {ease: FlxEase.quadIn});
        case 718:
        scratch.alpha = 1; 
        scratch.animation.play('scratch');
        case 721:
            for (star in stars)
    {
        FlxTween.cancelTweensOf(star);
        remove(star);
        star.destroy();
    }
            dad.x = 300;
            oppshadow.x = 380;
            black.alpha = 0;
        case 722:
            FlxTween.tween(camHUD, {alpha: 0}, 0.5, {ease: FlxEase.cubeOut});
        case 752:
        FlxTween.tween(camHUD, {alpha: 1}, 1, {ease: FlxEase.cubeOut});
    }
}