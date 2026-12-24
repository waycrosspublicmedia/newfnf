var tungtung:Character;
var oldBf:Character;

var leftBar:FlxSprite;
var rightBar:FlxSprite;

var fxCam:FlxCamera;

function onCreate()
{
    fxCam = new FlxCamera();
    fxCam.bgColor = 0x0;

    setVar("camFX", fxCam);

    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.remove(camOther, false);

    FlxG.cameras.add(fxCam, false);
    FlxG.cameras.add(camHUD, false);
    FlxG.cameras.add(camOther, false);

    camHUD.alpha = 0;
    camGame.alpha = 0;

    tungtung = new Character(boyfriend.x + 1000, 2100, "tung", true);
    insert(game.members.indexOf(game.getLuaObject("sprite6")), tungtung);
    
    leftBar = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF000000);
    leftBar.x -= FlxG.width;
    leftBar.camera = fxCam;
    add(leftBar);

    rightBar = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF000000);
    rightBar.x += FlxG.width;
    rightBar.camera = fxCam;
    add(rightBar);
}

function onCreatePost()
{
    for (bye in [game.comboGroup, game.iconP1,game.iconP2,game.timeBar,game.scoreTxt, game.healthBar])
        bye.alpha = 0;
}

function onSongStart()
{
    for(cam in [camHUD, camGame])
        FlxTween.tween(cam, {alpha: 1}, 2);
}

var rasenjan:FlxSprite;

function onStepHit()
{
    switch(curStep)
    {
        case 254:
            for(i in [game.getLuaObject("black"), game.getLuaObject("sprite11"), game.getLuaObject("plug")])
                i.visible = true;

            FlxTween.tween(game.getLuaObject("black"), {alpha: 1}, (Conductor.stepCrochet / 1000) * 8, {onComplete: function(){
                remove(dad);
                add(dad);

                dad.alpha = 0.000001;
                dad.playAnim("stand");
                dad.specialAnim = true;

                FlxTween.tween(game.getLuaObject("sprite11"), {alpha: 1}, (Conductor.stepCrochet / 1000) * 4);

                FlxTween.tween(game.getLuaObject("plug"), {y: (-950)}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.backInOut});
                FlxTween.tween(dad, {alpha: 1}, (Conductor.stepCrochet / 1000) * 4, {onComplete: function(){
                    new FlxTimer().start((Conductor.stepCrochet / 1000) * 14, function(){
                            dad.playAnim("plug");
                            dad.specialAnim = true;
                        });
                }});
            }});
        case 268:
            FlxTween.tween(camHUD, {alpha: 0}, (Conductor.stepCrochet / 1000) * 4);
        case 286:
            FlxTween.tween(leftBar, {x: leftBar.x + 850}, (Conductor.stepCrochet / 1000) * 2);
            FlxTween.tween(rightBar, {x: rightBar.x - 850}, (Conductor.stepCrochet / 1000) * 2);
        case 288:
            for(i in [game.getLuaObject("sprite10"), game.getLuaObject("sprite11"), game.getLuaObject("sprite1")])
                i.destroy();

            camFollow.setPosition(600, 2200);
            FlxG.camera.snapToTarget();

            game.isCameraOnForcedPos = false;

            FlxTween.tween(leftBar, {x: -FlxG.width + 120}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut});
            FlxTween.tween(rightBar, {x: FlxG.width - 120}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut});
            game.camGame.flash(0xFFFFFFFF, 2);

            remove(dad);
            addBehindBF(dad);

            dad.y = 2350;
            dad.x += 80;

            boyfriend.x -= 100;
            boyfriend.y = 2550;
        case 336:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.stepCrochet / 1000) * 4);
        case 378:
            for(i in [game.getLuaObject("black"), game.getLuaObject("plug"), game.getLuaObject("sprite11")])
                i.destroy();

            FlxTween.tween(tungtung, {x: tungtung.x - 900}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.expoIn, onComplete: function(){
                new FlxTimer().start(0.05, function(twn){
                    if(twn.loopsLeft % 2 == 0)
                        FlxTween.tween(tungtung, {x: tungtung.x - 100}, 0.05);
                    else
                        FlxTween.tween(tungtung, {x: tungtung.x + 100}, 0.05);
                }, 30);
            }});
        case 396:
            boyfriend.velocity.y = -2000;
            boyfriend.acceleration.y = 10000;
            boyfriend.color = 0xFF870000;

            sangre = new FlxSprite(boyfriend.x-150, 2250).loadGraphic(Paths.image("bgs/White/sangrebro"));
            sangre.scale.set(1.8, 1.8);
            sangre.updateHitbox();
            add(sangre);

            FlxTween.tween(sangre.scale, {x: 1.9, y: 1.9}, 0.2);
            FlxTween.tween(sangre, {alpha: 0}, 1, {startDelay: 0.4});
        case 399: //Aqui entra tuntunsajur
            game.isCameraOnForcedPos = false;

            game.boyfriend.playAnim("giro");
            remove(game.boyfriend);

            game.boyfriend = tungtung;
            add(game.boyfriend);

            game.moveCamera(false);

            FlxTween.tween(tungtung, {x: tungtung.x - 400}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.expoIn, onUpdate: function(){
                game.moveCameraSection();
            }});
        case 460:
            rasenjan = new FlxSprite(180, 2350);
            rasenjan.frames = Paths.getSparrowAtlas("bgs/White/rotosprite");
            rasenjan.animation.addByPrefix("idle", "gggf instancia", 24, true);
            add(rasenjan);

            FlxTween.tween(rasenjan, {y: 0}, (Conductor.stepCrochet / 1000) * 2, {ease:FlxEase.quadIn});
        case 462:
            rasenjan.x = 700;
            FlxTween.tween(rasenjan, {y: 2500}, (Conductor.stepCrochet / 1000) * 2, {ease:FlxEase.quadIn});
        case 464:
            camGame.shake(0.05, 6);
            FlxTween.tween(rasenjan.scale, {x: 200, y: 200}, (Conductor.stepCrochet / 1000) * 2, {ease:FlxEase.quadIn});
    }
}

function onDestroy(){
    for(i in [game.getLuaObject("sprite1"), game.getLuaObject("sprite10"), game.getLuaObject("sky"), game.getLuaObject("sprite2"), game.getLuaObject("sprite5"), game.getLuaObject("sprite4"), game.getLuaObject("sprite3"), game.getLuaObject("sprite8"), game.getLuaObject("sprite7"), game.getLuaObject("sprite6"), game.getLuaObject("black"), game.getLuaObject("plug"), game.getLuaObject("sprite11"), game.getLuaObject("sprite9")])
        i.destroy();
}