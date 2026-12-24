function onNoteHit(e){
    if (e.noteType == "GF Note"){
        e.cancelAnim();
        gf.playSingAnim(e.direction, e.animSuffix);
    }
}