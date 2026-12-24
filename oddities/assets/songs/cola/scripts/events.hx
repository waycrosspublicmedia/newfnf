var black:FlxSprite = new FlxSprite().makeSolid(FlxG.width,FlxG.height,FlxColor.BLACK);
var swinging:Bool = false;

function postCreate(){
    black.cameras = [camHUD];
    add(black);
}

function update(elapsed){
    if (swinging)
        camHUD.angle = camGame.angle = Math.sin(Conductor.songPosition / 800);
    else camHUD.angle = camGame.angle = lerp(camGame.angle, 0, 0.05);
}

function stepHit(curStep){
    switch(curStep){
        case 6:
            FlxTween.tween(black, {alpha: 0}, Conductor.crochet/1000, {ease:FlxEase.circOut});
            defaultCamZoom += 0.1;
        case 128:
            camGame.zoom += 0.1;
            defaultCamZoom -= 0.05;
        case 256:
            defaultCamZoom -=0.025;
            camHUD.flash();
            camZoomingInterval = 2;
            swinging = true;
        case 384:
            defaultCamZoom += 0.075;
            swinging = false;
        case 512:
            defaultCamZoom += 0.1;
            camZoomingInterval = 4;
        case 572:
            defaultCamZoom -= 0.125;
        case 576:
            camZoomingInterval = 2;
        case 640:
            defaultCamZoom -= 0.05;
            swinging = true;
            camHUD.flash();
        case 768:
            defaultCamZoom += 0.1;
            swinging = false;
        case 896:
            camHUD.flash();
            FlxTween.tween(black, {alpha:1}, (Conductor.crochet / 1000) * 33, {ease: FlxEase.linear});
    }
}