introLength = 0;

function onSongStart() {
    FlxG.camera.fade(FlxColor.BLACK, 8, true);
    camZooming = true;
}

function postCreate() {
    multiplyBlend = new FlxSprite(0, 0).loadGraphic(Paths.image("stages/marge/multiplyBlend"));
    multiplyBlend.cameras = [camHUD];
    multiplyBlend.blend = 9;
    multiplyBlend.alpha = 0;
}

var angle:Bool = false;
var tween:FlxTween;

function beatHit(curBeat){
    switch(curBeat){
        case 102:
            angle = true;
        case 194:
            FlxG.camera.fade(FlxColor.BLACK, 2, false, function() {
                FlxG.camera.fade(FlxColor.BLACK, 2, true);
            });
        case 198:
            for (i in ["LampAbove", "lamplight", "windowlight"]) stage.stageSprites[i].alpha = 0;
            stage.stageSprites["OutsideWindow"].color = 0xFF222222;

            insert(0, multiplyBlend);
            multiplyBlend.alpha = 1;
        case 264:
            for (i in ["LampAbove", "lamplight", "windowlight"]) stage.stageSprites[i].alpha = 1;
            stage.stageSprites["OutsideWindow"].color = 0xFFFFFFFF;
            multiplyBlend.alpha = 0;

    }
    if (angle){
        tween?.cancel();
        tween = FlxTween.tween(camGame, {angle: curBeat % 1 == 0 ? -0.4 : 0.4}, Conductor.crochet / 2000, {ease: FlxEase.elasticOut});
    }
    //trace(angle);
}