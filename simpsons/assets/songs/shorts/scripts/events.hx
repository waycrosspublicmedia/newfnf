var barTop:FunkinSprite = new FunkinSprite(0, 0).makeSolid(FlxG.width, 90, FlxColor.BLACK);
var barBottom:FunkinSprite = new FunkinSprite(0, FlxG.height - 90).makeSolid(FlxG.width, 90, FlxColor.BLACK);
var black:FunkinSprite = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);

function postCreate() {
    camGame.zoom = defaultCamZoom = 0.3;
    for (a in [barTop, barBottom, black]){
        a.camera = camHUD;
        insert(0, a);
    }
    addLight.alpha = 0.5;
}

function beatHit(curBeat:Int) {
    switch(curBeat){
        case 0:
            FlxTween.tween(black, {alpha: 0}, (Conductor.stepCrochet / 1000) * 2);
            defaultCamZoom = 0.6;
            camZooming = true;
        case 32:
            for (a in [barTop, barBottom]) FlxTween.tween(a, {y: (a == barTop) ? a.y - 90 : a.y + 90}, (Conductor.crochet / 1000) * 3, {ease: FlxEase.quartOut});
            defaultCamZoom = 0.55;
            FlxTween.tween(addLight, {alpha: 1}, (Conductor.crochet / 1000 * 4));
            camZoomingInterval = 1;
            camZoomingStrength = 0.7;
        case 96, 144:
            for (a in [barTop, barBottom]) FlxTween.tween(a, {y: (a == barTop) ? a.y + 90 : a.y - 90}, (Conductor.crochet / 1000) * 3, {ease: FlxEase.quartOut});
        case 128, 160:
            for (a in [barTop, barBottom]) FlxTween.tween(a, {y: (a == barTop) ? a.y - 90 : a.y + 90}, (Conductor.crochet / 1000) * 3, {ease: FlxEase.quartOut});
    }
}