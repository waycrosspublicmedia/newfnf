var dir:String = 'stages/cotp/LivingRoom/';

var pixel:CustomShader = new CustomShader('pixel');

function postCreate()
{
    FlxG.cameras.add(camTV = new FlxCamera(), false);
    camTV.bgColor = 0;
    //camTV.zoom = 1.3;
    camTV.visible = false;

    tvON = new FunkinSprite(-735, -185);
    tvON.frames = Paths.getSparrowAtlas(dir + 'tv_on');
    tvON.animation.addByPrefix('on', 'tv on idle0', 10, true);
    tvON.animation.play('on');
    tvON.scale.set(1.6, 1.6);
    tvON.scrollFactor.set(0.1, 0.1);
    tvON.cameras = [camTV];
    add(tvON);

    tvOFF = new FunkinSprite(-735, -185);
    tvOFF.frames = Paths.getSparrowAtlas(dir + 'tv_off');
    tvOFF.animation.addByPrefix('turn off', 'tv off turn off0', 12, false);
    tvOFF.animation.addByPrefix('off', 'tv off off0', 12, true);
    tvOFF.scale.set(1.6, 1.6);
    tvOFF.scrollFactor.set(0.1, 0.1);
    tvOFF.cameras = [camTV];
    tvOFF.visible = false;
    add(tvOFF);

    hundredPercent = new FunkinSprite(-735, -185).loadGraphic(Paths.image(dir + 'hundredpercent'));
    hundredPercent.scale.set(1.6, 1.6);
    hundredPercent.scrollFactor.set(0.1, 0.1);
    hundredPercent.cameras = [camTV];
    hundredPercent.alpha = 0;
    add(hundredPercent);

    fiftyPercent = new FunkinSprite(-735, -185).loadGraphic(Paths.image(dir + '1in50percent'));
    fiftyPercent.scale.set(1.6, 1.6);
    fiftyPercent.scrollFactor.set(0.1, 0.1);
    fiftyPercent.cameras = [camTV];
    fiftyPercent.alpha = 0;
    add(fiftyPercent);

    FlxG.sound.load(Paths.sound('Teleport'));

    if (Options.gameplayShaders)
    {
        pixel.pxSize = 0.01;
        camGame.addShader(pixel);
    }
}

function stepHit(curStep:Int)
{
    switch(curStep)
    {
        case 1472:
            canDie = false;

            defaultCamZoom = 0.9;
            FlxTween.tween(camHUD, {alpha: 0}, 1, {ease: FlxEase.quartOut});
        case 1488:
            FlxG.sound.play(Paths.sound('Teleport'), 0.9);
        case 1490:
            dad.alpha = 0;
        case 1504:
            FlxTween.num(defaultCamZoom, 1, 1,
            {
                ease: FlxEase.expoInOut,
                onUpdate: (t)->
                {
            	    defaultCamZoom = t.value;
                }
            });
            FlxTween.tween(dad.cameraOffset, {x: dad.cameraOffset.x + 500, y: dad.cameraOffset.y + 25}, 1, {ease: FlxEase.expoInOut});
        case 1548:
            FlxTween.num(pixel.pxSize, 10, (Conductor.stepCrochet / 1000) * 4,
            {
                ease: FlxEase.quadIn,
                onUpdate: (t)->
                {
                    pixel.pxSize = t.value;
                }
            });
        case 1552:
            camTV.visible = true;
            camTV.flash(FlxColor.WHITE, 0.75);

            stage.stageSprites.get('ohMyRetro').visible = true;
            gf.visible = false;

            FlxTween.num(pixel.pxSize, 0.01, (Conductor.stepCrochet / 1000) * 8,
            {
                ease: FlxEase.quadOut,
                onUpdate: (t)->
                {
                    pixel.pxSize = t.value;
                }
            });

            FlxTween.num(defaultCamZoom, 0.39, 13.5,
            {
                ease: FlxEase.sineInOut,
                onUpdate: (t)->
                {
                    defaultCamZoom = t.value;
                }
            });
            FlxTween.tween(camTV, {zoom: 0.39}, 13.5, {ease: FlxEase.sineInOut});
        case 1616:
            tvOFF.visible = true;
            tvOFF.playAnim('turn off');
            tvOFF.animation.finishCallback = function()
            {
                tvOFF.playAnim('off', true);
            }
        case 1632:
            var chance:Int = FlxG.random.int(1, 50);
            FlxTween.tween((chance == 1) ? fiftyPercent : hundredPercent, {alpha: 1}, 3.1);
    }
}