var shakeDaWindow:Bool = null;
var shakeIntensity:Int = 0;

function onEvent(_)
    if (_.event.name == "Shake Window"){
        shakeDaWindow = _.event.params[0];
        shakeIntensity = _.event.params[1];
    }

function update()
    if (shakeDaWindow)
        window.move(window.x + FlxG.random.int(-shakeIntensity, shakeIntensity), window.y + FlxG.random.int(-shakeIntensity, shakeIntensity));