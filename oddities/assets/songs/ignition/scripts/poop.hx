function postCreate(){
    iconP1.offset.set(-20, 0);
}

function beatHit(curBeat){
    if (camZoomingInterval == 1){
        if (curBeat % 1 == 0){
            FlxTween.cancelTweensOf(camHUD);
            camHUD.angle = 1;
            FlxTween.tween(camHUD, {angle: 0}, 1, {ease:FlxEase.cubeInOut});	
            FlxTween.cancelTweensOf(camGame);
            camGame.angle = 1;
            FlxTween.tween(camGame, {angle: 0}, 1, {ease:FlxEase.cubeOut});	
        }
        if (curBeat % 2 == 0){
            if (curBeat % 1 == 0){
                FlxTween.cancelTweensOf(camHUD);
                camHUD.angle = -1;
                FlxTween.tween(camHUD, {angle: 0}, 1, {ease:FlxEase.cubeOut});	
                FlxTween.cancelTweensOf(camGame);
                camGame.angle = -1;
                FlxTween.tween(camGame, {angle: 0}, 1, {ease:FlxEase.cubeOut});	
            }
        }
    }
}