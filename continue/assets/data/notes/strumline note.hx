function onNoteHit(e){
    if (e.noteType == "strumline note"){
        e.cancelAnim();
        strumLines.members[2].characters[0].playSingAnim(e.direction, e.animSuffix);
    }
}