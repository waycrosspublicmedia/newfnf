var opponentStrumPos:Array<FlxPoint> = [];
var shakeAmount = [0, 0, 0, 0];
var shakeTimer = [0, 0, 0, 0];
var maxShakeAmount = 15;
var maxShakeTime = 0.5;

function postCreate() {
    for (i in 0...cpuStrums.members.length) {
        opponentStrumPos.push(FlxPoint.get(cpuStrums.members[i].x, cpuStrums.members[i].y));
        shakeTimer[i] = maxShakeTime;
        shakeAmount[i] = maxShakeAmount;
    }
}

function onNoteHit(e) {
    if (e.note.strumLine == playerStrums) return;
    shakeTimer[e.direction] = maxShakeTime;
}

function postUpdate(elapsed:Float) {
    for (i in 0...cpuStrums.members.length) {
        if (shakeTimer[i] > 0) {
            if (shakeTimer[i] > 0.25) shakeTimer[i] -= elapsed;

            var shake = FlxMath.lerp(shakeAmount[i], 0, FlxEase.quadOut(1 - (shakeTimer[i] / maxShakeTime)));
            cpuStrums.members[i].setPosition(opponentStrumPos[i].x + FlxG.random.float(-shake, shake), opponentStrumPos[i].y + FlxG.random.float(-shake, shake));
        } else {
            if (cpuStrums.members[i].x != opponentStrumPos[i].x || cpuStrums.members[i].y != opponentStrumPos[i].y) {
                cpuStrums.members[i].setPosition(opponentStrumPos[i].x, opponentStrumPos[i].y);
            }
        }
    }
}