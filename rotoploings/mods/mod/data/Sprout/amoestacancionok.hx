function onCreatePost()
{
    for (bye in [game.comboGroup, game.iconP1,game.iconP2,game.scoreTxt, game.healthBar]) {
        bye.alpha = 0;
    }

    remove(game.comboGroup);

    camFollow.setPosition(600, -800);
    FlxG.camera.snapToTarget();

    camHUD.alpha = 0;
    game.camZoomingMult = 0;
}

function onStepHit()
{
    switch(curStep)
    {
        case 24:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.stepCrochet/1000) * 8);
        case 414:
            for(objs in [game.getLuaObject("sprite1"), game.getLuaObject("circulo")])
                FlxTween.color(objs, 1, 0xFFFFFFFF, 0xFF7F7E80);

            game.cameraSpeed = 0.5;
        case 502:
            for(objs in [game.getLuaObject("sprite1"), game.getLuaObject("circulo")])
                FlxTween.color(objs, (Conductor.stepCrochet/1000) * 4, 0xFF7F7E80, 0xFFbfbfbf, {ease: FlxEase.expoOut});
        case 506:
            for(objs in [game.getLuaObject("sprite1"), game.getLuaObject("circulo")])
                FlxTween.color(objs, (Conductor.stepCrochet/1000) * 4, 0xFFbfbfbf, 0xFFFFFFFF, {ease: FlxEase.expoOut});

            game.cameraSpeed = 2;
        case 758:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.stepCrochet/1000) * 22, {ease: FlxEase.expoIn});

            FlxTween.tween(dad, {x: dad.x + 300, y: dad.y + 100}, (Conductor.stepCrochet/1000) * 22, {ease: FlxEase.expoIn});
            FlxTween.tween(boyfriend, {x: boyfriend.x - 300, y: boyfriend.y + 100}, (Conductor.stepCrochet/1000) * 22, {ease: FlxEase.expoIn});
        case 779:
            dad.stunned = true;
            boyfriend.stunned = true;
        case 780:
            dad.alpha = 0;
            boyfriend.alpha = 0;
            
            game.getLuaObject("outro").origin.y = game.getLuaObject("outro").height - 120;
            game.getLuaObject("outro").alpha = 1;
    }

    if(curStep > 32 && curStep < 758)
        camHUD.alpha = 1;

    if(curStep > 779)
        game.camZooming = false;
}

function onEvent(e, value1, value2)
{
    switch(e)
    {
        case "(STEPS) Target Camera":
            var value1Parts:Array<String> = value1.split(',');
            var target:String = value1Parts[0].toLowerCase();

            switch(target)
            {
                case 'bf' | 'boyfriend':
                    game.callOnScripts('onMoveCamera', ['boyfriend']);
                case 'dad' | 'opponent':
                    game.callOnScripts('onMoveCamera', ['dad']);
                case 'gf' | 'girlfriend':
                    game.callOnScripts('onMoveCamera', ['gf']);
            }
    }
}