// i thought this was cute okay dont remove this pls :<

var transitioning:Bool = false;

function update() {
    if (!transitioning && (controls.ACCEPT || FlxG.mouse.justPressed)) {
        transitioning = true;

        switch(curSelected) {
            case 0: playMenuMusic(null);
            case 1, 2, 3: 
                playMenuMusic('editor');
                FlxG.autoPause = false;
            case 4:
                transitioning = false;
        }
    }
}