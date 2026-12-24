function onNoteHit(e){
    if (e.noteType == "egg"){
        e.cancelAnim();
        strumLines.members[0].characters[3].playSingAnim(e.direction, e.animSuffix, null, true);
    }
}