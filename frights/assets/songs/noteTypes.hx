

//wtv // coded like this so that its compatible with the sustain anims script
function onPlayerHit(e){
    var ogc = e.characters.copy();
    switch(e.note.noteType){
        case '': e.characters = [strumLines.members[1].characters[0]];
        case 'testNote': e.characters = [strumLines.members[2].characters[0]];
    }
    e.note.strumLine.characters = ogc;
}