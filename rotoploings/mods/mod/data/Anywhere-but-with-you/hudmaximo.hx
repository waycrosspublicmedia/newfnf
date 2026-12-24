var hud:FlxSprite;
var v:Int = 1;

function onCreate(){
    hud = new FlxSprite(40, FlxG.height - 155).loadGraphic(Paths.image("game/hud/maximiliano/"+v));
    hud.cameras = [camHUD];
    hud.scale.set(0.5, 0.5);
    hud.updateHitbox();
    add(hud);

    vinieta = new FlxSprite().loadGraphic(Paths.image("vinetabro"));
    vinieta.setGraphicSize(FlxG.width * 1.1, FlxG.height * 1.1);
    vinieta.camera = camHUD;
    vinieta.updateHitbox();
    add(vinieta);
}

function onBeatHit()
{
    
}

function onCreatePost(){
    healthBar.visible = false;
    iconP1.visible = false;
    iconP2.visible = false;
    game.health = 2;
}

function onMoveCamera(char)
{
    if(curStep < 273)
        return;
    
    FlxTween.cancelTweensOf(vinieta);

    switch(char)
    {
        case "dad":
            game.camZoomingDecay = 0.08;
            FlxTween.tween(vinieta, {alpha: 1}, 0.4);
            FlxTween.tween(camHUD, {alpha: 0.4}, 0.4);
        default:
            game.camZoomingDecay = 0.5;
            FlxTween.tween(vinieta, {alpha: 0.2}, 0.4);
            FlxTween.tween(camHUD, {alpha: 1}, 0.4);
    }
}

function onUpdate(){
    hud.loadGraphic(Paths.image("game/hud/maximiliano/"+v));
    if (game.health < 0.5) v = 3;
    if (game.health > 1 && game.health < 1.5) v = 2;
    if (game.health > 1.5) v = 1;
}

