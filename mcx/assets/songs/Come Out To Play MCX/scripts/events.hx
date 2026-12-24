var dir:String = 'stages/cotp/';

public var tails:FunkinSprite;
var knuckles:FunkinSprite;
var eggman:FunkinSprite;

public var camSouls:FlxCamera;

function postCreate() {
    camGame.fade(FlxColor.BLACK, 0, false);

    camHUD.alpha = 0;
    defaultCamZoom = camGame.zoom = 0.85;

        colorPalletes = new CustomShader("adjustColorWow");
    camGame.addShader(colorPalletes);

    remove(strumLines.members[4].characters[0], true);
    insert(members.indexOf(boyfriend), strumLines.members[4].characters[0]);

    strumLines.members[3].characters[0].alpha = 0;
    strumLines.members[4].characters[0].alpha = 0;

    tails = new FunkinSprite(0, 0);
    tails.frames = Paths.getSparrowAtlas(dir + 'people/soultails');
    tails.animation.addByPrefix('idle', 'soultails idle', 12, true);
    tails.animation.play('idle', true);
    insert(members.indexOf(strumLines.members[3].characters[0]), tails);
    tails.alpha = 0;

    eggInst = new FunkinSprite(dad.x - 75, dad.y - 25);
    eggInst.frames = Paths.getSparrowAtlas(dir + 'people/triangle');
    eggInst.animation.addByPrefix('idle', 'triangle idle', 12, true);
    eggInst.animation.play('idle', true);
    insert(members.indexOf(strumLines.members[4].characters[0]), eggInst);
    eggInst.alpha = 0;

    eggman = new FunkinSprite(0, 0);
    eggman.frames = Paths.getSparrowAtlas(dir + 'people/soulegg');
    eggman.animation.addByPrefix('idle', 'soulegg idle', 12, true);
    eggman.animation.play('idle', true);
    insert(members.indexOf(eggInst), eggman);
    eggman.alpha = 0;

    knuckles = new FunkinSprite(0, 0);
    knuckles.frames = Paths.getSparrowAtlas(dir + 'people/soulknux');
    knuckles.animation.addByPrefix('idle', 'soulknux idle', 12, true);
    knuckles.animation.play('idle', true);
    insert(members.indexOf(strumLines.members[4].characters[0]), knuckles);
    knuckles.alpha = 0;

    FlxG.cameras.add(camSouls = new FlxCamera(), false);
    camSouls.bgColor = FlxColor.BLACK;
    camSouls.visible = false;

    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.add(camHUD, false);

    for (i in 0...3)
    {
        strumLines.members[5].characters[i].cameras = [camSouls];
        strumLines.members[5].characters[i].scale.x -= 0.5;
        strumLines.members[5].characters[i].scale.y -= 0.5;
        strumLines.members[5].characters[i].visible = false;
    }
    adjustSoulPosition(0, -800, -600);
    adjustSoulPosition(1, 75, -600);
    adjustSoulPosition(2, -400, -900);

    still_and_know = new FunkinSprite();
    still_and_know.scale.set(0.5, 0.5);
    still_and_know.frames = Paths.getSparrowAtlas(dir + 'HolyHell/still_and_know');
    still_and_know.animation.addByPrefix('Anim1', 'still and know that', 8, false);
    still_and_know.animation.addByPrefix('Anim2', 'still and know i', 8, false);
    still_and_know.animation.addByPrefix('Anim3', 'still and know am', 8, false);
    still_and_know.cameras = [camSouls];
    still_and_know.screenCenter();
    still_and_know.alpha = 0;
    add(still_and_know);

    god = new FunkinSprite(-10, -300);
    god.frames = Paths.getSparrowAtlas(dir + 'HolyHell/GOD');
    god.animation.addByPrefix('GOD', 'god i am god0', 12, false);
    god.cameras = [camSouls];
    god.alpha = 0;
    add(god);

    i = new FunkinSprite().loadGraphic(Paths.image(dir + 'HolyHell/I'));
    i.cameras = [camSouls];
    i.scale.set(0.4, 0.4);
    i.screenCenter();
    i.alpha = 0;
    add(i);

    am = new FunkinSprite().loadGraphic(Paths.image(dir + 'HolyHell/AM'));
    am.cameras = [camSouls];
    am.scale.set(0.4, 0.4);
    am.screenCenter();
    am.alpha = 0;
    add(am);

    i_am_GOD = new FunkinSprite().loadGraphic(Paths.image(dir + 'HolyHell/I AM GOD'));
    i_am_GOD.cameras = [camSouls];
    i_am_GOD.scale.set(0.4, 0.4);
    i_am_GOD.screenCenter();
    i_am_GOD.alpha = 0;
    add(i_am_GOD);

    i_am_GOD_bright = new FunkinSprite().loadGraphic(Paths.image(dir + 'HolyHell/I AM GOD BRIGHT'));
    i_am_GOD_bright.cameras = [camSouls];
    i_am_GOD_bright.scale.set(0.4, 0.4);
    i_am_GOD_bright.screenCenter();
    i_am_GOD_bright.alpha = 0;
    add(i_am_GOD_bright);

    graphicCache.cache(Paths.image(dir + 'HolyHell/RedParticle'));
}

