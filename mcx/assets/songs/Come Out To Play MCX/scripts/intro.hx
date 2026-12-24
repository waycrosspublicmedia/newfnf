// this is AWFUL im so sorry

import flixel.addons.display.FlxBackdrop; 
import flixel.effects.FlxFlicker;

var bg:FunkinSprite;
var idk:FlxBackdrop;
var clouds:FlxBackdrop;
var geysers:FlxBackdrop;
var ground:FlxBackdrop;
var water:FunkinSprite;
var waterLines:FlxBackdrop;
var sonic:FunkinSprite;
var logo:FunkinSprite;
var jump:FunkinSprite;
var ring:FunkinSprite;
var land:FunkinSprite;
public var laugh:FunkinSprite;

function postCreate() {
    bg = new FunkinSprite(0, 0).loadGraphic(Paths.image('intro/IMG_2406'));

    idk = new FlxBackdrop(Paths.image('intro/IMG_2408'), FlxAxes.X);
    idk.velocity.x = -250;

    clouds = new FlxBackdrop(Paths.image('intro/IMG_2407'), FlxAxes.X);
    clouds.velocity.x = -320;

    geysers = new FlxBackdrop(null, FlxAxes.X);
    geysers.frames = Paths.getSparrowAtlas('intro/geysers');
    geysers.animation.addByPrefix('ok', 'idle0', 12, true);
    geysers.animation.play('ok', true);
    geysers.velocity.x = -225;

    ground = new FlxBackdrop(null, FlxAxes.X);
    ground.frames = Paths.getSparrowAtlas('intro/introwaterfall');
    ground.animation.addByPrefix('ok', 'introwaterfall idle', 12, true);
    ground.animation.play('ok', true);
    ground.velocity.x = -265;

    water = new FunkinSprite(0, 0).loadGraphic(Paths.image('intro/IMG_2409'));

    waterLines = new FlxBackdrop(null, FlxAxes.X);
    waterLines.frames = Paths.getSparrowAtlas('intro/waterhighlights');
    waterLines.animation.addByPrefix('ok', 'waterhighlights idle', 12, true);
    waterLines.animation.play('ok', true);
    waterLines.velocity.x = -265;

    sonic = new FunkinSprite(0, 0);
    sonic.frames = Paths.getSparrowAtlas('intro/fingerwagring');
    sonic.animation.addByPrefix('ok', 'fingerwag wag', 12, true);
    sonic.animation.play('ok', true);

    ring = new FunkinSprite(0, 0).loadGraphic(Paths.image('intro/IMG_2425'));

    jump = new FunkinSprite(0, 0);
    jump.frames = Paths.getSparrowAtlas('intro/sonicexejumpfromring');
    jump.animation.addByPrefix('ok', 'jumpfromring jump', 12, false);
    jump.animation.addByPrefix('gone', 'jumpfromring offscreen', 11, false);
    jump.animation.finishCallback = (a)->{
		if (a == 'ok') 
			jump.animation.play('gone');
            jump.y += 165;
            ring.alpha = 1;
            new FlxTimer().start(0.15, function(){
                jump.y += 50;
            });
	}

    logo = new FunkinSprite(0, 0).loadGraphic(Paths.image('intro/IMG_2434'));

    for (a in [bg, idk, geysers, clouds, ground, water, waterLines, sonic, ring, jump, logo]){
        a.scale.set(0.8, 0.8);
        a.scrollFactor.set();
        a.screenCenter();
        add(a);
    }

    ring.scale.set(0.4, 0.4);
    ring.y -= 170;
    ring.alpha = 0;
    sonic.y -= 170;
    logo.scale.set(0.5, 0.5);
    logo.y += 200;
    jump.alpha = 0;
    jump.y -= 170;

    land = new FunkinSprite(-110, -170);
    land.frames = Paths.getSparrowAtlas('intro/sonicexeland');
    land.animation.addByPrefix('land', 'xland land', 12, false);
    land.alpha = 0;
    land.scale.set(0.9, 0.9);
    add(land);
    land.animation.finishCallback = (a)->{
		if (a == 'land'){
			land.alpha = 0;
            if (laugh == null || laugh.alpha == 0) boyfriend.alpha = 1; // the laugh may already have started
        }
	}

    laugh = new FunkinSprite(-600, -500);
    laugh.frames = Paths.getSparrowAtlas('intro/sonicexeLaugh');
    laugh.animation.addByPrefix('laugh', 'sonicexelaugh laugh', 12, false);
    laugh.alpha = 0;
    laugh.scale.set(0.45, 0.45);
    insert(members.indexOf(tails), laugh);

    canDie = false;
}

var ass:Bool = false;
function stepHit(curStep:Int) {
    switch(curStep){
        case 44:
            FlxFlicker.flicker(logo, 0.5, 0.06, false);
            sonic.alpha = 0;
            jump.alpha = 1;
            jump.animation.play('ok', false);
        case 52:
            for (a in [bg, idk, geysers, clouds, ground, water, waterLines, sonic, ring, jump, logo]){
                remove(a);
                a.destroy();
            }
            defaultCamZoom = camGame.zoom = 1.1;
            boyfriend.alpha = 0;
            land.alpha = 1;
            land.animation.play('land', false);
            boyfriend.cameraOffset.x = -100;
        case 56:
            boyfriend.alpha = 0;
            land.alpha = 0;
            laugh.alpha = 1;
            laugh.animation.play('laugh');
        case 58:
            laugh.animation.play('laugh');
        case 60:
            laugh.animation.play('laugh');
        case 62:
            laugh.animation.play('laugh');
        case 66:
            ass = true;
            boyfriend.cameraOffset.x = 150;
            FlxTween.tween(camFollow, {x: 725, y: 550}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.cubeInOut, onComplete: function(){
                ass = false;
                canDie = true;
            }});
            laugh.visible = false;
            boyfriend.alpha = 1;
    }
}

function onCameraMove(e){
    if (ass) e.cancel();
}