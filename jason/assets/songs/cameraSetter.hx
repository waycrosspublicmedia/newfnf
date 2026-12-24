function postCreate() {
    
    FlxG.camera.zoom = defaultCamZoom;
    
    if (dad != null) {
        var camPos = dad.getCameraPosition();
        camFollow.setPosition(camPos.x, camPos.y);
    }

    FlxG.camera.focusOn(camFollow.getPosition());
    FlxG.camera.snapToTarget();
    
    FlxG.camera.update(0);
}