function postUpdate(elapsed:Float) {
    if (!ded)
    {
        var tailsInst = strumLines.members[3].characters[0];
        sinSoulPosition(tailsInst, tails, 'x', 900, 30, -350, -25, -25);
        sinSoulPosition(tailsInst, tails, 'y', 1300, 40, -100, -25, -25);
    
        var knucklesInst = strumLines.members[4].characters[0];
        sinSoulPosition(knucklesInst, knuckles, 'x', 750, 20, 250, 0, -25);
        sinSoulPosition(knucklesInst, knuckles, 'y', 1450, 30, -50, 0, -25);
    
        sinSoulPosition(eggInst, eggman, 'x', 1150, 20, -100, 0, 0);
        sinSoulPosition(eggInst, eggman, 'y', 650, 35, -150, 0, 0);
    }
}


function onCountdown(e:CountdownEvent)
{
    e.cancelled = true;
}

function onSongStart(){
    camGame.fade(FlxColor.BLACK, (Conductor.crochet / 1000) * 4, true);
    camZooming = true;
}

var ass:Bool = false;
function beatHit(curBeat:Int) {
    switch(curBeat){
        case 14:
            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.crochet / 1000) * 4);
            FlxTween.num(1.1, 0.76, (Conductor.crochet / 1000) * 4, {ease: FlxEase.cubeInOut, onUpdate: (t)->{
            	defaultCamZoom = t.value;
        	}});
        case 80, 176:
            ass = true;
            camMoveAmount = 0;

            FlxTween.tween(camFollow, {x: 525, y: 550}, (Conductor.stepCrochet / 1000) * 6, {ease: FlxEase.quartOut});

            if (curBeat == 80) for (a in [strumLines.members[3].characters[0], tails, strumLines.members[4].characters[0], knuckles, eggInst, eggman]){
                FlxTween.tween(a, {alpha: 0.8}, (Conductor.crochet / 1000) * 2);
            }
        case 84, 180:
            if (curBeat == 84)
            {
                laugh.visible = false;
                boyfriend.alpha = 1;
            }

            FlxTween.num(defaultCamZoom, 0.76, (Conductor.stepCrochet / 1000) * 8,
            {
                ease: FlxEase.quadInOut,
                onUpdate: (t)->
                {
            	    defaultCamZoom = t.value;
                }
            });
            FlxTween.tween(camFollow, {x: 900, y: 500}, (Conductor.stepCrochet / 1000) * 12, {ease: FlxEase.quadInOut});
        case 112, 208:
            FlxTween.num(defaultCamZoom, 1.2, (Conductor.stepCrochet / 1000) * 16,
            {
                ease: FlxEase.cubeIn,
                onUpdate: (t)->
                {
            	    defaultCamZoom = t.value;
                },
                onComplete: (t)->
                {
                    defaultCamZoom = 0.76;
                }
            });
            FlxTween.tween(camFollow, {x: -75, y: 525}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.cubeIn});
        case 116, 212:
            ass = false;
            camMoveAmount = 10;

            if (curBeat == 212)
            {
                canDie = false;

                camSouls.visible = true;
                camHUD.alpha = 0;

                for (i in [strumLines.members[3].characters[0], tails, strumLines.members[4].characters[0], knuckles, eggInst, eggman])
                {
                    i.kill();
                }
                for (i in [healthBar, healthBarBG, iconP1, iconP2, accuracyTxt, missesTxt, scoreTxt, boyfriend, gf])
                {
                    i.visible = false;
                }
                for (cotp in ['bloodyhillback', 'bloodyhilgeysers', 'bloodyhillwaterfall', 'bloodyhillfront'])
                {
                    stage.stageSprites.get(cotp).visible = false;
                }
                for (holyhell in ['sky', 'back', 'fore', 'gradient'])
                {
                    stage.stageSprites.get(holyhell).visible = true;
                }

                for (i in 0...4)
                {
                    strumLines.members[1].members[i].x = [300, 430, 740, 865][i];
                }
            }
        case 213:
            // reorder since the change character event freaking stinks
            for (lol in [boyfriend, stage.stageSprites.get('fore'), stage.stageSprites.get('gradient')])
            {
                remove(lol, true);
                add(lol);
            }
        case 216:
            soulEmerge(0);
        case 220:
            soulEmerge(1);
        case 224:
            soulEmerge(2);
        case 264:
            for (i in 0...3)
            {
                strumLines.members[5].characters[i].visible = false;
                strumLines.members[0].characters[0].visible = false;
            }

            cpuStrums.visible = false;
        case 272:
            canDie = true;
            boyfriend.cameraOffset = FlxPoint.weak(350, 550);
            
            god.alpha = 0;
            camSouls.bgColor = 0;

            FlxTween.tween(i_am_GOD_bright, {alpha: 0}, 0.35, {ease: FlxEase.quadOut});
            FlxTween.tween(i_am_GOD, {alpha: 1}, 0.35, {ease: FlxEase.quadOut});

            initParticles();
        case 336:
            iconP1.setIcon('mcxthrill');
            iconP1.origin.set(iconP1.width, iconP1.height / 2);
            strumLines.members[0].characters[0].visible = true;
            
            healthBar.createFilledBar(dad.iconColor, 0xFFFE0500);
            healthBar.updateBar();

            camSouls.visible = false;

            allowParticles = false;
            for (particle in 0...particles.length)
            {
                particles[particle].visible = false;
            }

            for (holyhell in ['sky', 'back', 'fore', 'gradient'])
            {
                stage.stageSprites.get(holyhell).visible = false;
            }
            for (holyhell in ['sun', 'sunsetbloodyhillwaterfalls', 'sunsetfront'])
            {
                stage.stageSprites.get(holyhell).visible = true;
            }

            cpuStrums.visible = true;
            for (i in 0...4)
            {
                strumLines.members[1].members[i].x = [96, 208, 320, 432][i];
            }

            for (i in [healthBar, healthBarBG, iconP1, iconP2, accuracyTxt, missesTxt, scoreTxt, boyfriend])
            {
                i.visible = true;
            }
            case 337:
                boyfriend.cameraOffset.set(700, 690);
                        
    }
}

