import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxColor;
import flixel.tweens.FlxTween;

var blackScreen:FlxSprite;
var currentTween:FlxTween;

function onEvent(e)
{
    if (e.event.name != "Blackscreen")
        return;

    var enabled:Bool = e.event.params[0];
    var steps:Int = (e.event.params.length > 1 && e.event.params[1] != null) ? Std.int(e.event.params[1]) : 0; //my head hurty uhghfhg fuck mu amsdmkasdk codename engineer

    var crochet:Float = (Conductor.stepCrochet > 0) ? Conductor.stepCrochet : 100;
    var duration:Float = (steps * crochet) / 1000;

    if (currentTween != null)
    {
        currentTween.cancel();
        currentTween = null;
    }

    if (enabled)
    {
        if (blackScreen == null)
        {
            blackScreen = new FlxSprite(0, 0);
            blackScreen.makeGraphic(
                FlxG.width,
                FlxG.height,
                FlxColor.BLACK
            );
            blackScreen.scrollFactor.set(0, 0);
            
            if (camHUD != null)
                blackScreen.cameras = [camHUD];

            insert(0, blackScreen);
        }

        if (steps <= 0)
        {
            blackScreen.alpha = 1;
        }
        else
        {
            blackScreen.alpha = 0;
            currentTween = FlxTween.tween(blackScreen, {alpha: 1}, duration, {
                onComplete: function(t:FlxTween) {
                    currentTween = null;
                }
            });
        }
    }
    else
    {
        if (blackScreen == null)
            return;

        if (steps <= 0)
        {
            removeBlackScreen();
        }
        else
        {
            currentTween = FlxTween.tween(blackScreen, {alpha: 0}, duration, {
                onComplete: function(t:FlxTween) {
                    removeBlackScreen();
                }
            });
        }
    }
}

function removeBlackScreen()
{
    if (currentTween != null)
    {
        currentTween.cancel();
        currentTween = null;
    }

    if (blackScreen == null)
        return;

    remove(blackScreen);
    blackScreen.destroy();
    blackScreen = null;
}