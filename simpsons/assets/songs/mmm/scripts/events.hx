//var _checkStartingCutscene:Bool = true;

//function onStartCountdown(e) {
//  if (!_checkStartingCutscene) return;
//  e.cancel();
//  startCutscene("mmm-", cutscene, null, true); // change it to whatever
//  _checkStartingCutscene = true;
//}

import openfl.display.BlendMode;
import openfl.geom.ColorTransform;

var glowLisa:Character;

function postCreate() {
    strumLines.members[2].characters[0].alpha = 0;

    multiplyBlend = new FlxSprite(0, 0).loadGraphic(Paths.image("stages/homer/multiplyBlend"));
    multiplyBlend.cameras = [camHUD];
    multiplyBlend.blend = 9;
    multiplyBlend.alpha = 0;
    insert(0, multiplyBlend);

    blackBlur = new FlxSprite(-1280, 0).loadGraphic(Paths.image("stages/homer/blackBlur"));
    blackBlur.cameras = [camHUD];
    blackBlur.alpha = 0;
    insert(0, blackBlur);
    
    glowLisa = new Character(strumLines.members[2].characters[0].x, strumLines.members[2].characters[0].y, strumLines.members[2].characters[0].curCharacter, false);
    glowLisa.colorTransform = new ColorTransform();
    glowLisa.colorTransform.color = 0xFFe0a31d;
    glowLisa.alpha = 0.7;
    glowLisa.blend = 0;
    glowLisa.scale.set(1.04, 1.04);
    glowLisa.visible = false;

    for (i in [strumLines.members[2].characters[0], glowLisa]) {
        FlxTween.tween(i, {y: 175}, 4, {ease: FlxEase.quadInOut, type: FlxTween.PINGPONG});
        i.x = -1800;
        i.y = 225;
        i.cameras = [camHUD];
        i.alpha = 0;
        //i.blend = 0;
    };

    strumLines.members[2].characters[0].scale.set(1.25, 1.25);
    glowLisa.scale.set(1.125, 1.125);
}

function beatHit(e) {
    switch(e) {
        case 248:
            for (b in [strumLines.members[2].characters[0], glowLisa]) {
                FlxTween.tween(b, {alpha: 0.35}, 3.5, {ease: FlxEase.quadOut});
                FlxTween.tween(b, {x: 0}, 2, {ease: FlxEase.quartOut});
            };
            FlxTween.tween(blackBlur, {alpha: 1}, 3.5, {ease: FlxEase.quadOut});
            FlxTween.tween(blackBlur, {x: 0}, 2, {ease: FlxEase.quartOut});
            FlxTween.tween(multiplyBlend, {alpha: 1}, 2, {ease: FlxEase.quadOut});
            glowLisa.visible = true;
        case 312:
            for (b in [strumLines.members[2].characters[0], glowLisa]) {
                FlxTween.tween(b, {alpha: 0}, 5, {ease: FlxEase.quadOut});
                FlxTween.tween(b, {y: -200}, 8, {ease: FlxEase.quadIn});
            };
            FlxTween.tween(blackBlur, {alpha: 0}, 5, {ease: FlxEase.quadOut});
            FlxTween.tween(blackBlur, {x: -1280}, 8, {ease: FlxEase.quadIn});
        case 321:
            camGame.followLerp = 0;
            FlxTween.tween(camGame.scroll, {x: 350, y: 0}, (Conductor.crochet / 1000) * 16, {ease: FlxEase.quartOut});
            FlxTween.num(0.6, 0.8, (Conductor.crochet / 1000) * 16, {onUpdate: (t)->{ defaultCamZoom = t.value; }});
        case 344:
            FlxTween.tween(multiplyBlend, {alpha: 0}, 8, {ease: FlxEase.quadOut});
            FlxTween.tween(camGame.scroll, {x: -475, y: -75}, (Conductor.crochet / 1000) * 8, {ease: FlxEase.quartOut});
            FlxTween.num(0.6, 0.5, (Conductor.crochet / 1000) * 16, {onUpdate: (t)->{ defaultCamZoom = 0.6; }});
        case 351:
            camGame.followLerp = 0.1;
        case 452:
            FlxG.camera.shake(0.01, 0.2);
    }
}

function postUpdate(elapsed:Float) {
    if (glowLisa.visible && glowLisa.alpha>0 && strumLines.members[2].characters[0].animation.curAnim != null) {
        if(glowLisa.getAnimName()!=strumLines.members[2].characters[0].getAnimName())glowLisa.playAnim(strumLines.members[2].characters[0].getAnimName());
        glowLisa.animation.curAnim.curFrame = strumLines.members[2].characters[0].animation.curAnim.curFrame;
    }
}