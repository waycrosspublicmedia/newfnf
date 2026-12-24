import openfl.display.BlendMode;
import openfl.geom.ColorTransform;

var purple:FunkinSprite;
var spotlight1:FunkinSprite = new FunkinSprite();
var spotlight2:FunkinSprite = new FunkinSprite();
var black:FunkinSprite = new FunkinSprite(0, 0).makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);
var rightFade:FunkinSprite = new FunkinSprite();
var leftFade:FunkinSprite = new FunkinSprite();
var glowFlander:Character;
var blur:CustomShader = new CustomShader('blurTest');
var bloom:CustomShader = new CustomShader('bloom');
var forceNoCamZooming:Bool = false;

function postCreate() {
    black.camera = camHUD;
    add(black);
    camGame.zoom = defaultCamZoom = 0.35;

    purple = new FunkinSprite(0, 0).loadGraphic(Paths.image('stages/flanders/multiplylight'));
    purple.blend = BlendMode.MULTIPLY;
    purple.zoomFactor = 0;
    purple.scrollFactor.set();
    purple.screenCenter();
    purple.alpha = 0;
    add(purple);

    for (a in [leftFade, rightFade]){
        a.loadGraphic(Paths.image('stages/flanders/FadeSide'));
        a.camera = camHUD;
        a.alpha = 0;
        a.scale.set(0.45, 0.45);
        if (a == rightFade) a.flipX = true;
        a.screenCenter();
        insert(0, a);
    }

    for (a in [spotlight1, spotlight2]){
        a.loadGraphic(Paths.image('stages/flanders/spotlight'));
        a.blend = 0;
        a.alpha = 0;
        add(a);
        switch(a){
            case spotlight1:
                a.x = dad.x - 180;
                a.y = dad.y - 1000;
            case spotlight2:
                a.x = boyfriend.x - 150;
                a.y = boyfriend.y - 1000;
                a.flipX = true;
        }
    }
    camFollow.setPosition(600, 450);
    FlxG.camera.snapToTarget();

    blur.directions = 25;
    blur.quality = 4;
    blur.size = 10;
    glowFlander = new Character(dad.x, dad.y, dad.curCharacter, false);
    glowFlander.shader = blur;
    glowFlander.colorTransform = new ColorTransform();
    glowFlander.colorTransform.color = 0xFFe0a31d;
    glowFlander.alpha = 0.7;
    glowFlander.blend = 0;
    glowFlander.scale.set(1.04, 1.04);
    glowFlander.visible = false;
    insert(members.indexOf(dad), glowFlander);

    bloom.dim = 2; //1.9
	bloom.Quality = 16;
	bloom.Directions = 10;
	bloom.Size = 0; //7
    camGame.addShader(bloom);
}

