//AIDEN-DOES-STUFF WAS HERE

import openfl.geom.ColorTransform;

var black = new FlxSprite();
var otherblack = new FlxSprite();

function create() {
    black.makeSolid(2100 * 2, 1280 * 2, FlxColor.BLACK);
    black.screenCenter();
    black.alpha = 0;
    insert(9, black);
}

function beatHit() {
	switch(curStep) {
        case 124:
            black.alpha = 1;
        case 128:
            FlxG.camera.flash(0xFFFFFFFF, 1);
            black.alpha = 0;
        case 384:
            FlxTween.tween(FlxG.camera, {zoom: 0.9}, (Conductor.stepCrochet * 124 / 1000), {ease: FlxEase.linear});
        case 508:
            FlxTween.tween(FlxG.camera, {zoom: 1.1}, (Conductor.stepCrochet * 4 / 1000),  {ease: FlxEase.backOut});
        case 640:
            FlxTween.tween(FlxG.camera, {zoom: 0.9}, (Conductor.stepCrochet * 14 / 1000), {ease: FlxEase.quadOut});
        case 652:
            black.alpha = 1;
        case 656:
            FlxG.camera.flash(0xFFFFFFFF, 1);
            black.alpha = 0;
        case 716:
            defaultCamZoom += 0.2;
        case 720:
            defaultCamZoom -= 0.2;
            FlxTween.tween(FlxG.camera, {zoom: 0.9}, (Conductor.stepCrochet * 56 / 1000), {ease: FlxEase.linear});
        case 796:
            black.alpha = 1;
        case 800:
            FlxG.camera.flash(0xFFFFFFFF, 1);
            black.alpha = 0;
        case 864:
            black.alpha = 1;
        case 868:
            FlxG.camera.flash(0xFFFFFFFF, 1);
            black.alpha = 0;
        case 992:
            black.alpha = 1;
            FlxG.camera.flash(0xFFFF0000, 1);
    }
}