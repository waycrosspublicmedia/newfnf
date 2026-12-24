import openfl.display.BlendMode;

var heatShader:CustomShader = new CustomShader('heatShader');

function create() {
    heatShader.iTime = 0;
    Water.shader = heatShader;
    BGLights.blend = FGLights.blend = MoonLight.blend = BlendMode.ADD;
    MultiplyTHing.blend = BlendMode.MULTIPLY;
    BleedingGumsMurphy.alpha = 0;
}

function beatHit(curBeat:Int) {
    if (curBeat % 2 == 0) BleedingGumsMurphy.playAnim('idle');
    switch(curBeat){
        case 212:
            FlxTween.tween(BleedingGumsMurphy, {alpha: 1}, (Conductor.crochet / 1000) * 2);
    }
}

var time:Float = 0.0;
function postUpdate(elapsed:Float) {
    time += elapsed;
    BleedingGumsMurphy.x = (Math.sin(time * 1.3) * 30) - 470;
    BleedingGumsMurphy.y = (Math.sin(time) * 30) - 250;
    heatShader.iTime += elapsed;
}