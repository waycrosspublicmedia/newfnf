import funkin.backend.MusicBeatState;

var bfSprite:FunkinSprite;
var gameOverSprite:FunkinSprite;

function create(e){
    e.cancel();

    bfSprite = new FunkinSprite(0, 0, Paths.image('gameovers/death-mmm'));
    bfSprite.addAnim('idle', 'idle', 24, false);
    bfSprite.playAnim('idle', false);
    add(bfSprite);

    gameOverSprite = new FunkinSprite(0, 0, Paths.image('gameovers/Gameover'));
    gameOverSprite.addAnim('idle', 'change', 24, true);
    gameOverSprite.playAnim('idle', true);
    add(gameOverSprite);

    trace(camFollow);
}

var ending:Bool = false;
function update(elapsed:Float) {
    if (controls.ACCEPT){
        if (!ending){
            ending = true;
            FlxG.camera.fade(FlxColor.BLACK, 1, false, function(){
                FlxG.switchState(new PlayState());
            });
        }
    }
}