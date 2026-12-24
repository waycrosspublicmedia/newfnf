function onNoteHit(e) {
    if (e.note.strumLine != playerStrums) {
        if (e.noteType == "wiggleNote") {
            if (!daWiggle) daWiggle = true;
        } else {
            if (daWiggle) daWiggle = false;
        }
    }
}