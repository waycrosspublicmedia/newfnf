if (PlayState.difficulty != 'hard')
    disableScript();

var cancelCam:Bool = true;
var black:FunkinSprite = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);

function postCreate(){
    black.camera = camHUD;
    insert(0, black);

    forceOnStart = false;
    camGame.angle = -1;
    camFollow.setPosition(2300, -800);
    FlxG.camera.snapToTarget();
    camGame.zoom = defaultCamZoom = 1;
}

function onSongStart(){
    FlxTween.num(1, 0.5, (Conductor.crochet / 1000) * 8, {ease: FlxEase.quintOut, onUpdate: (t)->{ defaultCamZoom = t.value; }});
    FlxTween.tween(black, {alpha: 0}, (Conductor.crochet / 1000) * 8, {ease: FlxEase.quintOut});
    for (a in strumLines.members[0].characters){
        var well = a.getCameraPosition();
        FlxTween.tween(camFollow, {x: well.x, y: well.y}, (Conductor.crochet / 1000) * 8, {ease: FlxEase.quintOut, onComplete: function(){
            cancelCam = false;
        }});
    }
}

var tween:FlxTween;
function onEvent(e){
    if (e.event.name == 'Camera Movement'){
        tween?.cancel();
        tween = FlxTween.tween(camGame, {angle: (e.event.params[0] == 0) ? -1 : 1}, 2.3, {ease: FlxEase.quartOut});
    }
}

function onCameraMove(e){
    if (cancelCam) e.cancel();
}