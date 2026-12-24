import openfl.display.BlendMode;
import flixel.addons.display.FlxBackdrop;
import hxvlc.flixel.FlxVideoSprite;

var dadGroup;
var bfGroup;

public var sigh;
var dadswitchsize:Float = 1.3;

function postCreate() {
    gf?.centeredCamera = true;
    
    if (strumLines != null && strumLines.members != null && strumLines.members.length > 1) {
        dadGroup = strumLines.members[0].characters;
        bfGroup = strumLines.members[1].characters;
    }
}

function create() {
    window.title = "";
}

function stepHit(curStep:Int) {
    switch(curStep) {

        case 15:
            window.title = "THE BEGINNING";
        case 304:
            window.title = "SOMETHING HAS TO CHANGE";
        case 704:
        window.title = "";
            if (dadGroup != null && dadGroup.length > 0) {
                dadGroup[1].x = dadGroup[0].x - 450;
                dadGroup[1].scale.set(dadswitchsize, dadswitchsize);
                dadGroup[1].y = dadGroup[0].y - 300;

            } else if (dadGroup != null && dadGroup.length > 0) {
                dadGroup[0].x = dadGroup[0].x - 200;
                dadGroup[0].scale.set(dadswitchsize, dadswitchsize);
            }

            if (bfGroup != null && bfGroup.length > 0) {
                bfGroup[0].x = bfGroup[0].x + 100;
                bfGroup[0].scale.set(0.6, 0.6);
            }
        case 704:
            window.title = "SOMETIHNG HAS TO CHANGE";
        case 888:
            window.title = "!";
        case 896:
            window.title = "SOMETHING HAS TO CHANGE";
        case 960:
            window.title = "";
        case 976:
            window.title = "INCESSANT.";
        case 1232:
            window.title = "";
        case 1240:
            window.title = "REMEMBER ME";
        case 1248:
            window.title = "VICIOUS CYCLE";
        case 1488:
            window.title = "THE DESIRE TO EXIST.";
    }
}
