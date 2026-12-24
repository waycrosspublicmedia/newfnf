var holding:Bool = false;

function onInputUpdate(event:InputSystemEvent) {
    if(web.InputProfiles.alternate())return;
    if(boyfriend.lastAnimContext == "SING" && event.pressed.contains(true)) {
        holding = true;
        boyfriend.danceOnBeat = false;
    }
    else if(holding) {
        holding = false;
        boyfriend.danceOnBeat = true;
        boyfriend.tryDance();
    }
}