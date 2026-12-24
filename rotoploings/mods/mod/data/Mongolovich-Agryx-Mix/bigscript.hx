var titleCard:FlxSprite;

function onCreatePost()
{
    for (bye in [game.comboGroup])
        bye.alpha = 0;

    game.isCameraOnForcedPos = true;
    game.camFollow.setPosition(650, -500);
    FlxG.camera.zoom = defaultCamZoom = 4;
    FlxG.camera.snapToTarget();

    titleCard = new FlxSprite(20, 100);
    titleCard.frames = Paths.getSparrowAtlas("bgs/Agryx/animated_TITLECARD");
    titleCard.animation.addByPrefix("start", "animation", 24, false);
    titleCard.camera = camOther;
    titleCard.alpha = 0;
    add(titleCard);

    gf.alpha = 0;
    camHUD.alpha = 0;
}

function onStepHit()
{
    switch(curStep)
    {
        case 32:
            titleCard.alpha = 1;
            titleCard.animation.play("start");
        case 116:
            FlxTween.tween(titleCard, {alpha: 0}, (Conductor.stepCrochet / 1000) * 16);
        case 120:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.stepCrochet / 1000) * 4);
    }

    if(curStep > 124)
        camHUD.alpha = 1;
}