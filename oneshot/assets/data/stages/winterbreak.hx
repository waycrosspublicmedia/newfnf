public var bfZoom:Float = 0.3;
public var dadZoom:Float = 0.7;

function postCreate() {
    for (i in [sunday, darnell, nene, dad])
		if (i != null)
        	i.scrollFactor.set(0.95, 0.95);

    camZooming = swapHealthBarIcons = swapNotes = true;
}

function onCameraMove(e)
	defaultCamZoom = curCameraTarget == 1 ? bfZoom : dadZoom;