introLength = 0;
var black = new FunkinSprite(0, 0).makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);
var white = new FunkinSprite(0, 0).makeSolid(FlxG.width, FlxG.height, FlxColor.WHITE);

function postCreate() {
    black.zoomFactor = 0;
    black.scrollFactor.set();
    add(black);

    white.zoomFactor = 0;
    white.scrollFactor.set();
    add(white);
    white.alpha = 0;
}

function onSongStart(){
    FlxTween.tween(white, {alpha: 1}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.cubeIn});
}

function beatHit(curBeat:Int) {
    if (curBeat >= 0 && curBeat <= 4){
        countdown(curBeat);
    }
    switch(curBeat){
        case 4:
            remove(black);
            FlxTween.tween(white, {alpha: 0}, (Conductor.crochet / 1000) * 3, {ease: FlxEase.quartOut});
    }
}

function onCountdown(event) event.soundPath = null;