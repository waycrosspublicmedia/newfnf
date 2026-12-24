function onNoteHit(e){
    if (e.noteType == "knux"){
        e.cancelAnim();
        strumLines.members[0].characters[2].playSingAnim(e.direction, e.animSuffix, null, true);
    }
}