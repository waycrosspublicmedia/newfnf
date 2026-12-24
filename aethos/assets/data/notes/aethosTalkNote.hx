function onNoteHit(e) {
	if (e.noteType == "aethosTalkNote") {
        e.animCancelled = true;
        
        if (e.note.strumLine == playerStrums) {
            boyfriend.playAnim("talk", true);
        } else {
            FlxG.camera.shake(0.0015, 0.1);
            dad.playAnim("talk", true);
        }
    }
}