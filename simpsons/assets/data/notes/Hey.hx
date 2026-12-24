function onNoteHit(e){
    if (e.noteType == "Hey"){
        e.cancelAnim();
        for(i in e.characters) i.playAnim("hey");
    }
}