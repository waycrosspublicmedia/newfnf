var rainbow = new CustomShader("rainbow");
var bfngf:FlxSprite;
var black:FlxSprite;
var logo:FlxSprite;

var pressedEnter:Bool = false;

function create(){
    rainbow.hset("iTime", 0);
    rainbow.hset("val", 0.4);
    rainbow.hset("sat", 0.4);
    black = new FlxSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.BLUE);
    insert(2, black);
    black.shader = rainbow;

    bfngf = new FlxSprite(Paths.image('menus/title/Oddities_Menu'));
    bfngf.frames = Paths.getFrames('menus/title/Oddities_Menu');
    bfngf.animation.addByPrefix('idle', 'Symbol 1', 24, true);
    bfngf.animation.play('idle', true);
    insert(3, bfngf);
    bfngf.scale.set(0.5, 0.5);
    bfngf.y = 500;
    bfngf.x = 200;

    logo = new FlxSprite(-330, -350).loadGraphic(Paths.image('logotesting'));
    insert(4, logo);
    logo.scale.set(0.4, 0.4);
}

function update(elapsed){
    rainbow.data.iTime.value = [rainbow.data.iTime.value[0] + elapsed * 0.2];
    if (FlxG.keys.justPressed.ENTER && !pressedEnter){
        pressedEnter = true;
        FlxTween.tween(bfngf, {y: -270}, 1, {ease: FlxEase.quartInOut});
    }
    if (pressedEnter){
        bfngf.angle = Math.sin(Conductor.songPosition/800) * 5;
    }
}

function beatHit(curBeat){
    FlxTween.cancelTweensOf(logo);
    logo.scale.set(0.43, 0.43);
    FlxTween.tween(logo.scale, {x: 0.4, y: 0.4}, 0.4, {ease: FlxEase.circOut});
    if (curBeat == 16 && !pressedEnter){
        pressedEnter = true; FlxTween.tween(bfngf, {y: -270}, 1, {ease: FlxEase.quartInOut});
    }
}