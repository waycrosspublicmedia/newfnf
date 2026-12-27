ppwantboingboing = new FlxSprite(-150, 0).loadGraphic(Paths.image('stages/awesome stage/ticklemehard'));
theLemonTroll = new FlxSprite(240, -600).loadGraphic(Paths.image('stages/awesome stage/lemontroll'));


function create() {
    ppwantboingboing.frames = Paths.getFrames('stages/awesome stage/ticklemehard');
    ppwantboingboing.animation.addByPrefix('dance', 'ticklemehard idle', 24, false);
    ppwantboingboing.animation.play('dance', false);
    ppwantboingboing.scale.set(0.28, 0.28);
    insert(4, ppwantboingboing);

    theLemonTroll.scale.set(0.6, 0.6);
    insert(5, theLemonTroll);
}

function postCreate() {
    GameOverSubstate.script = 'data/scripts/gameOver/lemon';
}

function beatHit(curBeat) {
    if (curBeat % 2 == 0) {
        ppwantboingboing.animation.play('dance', false);
    }
    switch(curBeat){
        case 92:
            FlxTween.tween(theLemonTroll, {y: 200}, Conductor.crochet*8/1000 , {ease: FlxEase.smootherStepOut});
        case 138:
            camGame.visible = false;
            camHUD.visible = false;
    }
}

function update(elapsed) {
    if (theLemonTroll.y == 200) {
        FlxTween.tween(theLemonTroll, {y: 100}, 3 , {ease: FlxEase.sineOut});
    }
    if (theLemonTroll.y == 100) {
        FlxTween.tween(theLemonTroll, {y: 200}, 3 , {ease: FlxEase.sineOut});
    }
    theLemonTroll.angle = FlxG.random.int(-2,2);
}