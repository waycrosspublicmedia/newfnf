import funkin.backend.MusicBeatState;
import openfl.display.BlendMode;

var bfSprite:FunkinSprite;
var gameOverSprite:FunkinSprite;
var lockCamera:Bool = true;

function create(e) {
    e.cancel();

    FlxG.camera.target = null;
    FlxG.camera.x = 0;
    FlxG.camera.y = 0;
    FlxG.camera.zoom = 1.15;

    bfSprite = new FunkinSprite(212.5, 50, Paths.image('gameovers/death-mmm'));
    bfSprite.addAnim('idle', 'idle', 24, false);
    bfSprite.playAnim('idle', false);
    bfSprite.scrollFactor.set(0, 0);
    add(bfSprite);

    gameOverSprite = new FunkinSprite(0, 0, Paths.image('gameovers/Gameover'));
    gameOverSprite.addAnim('idle', 'change', 24, true);
    gameOverSprite.playAnim('idle', true);
    gameOverSprite.scrollFactor.set(0, 0);
    gameOverSprite.screenCenter();

    FlxG.sound.play(Paths.sound('cancelMenu'));
    FlxG.sound.play(Paths.sound('deathSound'));

    new FlxTimer().start(4, function() {
        FlxTween.tween(gameOverSprite, {y: 150}, 4, {ease: FlxEase.quadInOut, type: FlxTween.PINGPONG});
        CoolUtil.playMusic(Paths.music("gameOver"), false, 1, true);
        FlxG.sound.play(Paths.sound('scrollMenu'));
        FlxG.sound.music.fadeIn(1);

        gameOverSprite.scale.set(0.25, 0.25);
        gameOverSprite.alpha = 0;
        add(gameOverSprite);
    });
}

function update(elapsed:Float) {
    gameOverSprite.alpha = lerp(gameOverSprite.alpha, 1, 0.05);
    gameOverSprite.scale.set(
        lerp(gameOverSprite.scale.x, 0.5, 0.05),
        lerp(gameOverSprite.scale.y, 0.5, 0.05)
    );

    if (lockCamera) {
        FlxG.camera.target = null;
        FlxG.camera.x = 0;
        FlxG.camera.y = 0;
        FlxG.camera.zoom = lerp(FlxG.camera.zoom, 1, 0.02);
    }

    if (controls.ACCEPT || FlxG.keys.justPressed.SPACE) {
        FlxG.camera.fade(FlxColor.BLACK, 1, false, function() {
            FlxG.sound.play(Paths.sound('confirmMenu'));
            FlxG.switchState(new PlayState());
        });
    }
}