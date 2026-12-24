import flixel.math.FlxBasePoint;

var warp = game.createRuntimeShader("warp");
var glow = game.createRuntimeShader("bloomsigma");

var glowIntens = 0.7;
var camIntens = 0;

var ogPos = [
    "pene" => FlxBasePoint.get(0, 0),
];

function onCreatePost()
{
    warp.setFloat("distortion", 0.5);

    glow.setFloatArray("Size", [10, 8]);
    glow.setFloatArray("dim", [0.8, 0.7]);

    camHUD.setFilters([new ShaderFilter(glow)]);
    camGame.setFilters([new ShaderFilter(glow), new ShaderFilter(warp)]);

    camGame.snapToTarget();

    comboGroup.x += 800;
    comboGroup.camera = camGame;
    remove(comboGroup);
    addBehindBF(comboGroup);

    ogPos.set("bf", FlxBasePoint.get(boyfriend.x, boyfriend.y));
}

function onUpdatePost(elapsed)
{
    boyfriend.setPosition(FlxMath.lerp(ogPos.get("bf").x, boyfriend.x, Math.exp(-elapsed * 10)), FlxMath.lerp(ogPos.get("bf").y, boyfriend.y, Math.exp(-elapsed * 10)));

    glowIntens = FlxMath.lerp(glowIntens, 0.7, elapsed/2);
	glow.setFloatArray("dim", [glowIntens+.1, glowIntens]);
}

var ola = false;
function epicZoom2() {
	glowIntens = 0.3;
	FlxTween.cancelTweensOf(camGame);
	camGame.zoom = 0.4;
	defaultCamZoom = 0.4;
	FlxTween.tween(camGame, {zoom: 0.6}, 0.9, {ease: FlxEase.sineOut}, {onUpdate: function(value) {defaultCamZoom = FlxG.camera.zoom;}});
	FlxTween.num(1000, 200, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.expoOut}, (val:Float) -> {angleIntens = val;});
	FlxTween.num(2, 0.5, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.sineOut}, (val:Float) -> {warp.setFloat("distortion", val);});

    ola = !ola;

    camGame.fade(0xFF000000, (Conductor.stepCrochet / 1000) * 5, false, function() {camGame._fxFadeAlpha = 0;}, true);
}

var sigma = false;

function onBeatHit()
{
    if(sigma && curBeat % 1 == 0)
        epicZoom2();
}

function onStepHit()
{
    switch(curStep)
    {
        case 255:
            sigma = true;
        case 380:
            camHUD.fade(0xFF000000, (Conductor.stepCrochet / 1000) * 64);
    }
}

var coso = 80;

function goodNoteHit(note){ 
    if(note.isSustainNote)
        return;

    switch(note.noteData)
    {
        case 3:
            boyfriend.x += coso;
        case 1:
            boyfriend.y += coso / 2;
        case 2:
            boyfriend.y -= coso / 2;
        case 0:
            boyfriend.x -= coso;
    }
}