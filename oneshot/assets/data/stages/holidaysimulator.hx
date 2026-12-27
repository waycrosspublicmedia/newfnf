public var bfZoom:Float = 0.6;
public var dadZoom:Float = 1.3;

function postCreate() {
    blend1.blend = 0;
    blend1.alpha = 0.2;
    blend2.blend = 9;

    camZooming = swapHealthBarIcons = swapNotes = true;
}

function postUpdate() {
    defaultCamZoom = curCameraTarget == 1 ? bfZoom : dadZoom;
}