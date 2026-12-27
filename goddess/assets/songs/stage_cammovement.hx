import flixel.math.FlxBasePoint;
import flixel.addons.util.FlxSimplex;

static var camMoveOffset:Float;
static var camAngleOffset:Float;
static var camFollowChars:Bool;
static var camAngleChars:Bool;

public var cameraRecoil:Bool = true;
public var baseAngle:Float = 0;
var lastBaseAngle:Float = 0;

var movement = new FlxBasePoint();
var movementTween:FlxTween;
var targetX:Float = 0;
var targetY:Float = 0;
var tilt = {angle: 0.0};
var angleTween:FlxTween;
var lastFrame:Int = -1;
var heldPose:Bool = false;
var lastCameraTarget:Int = -1;

var shakeAmount:Float = 0;
var shakeSpeed:Float = 0;
var shakeX:Float = 0;
var shakeY:Float = 0;
var shakeAngle:Float = 0;

function create(){
    camMoveOffset = 60;
    camAngleOffset = .4;
    camFollowChars = true;
    camAngleChars = true;
}

function postCreate() {
    var cameraStart = strumLines.members[curCameraTarget].characters[0].getCameraPosition();
    cameraStart.y -= 100;
    FlxG.camera.focusOn(cameraStart);
}

function resetMovement() {
    if (movementTween != null) movementTween.cancel();
    if (angleTween != null) angleTween.cancel();
    movementTween = null;
    angleTween = null;
    movement.set(0, 0);
    targetX = targetY = 0;
    tilt.angle = 0;
    lastFrame = -1;
    heldPose = false;
}

static function shake(trauma:Float = 0.3, speed:Float = 0.02) {
    shakeAmount = trauma;
    shakeSpeed = speed;
    shakeX = FlxG.random.float(-100, 100);
    shakeY = FlxG.random.float(-100, 100);
    shakeAngle = FlxG.random.float(-100, 100);
}

function updateShake(elapsed:Float) {
    if (shakeAmount <= 0) return;

    shakeAmount = FlxMath.bound(shakeAmount - (shakeSpeed * elapsed), 0, 1);
    var strength = shakeAmount * shakeAmount;
    camGame.angle += 1.5 * strength * FlxSimplex.simplex(shakeAmount * 25.5, shakeAmount * 25.5 + shakeAngle);
    camGame.scroll.x += 50 * strength * FlxSimplex.simplex(shakeAmount * 100 + shakeX, 10);
    camGame.scroll.y += 50 * strength * FlxSimplex.simplex(10, shakeAmount * 100 + shakeY);
}

function onCameraMove(camMoveEvent) {
    if (!camFollowChars) return;
    var focusChanged = lastCameraTarget != curCameraTarget;
    lastCameraTarget = curCameraTarget;

    var x:Float = 0;
    var y:Float = 0;
    var roll:Float = 0;
    var frame:Int = -1;
    var finished:Bool = false;
    var line = camMoveEvent.strumLine;
    if (line != null && line.characters[0] != null) {
        var animation = line.characters[0].animation;
        if (animation.curAnim != null) {
            frame = animation.curAnim.curFrame;
            finished = animation.curAnim.finished;
        }
        switch (animation.name) {
            case "singLEFT" + line.animSuffix: x = -camMoveOffset; roll = -camAngleOffset;
            case "singDOWN" + line.animSuffix: y = camMoveOffset;
            case "singUP" + line.animSuffix: y = -camMoveOffset;
            case "singRIGHT" + line.animSuffix: x = camMoveOffset; roll = camAngleOffset;
        }
    }

    var singing = x != 0 || y != 0;
    var changed = focusChanged || x != targetX || y != targetY;
    var restarted = singing && !changed && frame >= 0 && frame < lastFrame;
    lastFrame = frame;

    if (changed || restarted) {
        if (movementTween != null) movementTween.cancel();
        targetX = x;
        targetY = y;

        if (restarted) {
            movementTween = FlxTween.tween(movement, {x: x * 0.75, y: y * 0.75}, 0.1, {
                ease: FlxEase.quadOut,
                onComplete: function(_) {
                    movementTween = FlxTween.tween(movement, {x: x, y: y}, 0.15, {ease: FlxEase.quadOut});
                }
            });
        } else {
            var duration = singing && cameraRecoil ? 0.14 : 0.2;
            var ease = FlxEase.sineInOut;
            if (singing && !cameraRecoil) ease = FlxEase.backOut;
            if (!singing && heldPose) ease = FlxEase.quadOut;
            movementTween = FlxTween.tween(movement, {x: x, y: y}, duration, {ease: ease});
        }
        heldPose = false;

        if (camAngleChars && changed) {
            if (angleTween != null) angleTween.cancel();
            angleTween = FlxTween.tween(tilt, {angle: roll}, 0.22, {ease: FlxEase.quadOut});
        }
    }

    if (singing && finished && !heldPose) {
        heldPose = true;
        if (movementTween != null) movementTween.cancel();
        if (angleTween != null) angleTween.cancel();
        movementTween = FlxTween.tween(movement, {x: x, y: y}, 0.14, {
            ease: FlxEase.sineInOut,
            onComplete: function(_) {
                movementTween = FlxTween.tween(movement, {x: 0, y: 0}, 1.3,
                    {startDelay: 0.71, ease: FlxEase.backOut});
            }
        });
        if (camAngleChars)
            angleTween = FlxTween.tween(tilt, {angle: 0}, 1.3,
                {startDelay: 0.85, ease: FlxEase.backOut});
    }

    camMoveEvent.position.x += FlxMath.bound(movement.x, -camMoveOffset, camMoveOffset);
    camMoveEvent.position.y += FlxMath.bound(movement.y, -camMoveOffset, camMoveOffset);
}

function update(elapsed:Float) {
    if (!camFollowChars && movementTween != null) resetMovement();
    if (camAngleChars) {
        camGame.angle -= lastBaseAngle;
        lastBaseAngle = baseAngle + FlxMath.bound(tilt.angle, -camAngleOffset, camAngleOffset);
        camGame.angle += lastBaseAngle;
    } else {
        if (angleTween != null) angleTween.cancel();
        angleTween = null;
        tilt.angle = lastBaseAngle = 0;
    }
    updateShake(elapsed);
}

function destroy(){
    resetMovement();
}
