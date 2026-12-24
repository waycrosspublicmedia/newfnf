import flixel.util.FlxAxes;
import flixel.effects.FlxFlicker;
import funkin.backend.utils.DiscordUtil;

var enter:Bool = false;
var transitioning:Bool = false;

function create() {
    DiscordUtil.call("onMenuLoaded", ["Warning"]);

    add(warnTxt = new FunkinText(0, 200, 0, "Warning", 70));
    warnTxt.setFormat(Paths.font("fpsCounter.ttf"), 70, FlxColor.WHITE);
    warnTxt.screenCenter(FlxAxes.X);
    warnTxt.alpha = 0;
    warnTxt.antialiasing = Options.antialiasing;

    add(adsTxt = new FunkinText(0,350,0,
        "The mod contains gore, flashing lights,\nand other elements that may be disturbing to some players.\nIf you are sensitive to these\nit is recommended that you stop playing immediately.",
        50
    ));

    adsTxt.alignment = "center";
    adsTxt.setFormat(Paths.font("Adult-Swim-Font.ttf"), 40, FlxColor.WHITE);
    adsTxt.screenCenter(FlxAxes.X);
    adsTxt.alpha = 0;
    adsTxt.antialiasing = Options.antialiasing;

    add(enterTxt = new FunkinText(0, 700, 0, "Press ENTER to continue", 40));
    enterTxt.setFormat(Paths.font("fpsCounter.ttf"), 40, FlxColor.WHITE);
    enterTxt.screenCenter(FlxAxes.X);
    enterTxt.alpha = 0;
    enterTxt.antialiasing = Options.antialiasing;

    FlxTween.tween(warnTxt, {alpha: 1}, 1, {
        startDelay: 1
    });

    FlxTween.tween(adsTxt, {alpha: 1}, 1, {
        startDelay: 3
    });

    FlxTween.tween(enterTxt, {alpha: 1}, 1, {
        startDelay: 7,
        onComplete: function(_) {
            enter = true;
        }
    });
}

function update(elapsed:Float) {

    if (controls.ACCEPT && enter && !transitioning) {

        transitioning = true;
        enter = false;

        FlxFlicker.flicker(enterTxt,1,0.06,false,false,
            function(flick:FlxFlicker) {
                enterTxt.alpha = 0;
            }
        );

        new FlxTimer().start(1.5, function(tmr:FlxTimer) {
            FlxG.switchState(new ModState("MainMenu"));
        });
    }
}