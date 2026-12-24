public var camMoveAmount:Float = 25;

function postUpdate(elapsed:Float) {
    if (strumLines.members != null && 
        curCameraTarget >= 0 && 
        curCameraTarget < strumLines.members.length && 
        strumLines.members[curCameraTarget] != null && 
        strumLines.members[curCameraTarget].characters != null && 
        strumLines.members[curCameraTarget].characters.length > 0) 
    {
        var animName = strumLines.members[curCameraTarget].characters[0].getAnimName();
        if (animName.indexOf("singLEFT") != -1) {
            camFollow.x -= camMoveAmount;
        } else if (animName.indexOf("singRIGHT") != -1) {
            camFollow.x += camMoveAmount;
        } else if (animName.indexOf("singUP") != -1) {
            camFollow.y -= camMoveAmount;
        } else if (animName.indexOf("singDOWN") != -1) {
            camFollow.y += camMoveAmount;
        }
    }
}