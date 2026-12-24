import Shadow;
import openfl.display.BlendMode;

var blurShader = new CustomShader('blur');
var shadows = [];

function postCreate() {
    blurShader.directions = 16;
    blurShader.quality = 16;
    blurShader.size = 60;

    for (chars in [strumLines.members[0].characters[1], strumLines.members[1].characters[1], strumLines.members[1].characters[2], strumLines.members[1].characters[3], strumLines.members[1].characters[6]]) {
        var shadow = new Shadow(chars);
        
        if (Options.gameplayShaders)
            shadow.shader = blurShader;

        shadow.color = FlxColor.BLACK;

        switch(chars) {
            case strumLines.members[0].characters[1]:
                shadow.transformMatrix = new FlxMatrix(1, 0, 0.5, -0.5, -250, -490);
            case strumLines.members[1].characters[1]:
                shadow.transformMatrix = new FlxMatrix(1, 0, -0.5, -0.5, 200, -900);
            case strumLines.members[1].characters[2]:
                shadow.transformMatrix = new FlxMatrix(1, 0, 0, -1, 0, -500);
            case strumLines.members[1].characters[3]:
                shadow.transformMatrix = new FlxMatrix(0.4, 0.3, 1.4, -1, -20, -290);
            case strumLines.members[1].characters[6]:
                shadow.transformMatrix = new FlxMatrix(1, 0, -0.5, -0.5, 200, -900);
        }
        shadows.push(shadow);
    }
}

function stepHit(curStep:Int) {
    switch (curStep) {
        case 2470:
            for (shadow in shadows) {
                shadow.camera = camBrainChars;
                shadow.alpha = 1.0;
            }

            blurShader.directions = 16;
            blurShader.quality = 4;
            blurShader.size = 10;
        case 2720:
            for (shadow in shadows) {
                shadow.camera = FlxG.camera;
                shadow.alpha = 0.35;
            }

            blurShader.directions = 16;
            blurShader.quality = 16;
            blurShader.size = 60;
    }
}