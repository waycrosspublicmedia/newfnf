// credits to lean and lunar from dustin, i'll leave their comments there
static var strumLineDadZoom:Float = 0;
static var strumLineBfZoom:Float = 0;
static var strumLineGfZoom:Float = 0;
public var camZoomMult:Float = 1; // i love being lazy (for change stage zoom specifically) -lean, me too -lunar
// hello lean i notice you dont work on dustin, come back twin :(
public var camZoomLerpMult:Float = 1;
public var cameraMovementZoomOffset:Float = 0;
public var cameraMovementZoomSnap:Bool = false;

static var lerpCamZoom:Bool = true;
public var forceDefaultCamZoom:Bool = false; //for songs that already have bf/dad cam zoom values

function create() {
    camZooming = false; lerpCamZoom = true; forceDefaultCamZoom = false; camZoomLerpMult = 1; camZoomMult = 1;
    cameraMovementZoomOffset = 0;
    cameraMovementZoomSnap = false;
    if (stage == null || stage.stageXML == null) return;

    strumLineDadZoom = stage.stageXML.exists("opponentZoom") ? Std.parseFloat(stage.stageXML.get("opponentZoom")) : -1;
    strumLineBfZoom = stage.stageXML.exists("playerZoom") ? Std.parseFloat(stage.stageXML.get("playerZoom")) : -1;
    strumLineGfZoom = stage.stageXML.exists("gfZoom") ? Std.parseFloat(stage.stageXML.get("gfZoom")) : -1;
}

function update(elapsed:Bool) {
    camZooming = false;
    if (lerpCamZoom) {
        var stageZoom:Float = forceDefaultCamZoom ? defaultCamZoom : switch (curCameraTarget) {
            case 0: strumLineDadZoom;
            case 1: strumLineBfZoom;
            case 2: strumLineGfZoom;
            case 3: strumLineDadZoom;
            case 4: strumLineBfZoom;
            case 5: strumLineGfZoom;
            default: defaultCamZoom;
        };

        var targetZoom:Float = (stageZoom == -1 ? defaultCamZoom : stageZoom) + cameraMovementZoomOffset;
        FlxG.camera.zoom = cameraMovementZoomSnap ? targetZoom : lerp(FlxG.camera.zoom, targetZoom, 0.05 * camZoomLerpMult);
        cameraMovementZoomSnap = false;
        camHUD.zoom = lerp(camHUD.zoom, defaultHudZoom * camZoomMult, 0.05);
    }
}

function beatHit(beat:Int) {
    // if (camZoomingInterval < 1) camZoomingInterval = 1;
    if (Options.camZoomOnBeat && lerpCamZoom && beat % camZoomingInterval == 0)
    {
        FlxG.camera.zoom += 0.015 * camZoomingStrength;
        camHUD.zoom += 0.03 * camZoomingStrength;
    }
}

function onNoteHit(_) _.enableCamZooming = false;
