import funkin.editors.ui.UIColorwheel;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;

var realTxt:FlxText;

public var camCaptions = new FlxCamera();

function postCreate() {
    new FlxTimer().start(0.003, function(_) {
        FlxG.cameras.add(camCaptions, false);
        camCaptions.bgColor = 0;
        camCaptions.alpha = 1;
    });
}

function onEvent(e:EventGameEvent) {
    if (e.event.name == "captionEvent") {
        FlxTween.cancelTweensOf(camCaptions);
        
        if (realTxt != null && (e.event.params[0] != "" && e.event.params[0] != null)) {
            remove(realTxt);
            realTxt = null;
        }

        var text = if (e.event.params.length > 0) e.event.params[0] else null;

        if (text == null || text == "") {
            FlxTween.tween(camCaptions, {alpha: 0}, 0.5, {ease: FlxEase.quadInOut, onComplete: function(_) {
                remove(realTxt);
                realTxt = null;
            }});
            return;
        }

        camCaptions.alpha = 1;
        realTxt = new FlxText(0, FlxG.height - 130, FlxG.width, text, 16);
        realTxt.setFormat(Paths.font("arial_black.ttf"), 32, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        realTxt.borderSize = 5;
        realTxt.cameras = [camCaptions];
        add(realTxt);

        if (realTxt != null) {
            realTxt.setGraphicSize(Std.int(realTxt.width * 1.07));
            FlxTween.tween(realTxt.scale, {x: 1, y: 1}, 0.2, {ease: FlxEase.quadOut});
        }

        if (realTxt.text.indexOf("BITCH") != -1) {
            camCaptions.shake(0.0035, 0.25);
        }
    }
}

function stepHit(curStep:Int) {
    if (curStep >= 624 && curStep <= 642) {
        camCaptions.shake(0.005, 0.15);
    }
}

function update(elapsed:Float) {
    camCaptions.scroll.x = camHUD.scroll.x;
    camCaptions.scroll.y = camHUD.scroll.y;
    camCaptions.zoom = camHUD.zoom;
}