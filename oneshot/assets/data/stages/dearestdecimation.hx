public var bfZoom:Float = 0.5;
public var dadZoom:Float = 0.8;

function postCreate()
	boyfriend.scrollFactor.set(1.25, 1);

function onCameraMove(e)
    defaultCamZoom = curCameraTarget == 1 ? bfZoom : dadZoom;