var rainbow = new CustomShader("rainbow");
var faster:Int;
var forceNoCamZooming:Bool = false;
var camAngleThing:Bool = false;

function create() playCutscenes = true;

function postCreate(){
    rainbow.hset("iTime", 0);
    rainbow.hset("val", 1);
    rainbow.hset("sat", 1);
    faster = 1;
    playCutscenes = true;
}

function update(elapsed:Float){
    if (!paused) rainbow.data.iTime.value = [rainbow.data.iTime.value[0] + elapsed * faster];
}

function beatHit(curBeat){
    switch(curBeat){
        case 32: 
            shader();
            if (FlxG.save.data.flashing) camHUD.flash();
        case 96:
            byeshader();
            if (FlxG.save.data.flashing) camHUD.flash();
        case 160:
            shader();
            if (FlxG.save.data.flashing) camHUD.flash();
        case 224:
            if (FlxG.save.data.flashing) camHUD.flash();
            faster = 4;
            rainbow.hset("val", 2);
            rainbow.hset("sat", 2);
            camAngleThing = true;
            defaultCamZoom += 0.2;
        case 288:
            byeshader();
            if (FlxG.save.data.flashing) camHUD.flash();
            camAngleThing = false;
            FlxTween.cancelTweensOf(camGame);
            FlxTween.tween(camGame, {angle: 0}, 1);
            defaultCamZoom -= 0.2;
        case 320:
            camZooming = false;
            forceNoCamZooming = true;
            FlxTween.tween(camHUD, {alpha: 0}, 2, {ease:FlxEase.cubeInOut});
            FlxTween.tween(camGame, {alpha: 0, zoom: defaultCamZoom + 0.3}, 2, {ease:FlxEase.cubeInOut});
    }
}

function shader(){
    if (FlxG.save.data.rainbow){
        camGame.addShader(rainbow);
        camHUD.addShader(rainbow);
    }
}

function byeshader(){
    if (FlxG.save.data.rainbow){
        camGame.removeShader(rainbow);
        camHUD.removeShader(rainbow);
    }
}

function onNoteHit(event) if (forceNoCamZooming) event.enableCamZooming = false;

function onCameraMove(e){
    if (camAngleThing){
        FlxTween.cancelTweensOf(camGame);
        FlxTween.tween(camGame, {angle: (curCameraTarget == 0 ? 4 : -4)}, 1);
    }
}