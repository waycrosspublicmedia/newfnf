function onNoteHit(e){
    if (e.noteType == "tails"){
        e.cancelAnim();
        strumLines.members[0].characters[1].playSingAnim(e.direction, e.animSuffix, null, true);
    }
}