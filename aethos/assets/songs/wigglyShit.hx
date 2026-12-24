import funkin.backend.shaders.WiggleEffect;
import openfl.filters.ShaderFilter;

var wiggleEffect:WiggleEffect = new WiggleEffect();
var camSustains:HudCamera = new HudCamera();

static var daWiggle:Bool = false;

function create() {
    wiggleEffect.waveFrequency = 9.42;
    wiggleEffect.waveSpeed = 10;
    wiggleEffect.waveAmplitude = 0;

    camSustains.bgColor = 0;
    camSustains.downscroll = camHUD.downscroll;
    camSustains.setFilters([new ShaderFilter(wiggleEffect.shader)]);

    FlxG.cameras.add(camSustains, false);
}

function onNoteCreation(event) {
    var note = event.note;
    
    if (note.strumLine == strumLines.members[0] && note.isSustainNote) {
        note.cameras = [camSustains];
    }
}

function stepHit(curStep:Int) {
    if (daWiggle) {
        wiggleEffect.waveAmplitude = FlxMath.lerp(wiggleEffect.waveAmplitude, 0.006, 0.5);
    } else {
        wiggleEffect.waveAmplitude = 0.0;
    }
}

function postUpdate(elapsed:Float) {
    camSustains.scroll.set(camHUD.scroll.x, camHUD.scroll.y);
    if (camSustains.zoom != camHUD.zoom) camSustains.zoom = camHUD.zoom;
    if (camSustains.alpha != camHUD.alpha) camSustains.alpha = camHUD.alpha;

    wiggleEffect.shader.uTime.value = [Conductor.songPosition / 1000];
    // Web perf: zero amplitude samples the unmodified sustain camera.
    Reflect.setField(wiggleEffect.shader, "__webIdentity", wiggleEffect.waveAmplitude == 0);

    if (PlayState.SONG.meta.displayName.toLowerCase() == "aethos") camSustains.shake(0.003, 0.1);
}