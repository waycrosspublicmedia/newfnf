// TODO: FIX THE DOUBLE NOTES BUGGIN TF OUT 🥹
// TODO: IMPLEMENT GF HOLD SHIT
// TODO: AUTOMATE THE DAD/BF/GF SHIT SO VARIABLES ARE UNDER AN ARRAY OR SMTH FOR EVERY MEMBER IN STRUMLINES

public var holdShitEnabled = true; // This is self explanatory.

// set these to the first and last frame of the loop anims (leave blank if no loop)
public var dadHoldFrame:Array<Int> = [];
public var bfHoldFrame:Array<Int> = [];
public var gfHoldFrame:Array<Int> = [];

// The time it takes for the hold anims to end.
public var dadEndTime = 1.0;
public var bfEndTime = 1.0;
public var gfEndTime = 1.0;

function postCreate() {
    for (opponentChars in strumLines.members[0].characters) {
        initHoldFrame(opponentChars, 0);
    }
    for (bfChars in strumLines.members[1].characters) {
        initHoldFrame(bfChars, 1);
    }
    for (gfChars in strumLines.members[2].characters) {
        initHoldFrame(gfChars, 2);
    }
}

var holdTimesDad:Array<Float> = [];
var holdTimesBf:Array<Float> = [];
var holdTimesGf:Array<Float> = [];

function initHoldFrame(char:Character, id:Int) {
    switch(id) {
        case 0: holdTimesDad.push(char.holdTime);
        case 1: holdTimesBf.push(char.holdTime);
        case 2: holdTimesGf.push(char.holdTime);
    }
}

var curSustainLengthDad = 0;
var curSustainLengthBF = 0;
var curSustainLengthGF = 0;

var isAlt:Bool = false;
var isLooping:Bool = false;

function onNoteHit(e) {
    if (e.animSuffix == "-alt") isAlt = true;
    if (isLooping) e.animCancelled = true;

    if (e.note.strumLine != playerStrums) {
        curSustainLengthDad = getSLen(e.note, dadEndTime);
    } else {
        curSustainLengthBF = getSLen(e.note, bfEndTime);
    }
}

function getSLen(note:Note, endTime:Float) {
    var length = -Conductor.stepCrochet;
    var sustain = note.nextNote;

    while (sustain != null) {
        length += sustain.sustainLength * endTime;
        sustain = sustain.nextSustain;
    }

    return (length > 0) ? length : -1;
}

function postUpdate(elapsed:Float) {
    if (!holdShitEnabled) {
        for (i in 0...strumLines.members[0].characters.length) {
            if (strumLines.members[0].characters[i].holdTime != holdTimesDad[i]) {
                strumLines.members[0].characters[i].holdTime = holdTimesDad[i];
            }
        }
        for (i in 0...strumLines.members[1].characters.length) {
            if (strumLines.members[1].characters[i].holdTime != holdTimesBf[i]) {
                strumLines.members[1].characters[i].holdTime = holdTimesBf[i];
            }
        }
        for (i in 0...strumLines.members[2].characters.length) {
            if (strumLines.members[2].characters[i].holdTime != holdTimesGf[i]) {
                strumLines.members[2].characters[i].holdTime = holdTimesGf[i];
            }
        }
        return;
    }

    for (opponentChars in strumLines.members[0].characters) {
        holdShit(opponentChars, curSustainLengthDad, 0);
    }
    for (bfChars in strumLines.members[1].characters) {
        holdShit(bfChars, curSustainLengthBF, 1);
    }
    for (gfChars in strumLines.members[2].characters) {
        holdShit(gfChars, curSustainLengthGF, 2);
    }
}

function holdShit(char:Character, susLen:Float, id:Int) {
    if (char.holdTime != 100) {
        char.holdTime = 100;
        
        char.animation.onFinish.add(function(animName:String) {
            var loopSuffix = if (isAlt) "-alt-loop" else "-loop";

            for (animNames in ["singLEFT", "singDOWN", "singUP", "singRIGHT"]) {
                if (animName == animNames + loopSuffix) {
                    char.playAnim(char.animation.curAnim.name.substr(0, char.animation.curAnim.name.length - 5), true);

                    var curHoldEndFrame = switch (id) {
                        case 0: dadHoldFrame[1];
                        case 1: bfHoldFrame[1];
                        case 2: gfHoldFrame[1];
                    };
                    char.animation.curAnim.curFrame = curHoldEndFrame;
                    break;
                } else {
                    if (animName != 'idle' && animName != 'idle-alt' && animName != 'deed' && animName != 'bite') {
                        if (char.animation.curAnim?.curFrame >= switch (id) {
                            case 0: dadHoldFrame[1];
                            case 1: bfHoldFrame[1];
                            case 2: gfHoldFrame[1];
                        }) {
                            char.playAnim(isAlt ? 'idle-alt' : 'idle', true);
                        }
                    }
                }
            }
        });
    }

    var anim = char.animation.curAnim;
    if (anim?.name == "idle" || anim?.name == "idle-alt" || anim?.name == "deed" || anim?.name == "bite") return;

    var curHoldFrame = switch (id) {
        case 0: dadHoldFrame[0];
        case 1: bfHoldFrame[0];
        case 2: gfHoldFrame[0];
    };
    var curHoldEndFrame = switch (id) {
        case 0: dadHoldFrame[1];
        case 1: bfHoldFrame[1];
        case 2: gfHoldFrame[1];
    };

    if (curHoldFrame == null || curHoldEndFrame == null) return;

    if (susLen > 0 && anim?.curFrame >= curHoldEndFrame) {
        if (isLooping) return;
        isLooping = true;

        for (animNames in ["singLEFT", "singDOWN", "singUP", "singRIGHT"]) {
            var loopSuffix = if (isAlt) "-alt-loop" else "-loop";
            
            if (anim?.name != anim?.name + loopSuffix) {
                char.playAnim(anim.name + loopSuffix, true);
                anim?.looped = true;
            }
        }
    } else {
        if (susLen >= 0) return;
        anim?.looped = isLooping = false;

        if (anim?.name?.indexOf('loop') != -1 && anim?.name?.indexOf('loop') != null) {
            if ((anim?.curFrame < curHoldFrame) && (anim.name != 'idle' && anim.name != 'idle-alt' && anim.name != 'deed' && anim.name != 'bite'))
                anim?.curFrame = curHoldEndFrame;
        }
    }
}