function stepHit(stepHit:Int)
{
    switch(stepHit)
    {
        case 328, 330, 332, 334:
            boyfriend.alpha = 0;
            laugh.visible = true;
            laugh.animation.play('laugh');

            FlxTween.num(defaultCamZoom, defaultCamZoom + 0.05, (Conductor.stepCrochet / 1000) * 1.5,
            {
                ease: FlxEase.quadOut,
                onUpdate: (t)->
                {
            	    defaultCamZoom = t.value;
                }
            });

            FlxTween.tween(camGame, {angle: (curStep == 328 || curStep == 332) ? -2 : 2}, (Conductor.stepCrochet / 1000) * 1.5, {ease: FlxEase.quadOut});
        case 336:
            FlxTween.tween(camGame, {angle: 0}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.quadInOut});
        case 706, 710, 714, 718:
            FlxTween.num(defaultCamZoom, defaultCamZoom + 0.075, (Conductor.stepCrochet / 1000) * 1,
            {
                ease: FlxEase.quartOut,
                onUpdate: (t)->
                {
            	    defaultCamZoom = t.value;
                }
            });
        case 1060, 1064:
            still_and_know.alpha = 1;
            if (curStep != 1064) still_and_know.animation.play('Anim1');
        case 1062:
            still_and_know.alpha = 0;
        case 1070:
            still_and_know.animation.play('Anim2');
        case 1070:
            still_and_know.animation.play('Anim3');
        case 1077:
            FlxTween.tween(i, {alpha: 1}, 0.35, {ease: FlxEase.quadOut});
        case 1078:

            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.sineOut});
        case 1080:
            still_and_know.alpha = 0;
            god.alpha = 1;
            god.animation.play('GOD');

            FlxTween.tween(am, {alpha: 1}, 0.1, {ease: FlxEase.quadOut});
        case 1084:
            FlxTween.tween(i, {alpha: 0}, 0.1, {ease: FlxEase.quadOut});
            FlxTween.tween(am, {alpha: 0}, 0.1, {ease: FlxEase.quadOut});
            FlxTween.tween(i_am_GOD_bright, {alpha: 1}, 0.1, {ease: FlxEase.quadOut});
    }
}

