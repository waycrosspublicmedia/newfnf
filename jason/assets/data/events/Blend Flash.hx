import openfl.display.BlendMode;

var flash:FlxSprite;

function postCreate()
{
    flash = new FlxSprite(-FlxG.width, -FlxG.height).loadGraphic(Paths.image("game/flash"));
    flash.scale.set(4,4);
    flash.scrollFactor.set(0, 0);
    flash.cameras = [camHUD];
    flash.alpha = 0;
    flash.blend = BlendMode.ADD;
    add(flash);
}

function onEvent(event)
{
    if (event.event.name == "Blend Flash")
    {
        flash.color = event.event.params[1];
        flash.alpha = 0.5;
        var duration = event.event.params[0] * Conductor.stepCrochet / 1000;

        FlxTween.cancelTweensOf(flash);
        FlxTween.tween(flash, {alpha: 0}, duration);
    }
}