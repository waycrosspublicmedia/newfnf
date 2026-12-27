var zoomOffsetTween:FlxTween;

function onEvent(event) {
    if (event.event.name != "Camera Movement") return;
    var params = event.event.params;
    var offset:Float = params[7] == null ? 0 : params[7];
    if (zoomOffsetTween != null) zoomOffsetTween.cancel();

    var snapZoom = params[1] == false;
    var ease = params[3];

    if (snapZoom || ease == null || ease == "CLASSIC") {
        cameraMovementZoomOffset = offset;
        cameraMovementZoomSnap = snapZoom;
    } else {
        var steps = params[2];
        var direction = params[4];
        cameraMovementZoomSnap = false;
        zoomOffsetTween = FlxTween.num(cameraMovementZoomOffset, offset,
            Conductor.stepCrochet * 0.001 * (steps == null ? 4 : steps), {
                ease: CoolUtil.flxeaseFromString(ease, direction == null ? "In" : direction)
            }, function(value) {
                cameraMovementZoomOffset = value;
            });
    }
}

function destroy() {
    if (zoomOffsetTween != null) zoomOffsetTween.cancel();
}
