var movedNotes = [];

function onNoteCreation(event:NoteCreationEvent) {
	if (event.strumLineID == 2) { // gf strumline
		event.note.noteTypeID = 420;
		movedNotes.push(event.note);
	}
}

function postCreate() {
	for (i in movedNotes) {
		i.strumLine.notes.remove(i, true);
		playerStrums.notes.add(i);
	}
	playerStrums.notes.sortNotes();
	camZooming = swapHealthBarIcons = true;
}

function onNoteHit(event:NoteHitEvent) {
	if (event.note.noteTypeID == 420)
		event.character = gf;
}

function onPlayerMiss(event:NoteHitEvent) {
	if (event.note.noteTypeID == 420)
		event.character = gf;
}