var lastFocused:Int = null;

function onCameraMove(_){
    if(lastFocused != (lastFocused = curCameraTarget)){
        gf.playAnim((curCameraTarget == 0) ? 'Switchy' : 'Switchy-Alt', 'SING');
        gf.idleSuffix = (curCameraTarget == 0) ? '-Alt' : '';
    }
}