function onCameraMove(e){
    if (ass) e.cancel();
}

// helper functions so we dont repeat shit
function soulEmerge(char:Int)
{
    strumLines.members[5].characters[char].visible = true;
    strumLines.members[5].characters[char].animation.play('emerge');
    strumLines.members[5].characters[char].animation.finishCallback = function()
    {
        strumLines.members[5].characters[char].animation.play('idle');
        strumLines.members[5].characters[char].animation.finishCallback = null;
    }
}

function adjustSoulPosition(char:Int, x:Float, y:Float)
{
    strumLines.members[5].characters[char].x += x;
    strumLines.members[5].characters[char].y += y;
}

function sinSoulPosition(instrument:FunkinSprite, soul:FunkinSprite, position:String, division:Float, multiplier:Float, addition:Float,
    soulX:Float, soulY:Float)
{
    switch(position)
    {
        case 'x':
            instrument.x = (Math.sin((Conductor.songPosition / division)) * multiplier) + addition;
        case 'y':
            instrument.y = (Math.sin((Conductor.songPosition / division)) * multiplier) + addition;
    }

    soul.setPosition(instrument.x + soulX, instrument.y + soulY);
}

var allowParticles:Bool = true;
var particles:Array<FunkinSprite> = [];
function initParticles()
{
    if (!allowParticles) return;

    var particle = new FunkinSprite(null, null).loadGraphic(Paths.image(dir + 'HolyHell/RedParticle'));
    particle.x = FlxG.random.float(-500, FlxG.width * 1.5);
    particle.y = stage.stageSprites.get('gradient').height - particle.height;
    particle.scrollFactor.set();
    particle.moves = true;
    particle.scale.set(0.06, 0.06);
    particle.antialiasing = true;
    particle.blend = 0;
    FlxTween.tween(particle, {x: particle.x + FlxG.random.float(25, 50)}, FlxG.random.float(0.5, 0.75),
    {
        ease: FlxEase.sineInOut,
        type: 4
    });
    particle.acceleration.y = FlxG.random.float(-150, -175);
    particles.push(particle);
    add(particle);

    new FlxTimer().start(5, function()
    {
        particle.destroy();
    });

    // delay
    new FlxTimer().start(FlxG.random.float(0.15, 0.225), function()
    {
        initParticles();
    });
}