var shitter:Bool = false;
var cancelCam:Bool = true;
function beatHit(curBeat:Int) {
    if (curBeat >= 0 && curBeat <= 4){
        black.alpha -= 0.2;
        camGame.zoom = defaultCamZoom += 0.03;
    }
    switch(curBeat){
        case 4:
            cancelCam = false;
        case 36:
            //defaultCamZoom += 0.2;
            FlxTween.num(0.53, 0.8, (Conductor.crochet / 1000) * 7, {ease: FlxEase.cubeInOut, onUpdate: (t)->{ defaultCamZoom = t.value; }});
            FlxTween.num(boyfriend.cameraOffset.x, 100, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ boyfriend.cameraOffset.x = t.value; }});
            FlxTween.num(boyfriend.cameraOffset.y, 106, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ boyfriend.cameraOffset.y = t.value; }});
            for (a in [purple, spotlight2]) FlxTween.tween(a, {alpha: 1}, (Conductor.crochet / 1000)* 2, {ease: FlxEase.cubeOut});
        case 44:
            shitter = true;
            changeCamOffsets(dad, dad.cameraOffset.x, 0);
            spotlight1.alpha = 1;
            camGame.zoom = 0.9;
            defaultCamZoom = 0.9;
        case 48:
            shitter = false;
            cancelCam = true;
            FlxG.camera.followLerp = 0.07;
            for (a in [purple, spotlight1, spotlight2]) FlxTween.tween(a, {alpha: 0}, (Conductor.crochet / 1000)* 2, {ease: FlxEase.cubeOut});
            FlxTween.num(0.9, 0.6, (Conductor.crochet / 1000) * 4, {ease: FlxEase.quintOut, onUpdate: (t)->{ defaultCamZoom = t.value; }});
            dad.cameraOffset.y = 50;
            for (a in strumLines.members[0].characters){
                var well = a.getCameraPosition();
                FlxTween.tween(camFollow, {x: well.x, y: well.y}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.quintOut, onComplete: function(){
                    cancelCam = false;
                    FlxG.camera.followLerp = 0.04;
                }});
            }
            changeCamOffsets(boyfriend, 0, 50);
            camZoomingInterval = 1;
            camZoomingStrength = 0.7;
        case 56, 58, 60, 88, 90, 92, 172, 174, 176:
            defaultCamZoom += 0.1;
            changeCamOffsets(dad, -25, -25, true);
        case 72, 74, 76, 104, 106, 108, 156, 158, 160:
            defaultCamZoom += 0.1;
            changeCamOffsets(boyfriend, 15, 15, true);
        case 110:
            changeCamOffsets(boyfriend, 50, 10, true);
            defaultCamZoom += 0.3;
            FlxTween.tween(purple, {alpha: 0.5}, (Conductor.crochet / 1000), {ease: FlxEase.cubeOut});
            FlxTween.tween(spotlight2, {alpha: 1}, (Conductor.crochet / 1000), {ease: FlxEase.cubeOut});
        case 111:
            for (a in [purple, spotlight2]) FlxTween.tween(a, {alpha: 0}, (Conductor.crochet / 1000), {ease: FlxEase.cubeOut});
            changeCamOffsets(boyfriend, 0, 50);
            defaultCamZoom = 0.5;
        case 117:
            shitter = true;
            defaultCamZoom = camGame.zoom = 0.9;
            camMoveAmount = 0;
        case 120:
            shitter = false;
            defaultCamZoom = 0.5;
            camMoveAmount = 30;
        case 125:
            shitter = true;
            defaultCamZoom = camGame.zoom = 0.9;
            camMoveAmount = 0;
        case 128:
            shitter = false;
            defaultCamZoom = 0.5;
            camMoveAmount = 30;
            camZoomingInterval = 4;
            camZoomingStrength = 1;
        case 146:
            shitter = true;
            changeCamOffsets(boyfriend, 100, 100);
            defaultCamZoom = camGame.zoom = 0.9;
        case 148:
            shitter = false;
            changeCamOffsets(boyfriend, 0, 50);
            defaultCamZoom = 0.6;
            camZoomingInterval = 1;
            camZoomingStrength = 0.7;
        case 180:
            camZoomingInterval = 4;
            camZoomingStrength = 1;
            FlxTween.num(boyfriend.cameraOffset.x, -500, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ boyfriend.cameraOffset.x = t.value; }});
            FlxTween.num(boyfriend.cameraOffset.y, -200, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ boyfriend.cameraOffset.y = t.value; }});
            FlxTween.num(0.6, 0.5, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ defaultCamZoom = t.value; }});
            FlxTween.tween(purple, {alpha: 0.5}, (Conductor.crochet / 1000) * 8);
            for (a in [spotlight1, spotlight2]) FlxTween.tween(a, {alpha: 1}, (Conductor.crochet / 1000) * 8);
        case 192:
            FlxTween.num(boyfriend.cameraOffset.x, 0, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ boyfriend.cameraOffset.x = t.value; }});
            FlxTween.num(boyfriend.cameraOffset.y, 50, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ boyfriend.cameraOffset.y = t.value; }});
            FlxTween.num(0.5, 0.6, (Conductor.crochet / 1000) * 8, {onUpdate: (t)->{ defaultCamZoom = t.value; }});
            FlxTween.tween(purple, {alpha: 1}, (Conductor.crochet / 1000) * 8);
            for (a in [spotlight1, spotlight2]) FlxTween.tween(a, {alpha: 0}, (Conductor.crochet / 1000) * 8);

        case 204:
            camZoomingInterval = 1;
            camZoomingStrength = 0.7;
            camHUD.flash();
            for (a in [purple, spotlight1, spotlight2]) a.alpha = 1;
            FlxTween.tween(missesTxt, {alpha: 0}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.quintOut}); FlxTween.tween(accuracyTxt, {alpha: 0}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.quintOut});
            defaultCamZoom = 0.6;

        case 251, 269:
            for (a in [purple, spotlight2, spotlight1]) FlxTween.tween(a, {alpha: 0.45}, Conductor.crochet / 1000, {ease: FlxEase.cubeOut});
            changeCamOffsets(boyfriend, 100, 100);
            defaultCamZoom = 0.9;

        case 252, 270:
            for (a in [purple, spotlight2, spotlight1]) FlxTween.tween(a, {alpha: 1}, Conductor.crochet / 1000, {ease: FlxEase.cubeOut});
            changeCamOffsets(boyfriend, 0, 50);
            defaultCamZoom = 0.6;
        case 334:
            camZoomingInterval = 4;
            camZoomingStrength = 1;
            FlxTween.num(0.6, 0.75, (Conductor.crochet / 1000) * 4, {onUpdate: (t)->{ defaultCamZoom = t.value; }});
            cancelCam = true;
            for (a in strumLines.members[1].characters){
                var well = a.getCameraPosition();
                FlxTween.tween(camFollow, {x: well.x, y: well.y}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.quintOut, onComplete: function(){
                    cancelCam = false;
                }});
            }
        case 338:
            for (a in [leftFade, rightFade]) a.alpha = 1;
        case 340:
            glowFlander.visible = true;
            for (a in [leftFade, rightFade]) FlxTween.tween(a, {x: (a == leftFade) ? -2100 : 400}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.cubeOut});
        case 342:
            for (a in [purple, spotlight2, spotlight1]) FlxTween.tween(a, {alpha: 0}, Conductor.crochet / 1000, {ease: FlxEase.cubeOut});
            FlxTween.num(0.75, 0.55, Conductor.crochet / 1000, {ease: FlxEase.circOut, onUpdate: (t)->{ defaultCamZoom = t.value; }});
            FlxTween.num(0, 2.1, Conductor.crochet / 1000, {ease: FlxEase.circOut, onUpdate: (t)->{ bloom.Size = t.value; }});
            FlxTween.num(2, 1.8, Conductor.crochet / 1000, {ease: FlxEase.circOut, onUpdate: (t)->{ bloom.dim = t.value; }});
            camZoomingInterval = 2;
        case 470:
            camZoomingInterval = 1;
            camZoomingStrength = 0.7;
        case 598:
            cancelCam = true;
            FlxTween.tween(camFollow, {x: 600, y: 450}, (Conductor.crochet / 1000) * 8, {ease: FlxEase.cubeOut});
            FlxTween.num(FlxG.camera.zoom, 0.3, (Conductor.crochet / 1000) * 8, {ease: FlxEase.cubeIn, onUpdate: (t)->{ FlxG.camera.zoom = t.value; }});
            FlxTween.tween(black, {alpha: 1}, (Conductor.crochet / 1000) * 8);
            forceNoCamZooming = true;
            camZooming = false;
    }
}

