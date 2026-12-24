function onNoteHit(e){
    if (e.noteType == "all"){
        e.cancelAnim();
        for (i in 1...4)
        {
            strumLines.members[0].characters[i].playSingAnim(e.direction, e.animSuffix, null, true);
        }
    }
}