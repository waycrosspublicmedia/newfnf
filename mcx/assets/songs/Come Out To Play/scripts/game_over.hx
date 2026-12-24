var soundBank:Array<String> = ["1990s", "AltF4", "backupband", "praytoglob", "sastersturm", "stupidfreak", "threehours", "TRUEFORM", "uglygirlfriend"];

public var ded:Bool = false;
var stopSong:Bool = false;
var canRestart:Bool = false;

var randomSound:Int = FlxG.random.int(0, soundBank.length - 1);

function create()
{
    // let the sounds precache to prevent stutters when dying!
    FlxG.sound.load(Paths.sound('gameover/' + soundBank[randomSound]));
    FlxG.sound.load(Paths.sound('gameOverSonic'));
}

function postCreate()
{
    dead = new FunkinSprite(boyfriend.x, boyfriend.y).loadGraphic(Paths.image('game/Ded'));
    dead.scale.set(0.4, 0.4);
    dead.visible = false;
    add(dead);

    FlxG.cameras.add(camGameOver = new FlxCamera(), false);
    camGameOver.bgColor = 0;

    game = new FunkinSprite(-650).loadGraphic(Paths.image('game/GAME'));
    over = new FunkinSprite(1240).loadGraphic(Paths.image('game/OVER'));

    for (i in [game, over])
    {
        i.screenCenter(FlxAxes.Y);
        i.scale.set(0.5, 0.5);
        i.antialiasing = false;
        i.cameras = [camGameOver];
        add(i);
    }
}

function postUpdate()
{
    if (ded)
    {
        var camPos = boyfriend.getCameraPosition();
        camFollow.setPosition(camPos.x + 150, camPos.y);

        if (stopSong)
        {
            for (i in [inst, vocals])
            {
                i.stop();
            }
        }

        if (canRestart)
        {
            if (controls.ACCEPT)
            {
                FlxG.resetState();
            }
        }
    }
}

function onGameOver(e)
{
    e.cancel();

    if (ded || !canDie) return;
    ded = true;

    FlxTween.cancelTweensOf(camGame);
    FlxTween.cancelTweensOf(camHUD);
    FlxTween.cancelTweensOf(camSouls);
    FlxTween.cancelTweensOf(defaultCamZoom);

    defaultCamZoom = 1;
    
    canPause = false;

    boyfriend.alpha = 0.00001;
    dead.visible = true;

    // i like adding cute small details lmao
    if (curCameraTarget == 1)
    {
        gf.playAnim('Switchy', 'SING');
        gf.idleSuffix = '-Alt';
    }

    FlxTween.tween(camHUD, {alpha: 0}, 1, {ease: FlxEase.quadOut});
    FlxTween.tween(camSouls, {alpha: 0}, 1, {ease: FlxEase.quadOut});

    FlxG.sound.play(Paths.sound('gameOverSonic'));
    new FlxTimer().start(1, function()
    {
        FlxG.sound.play(Paths.sound('gameover/' + soundBank[randomSound]), 1, false, null, true, function()
        {
            canRestart = true;
        });

        FlxTween.tween(game, {x: -75}, 0.5);
        FlxTween.tween(over, {x: 415}, 0.5);
    });

    for (i in [inst, vocals])
    {
        FlxTween.tween(i, {volume: 0}, 1,
        {
            ease: FlxEase.quadOut,
            onComplete: function()
            {
                dad.playAnim('idle', true);
                stopSong = true;
            }
        });
    }

    FlxTween.tween(dead, {y: dead.y - 290}, 0.4,
    {
        ease: FlxEase.sineOut,
        onComplete: function()
        {
            FlxTween.tween(dead, {y: dead.y + 1060}, 0.9, {ease: FlxEase.quadIn});
        }
    });
}

function onPlayerMiss(e)
{
    if (ded)
    {
        e.cancel();
    }
}