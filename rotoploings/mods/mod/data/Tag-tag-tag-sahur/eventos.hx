import flixel.text.FlxTextBorderStyle;
var curEnabled = 0;
//0.4 | 1.7

var minitween:FlxTween;

function onUpdate(){
    if (curEnabled == 0){
        game.camFollow.x = 500; 
        game.camFollow.y = 360;
    }

    if (curEnabled == 1){
        game.camFollow.x = 1600; 
        game.camFollow.y = 650;
    }

    if (curEnabled == 2){
        game.camFollow.x = 900; 
        game.camFollow.y = 550;
    }

    if (curEnabled == 3){
        game.camFollow.x = 900; 
        game.camFollow.y = 550;
        game.cameraSpeed = 1.7;
        game.defaultCamZoom = 0.4;
    }

    if (curEnabled == 5){
        game.camFollow.x = 900; 
        game.camFollow.y = 550;
    }
}

function onStepHit(){
    switch (curStep){
        case 4: //9
            curEnabled = 1;
        case 8:
            curEnabled = 2;
        case 10:
            curEnabled = 3;
        case 12:
            FlxTween.tween(camGame, {zoom: 0.4}, 0.5, {ease: FlxEase.quartOut});
        case 15:
            curEnabled = 4;
        case 127:
            curEnabled = 5;
        case 129:
            minitween = FlxTween.tween(camGame, {zoom: 2}, 3);
        case 144:
            minitween.cancel();
            FlxTween.tween(camGame, {zoom: 0.8}, 0.7, {ease: FlxEase.quadOut});
            game.defaultCamZoom = 0.8;
            curEnabled = 4;
        case 272:
            curEnabled = 6;
            FlxTween.tween(camGame, {zoom: 0.4}, 0.7, {ease: FlxEase.quadOut});
            game.defaultCamZoom = 0.4;
        case 464:
            minitween = FlxTween.tween(camGame, {zoom: 2}, 9);
        case 511:
            minitween.cancel();
        case 513:
            FlxTween.tween(camGame, {zoom: 0.4}, 0.7, {ease: FlxEase.quadOut});
            game.defaultCamZoom = 0.4;
            curEnabled = 4;
        case 528:
            curEnabled = 7;
        case 560:
            var texto:FlxText = new FlxText(0,0,0,"?", 100);
            texto.color = FlxColor.fromRGB(255, 255, 255);
            texto.borderSize = 3;
            texto.borderColor = FlxColor.BLACK;
            texto.borderStyle = FlxTextBorderStyle.OUTLINE;
            texto.cameras = [camOther];
            texto.screenCenter();
            texto.alpha = 0;
            add(texto);

            FlxTween.tween(texto, {alpha: 1}, 10);
    }
}

var b = 0;
function onBeatHit(){
    if (curEnabled == 4){
        if (b==0) b = 1; else b = 0;

        if (b == 0 && camGame.angle == 0){
            camGame.angle = -5;
        }
        if (b == 1 && camGame.angle == 0){
            camGame.angle = 5;
        }

        trace(b);
        trace("angle:"+ camGame.angle);

        FlxTween.tween(camGame, {angle: 0}, 0.2);
    }
}

function onSectionHit(){
    if (curEnabled == 6){
        if (b==0) b = 1; else b = 0;

        if (b == 0 && camGame.angle == 0){
            camGame.angle = -3;
        }
        if (b == 1 && camGame.angle == 0){
            camGame.angle = 3;
        }

        trace(b);
        trace("angle:"+ camGame.angle);

        FlxTween.tween(camGame, {angle: 0}, 0.2);
    }
}