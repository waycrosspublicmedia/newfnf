var rainbow = new CustomShader("rainbow");
var bfngf:FlxSprite;
var black:FlxSprite;
var logo:FlxSprite;

var pressedEnter:Bool = false;

function create(){
    CoolUtil.playMenuSong();
    rainbow.hset("iTime", 0);
    rainbow.hset("val", 0.4);
    rainbow.hset("sat", 0.4);
    black = new FlxSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.BLUE);
    insert(2, black);
    if(FlxG.save.data.rainbow)black.shader=rainbow;

    bfngf = new FlxSprite();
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

var leaving=false;
var titleAge=0.0;
function update(elapsed){
    titleAge+=elapsed;
    var tap=web.TouchControls.takeTap(FlxG.state);
    if(titleAge>0.25 && !leaving && (controls.ACCEPT || FlxG.mouse.justPressed || tap!=null)){
     leaving=true;pressedEnter=true;
     FlxTween.tween(bfngf,{y:-270},0.6,{ease:FlxEase.quartInOut});
     CoolUtil.playMenuSFX(1);
     new FlxTimer().start(0.7,()->FlxG.switchState(new MainMenuState()));
    }
    rainbow.hset("iTime",rainbow.data.iTime.value[0]+elapsed*0.2);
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