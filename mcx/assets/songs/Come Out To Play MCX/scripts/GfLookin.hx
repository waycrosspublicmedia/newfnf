var lastFocused:Int = null;

function onCameraMove(_){
    if(lastFocused != (lastFocused = curCameraTarget)){
        gf.playAnim((curCameraTarget == 1) ? 'Switchy' : 'Switchy-Alt', 'SING');
        gf.idleSuffix = (curCameraTarget == 1) ? '-Alt' : '';
    }
}