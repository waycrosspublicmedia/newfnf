function postCreate() {
    bloomHandler();
    shakeHandler();
}

var bloomShader = new CustomShader("bloom");

function bloomHandler() {
    bloomShader.brightness = 1.7;
    bloomShader.threshold = 0.01;
    bloomShader.directions = 10;
    bloomShader.quality = 10;
    bloomShader.size = 10.0;

    camGame.addShader(bloomShader);
}

var shakeShader = new CustomShader("shake");

function shakeHandler() {

    shakeShader.strength = 0.1;
    shakeShader.speed = 0.5;
    shakeShader.even = true;
    shakeShader.detail = 50.0;
    shakeShader.baseScale = 0.2;

    camGame.addShader(shakeShader);
    camHUD.addShader(shakeShader);
}

var shaderTimer:Float = 0;

function update(elapsed:Float) {
    shaderTimer += elapsed;

    shakeShader.time = shaderTimer * 50;
}

function onGameOver(e) {
    removeShaders();
}

function destroy() {
    removeShaders();
}

function removeShaders() {
    camGame.removeShader(bloomShader);
    camGame.removeShader(shakeShader);
    camHUD.removeShader(shakeShader);
}
function stepHit(curStep:Int){

    switch(curStep){

                case 256:
            bloomShader.brightness = 1000;
            bloomShader.size = 120.0;
            FlxTween.tween(bloomShader, { brightness: 1.7 }, 1, { ease: FlxEase.circOut });
            FlxTween.tween(bloomShader, { size: 10.0 }, 1, { ease: FlxEase.circOut });

            shakeShader.strength = 10;
            shakeShader.speed = 10;
            FlxTween.tween(shakeShader, { strength: 0.1 }, 1, { ease: FlxEase.circOut });
            FlxTween.tween(shakeShader, { speed: 0.5 }, 1, { ease: FlxEase.circOut });
    }
}