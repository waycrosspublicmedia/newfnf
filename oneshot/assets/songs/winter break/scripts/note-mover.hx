var movedNotes = [];

function onNoteCreation(event:NoteCreationEvent) {
	if ([2,3,4].contains(event.strumLineID)) {
		event.note.noteTypeID = event.strumLineID;
		movedNotes.push(event.note);
	}
}

function postCreate() {
	for (i in movedNotes) {
		i.strumLine.notes.remove(i, true);
		cpuStrums.notes.add(i);
	}
	cpuStrums.notes.sortNotes();
}

function onNoteHit(event:NoteHitEvent) {
	if (event.player) return;
	
	if ([2,3,4].contains(event.note.noteTypeID))
		event.character = [sunday,darnell,nene][event.note.noteTypeID-2];
}