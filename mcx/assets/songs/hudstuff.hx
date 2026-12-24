var smoothHealth = {};

function postCreate(){
    smoothHealth = {"health": health};
    healthBar.setParent(smoothHealth, "health");
    
    healthBar.unbounded = true;
    doIconBop = false;
    iconP1.origin.set(0, iconP1.height / 2);
    iconP2.origin.set(iconP2.width, iconP2.height / 2);

    for (text in [accuracyTxt, missesTxt, scoreTxt])
    {
        text.font = Paths.font('NiseSegaSonic.TTF');
        text.size -= 4;
    }
}

public var camMoveAmount:Int = 10;

function postUpdate(e){
    smoothHealth.health = lerp(smoothHealth.health, health, 0.1);
    healthBar.update(0);

    iconP1.scale.set(lerp(iconP1.scale.x, 1, 0.15), lerp(iconP1.scale.y, 1, 0.15));
    iconP2.scale.set(lerp(iconP2.scale.x, 1, 0.15), lerp(iconP2.scale.y, 1, 0.15));
    switch(strumLines.members[curCameraTarget].characters[0].getAnimName()) {
        case "singLEFT":
            camFollow.x -= camMoveAmount;
        case "singDOWN":
            camFollow.y += camMoveAmount;
        case "singUP":
            camFollow.y -= camMoveAmount;
        case "singRIGHT":
            camFollow.x += camMoveAmount;
    }
}

function beatHit(curBeat){
    iconP1.scale.set(1.15,1.15);
    iconP2.scale.set(1.15,1.15);
}

function onNoteCreation(e)
    if ((e.strumLineID == 0 && dad.curCharacter == 'mcx') || (e.strumLineID == 1 && boyfriend.curCharacter == 'mcx'))
        e.noteSprite = "game/notes/NOTE_assets5";
function onStrumCreation(e)
    if ((e.player == 0 && dad.curCharacter == 'mcx') || (e.player == 1 && boyfriend.curCharacter == 'mcx'))
        e.sprite = "game/notes/NOTE_assets5";

function onPostNoteCreation(e)
{
    e.note.gapFix = 20;
}

function onPostCountdown(event){
    if (event.swagCounter < 4 && event.swagCounter > 0 && event.sprite != null){
        event.sprite.cameras = [camHUD];
        event.sprite.scale.x = 0.9;
        event.sprite.scale.y = 0.9;
        event.spriteTween.cancel();
        FlxTween.tween(event.sprite, {alpha: 0}, Conductor.crochet / 1000, {
            ease: FlxEase.cubeInOut,
            onComplete: function(twn:FlxTween)
            {
                remove(event.sprite, true);
            }
        });
    }
}