function stepHit(curStep:Int) {
    switch(curStep){
        case 246, 374, 716:
            enableFastLerp();
            defaultCamZoom = 0.6;
            changeCamOffsets(dad, 0, 50);
        case 310, 444, 646:
            enableFastLerp();
            defaultCamZoom = 0.6;
            changeCamOffsets(boyfriend, 0, 50);
    }
}

function onNoteHit(event) if (forceNoCamZooming) event.enableCamZooming = false;

function postUpdate(elapsed:Float) {
    if (glowFlander.visible && glowFlander.alpha>0 && dad.animation.curAnim != null) {
        if(glowFlander.getAnimName()!=dad.getAnimName())glowFlander.playAnim(dad.getAnimName());
        glowFlander.animation.curAnim.curFrame = dad.animation.curAnim.curFrame;
    }
}

function enableFastLerp(){
    camGameZoomLerp = 0.09;
    new FlxTimer().start((Conductor.stepCrochet / 1000) * 4, function(){
        camGameZoomLerp = 0.05;
    });
}

function changeCamOffsets(char:Character, camX:Float, camY:Float, ?add:Bool){
    if (char != null){
        if (add == null || add == false){
            char.cameraOffset.x = camX;
            char.cameraOffset.y = camY;
        } else {
            char.cameraOffset.x += camX;
            char.cameraOffset.y += camY;
        }
    }
}

var lastFocused:Int = null;
function onCameraMove(e){
    if (cancelCam) e.cancel();
    if (lastFocused != (lastFocused = curCameraTarget) && shitter){
        for (a in strumLines.members[curCameraTarget].characters){
            var well = a.getCameraPosition();
            camFollow.setPosition(well.x, well.y);
            FlxG.camera.snapToTarget();
        }
    }
}