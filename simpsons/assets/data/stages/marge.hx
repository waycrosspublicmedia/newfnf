function create()
    lamplight.blend = windowlight.blend = 0;

var lastFocused:Int = null;
function onCameraMove(e){
    if(lastFocused != (lastFocused = curCameraTarget)){
        //defaultCamZoom = (curCameraTarget == 0) ? 0.6 : 0.85;
    }
}

function onSongStart() camZooming = true;