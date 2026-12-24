import openfl.display.BlendMode;

var white:FlxSprite;
var whitecam:FlxCamera;

function onEvent(_){
    if (_.event.name == 'flashadd'){
        white = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
        white.cameras = [camHUD];
        white.blend = BlendMode.ADD;
        white.screenCenter(FlxAxes.XY);
        insert(1,white);
        white.alpha = _.event.params[0];
        FlxTween.tween(white, {alpha: 0}, (_.event.params[1]), {ease:FlxEase.linear});	
    }
}