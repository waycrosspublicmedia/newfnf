public var forceOnStart:Bool = true;

function postCreate() {
    if (forceOnStart){
        for (a in strumLines.members[curCameraTarget].characters){
            var well = a.getCameraPosition();
            camFollow.setPosition(well.x, well.y);
            FlxG.camera.snapToTarget();
        }
    }
}