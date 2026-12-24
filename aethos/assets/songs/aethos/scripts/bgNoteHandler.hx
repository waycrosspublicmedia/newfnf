var scaryNote:Bool = false;

function onNoteHit(e) {
    if (e.note.strumLine == strumLines.members[0] && !e.note.isSustainNote && scaryNote) {
        scaryNotes(e.direction);
	}
}

function scaryNotes(curNote:Int) {
	var bgNote = new FlxSprite(FlxG.random.int(0, 4000), FlxG.random.int(0, 1500));
	bgNote.frames = Paths.getSparrowAtlas('game/notes/aethosArrows');

	var scaleVal = FlxG.random.float(1.75, 2.5);
	bgNote.scale.set(scaleVal, scaleVal);
	bgNote.scrollFactor.set(scaleVal - 1.3, scaleVal - 1.3);

	var animName = ['purple0', 'blue0', 'green0', 'red0'][curNote % 4] + "000";
	bgNote.animation.addByPrefix('dir', animName, 1, false);
	bgNote.animation.play('dir');
	bgNote.angle = FlxG.random.int(-90, 180);

	FlxTween.tween(bgNote, {alpha: 0, y: bgNote.y + 300}, 1.25, {ease: FlxEase.expoOut, onComplete: function() {
		bgNote.destroy();
	}});

	insert(members.indexOf(strumLines.members[0].characters[2]) - 1, bgNote);
}

function beatHit(beat:Int) {
	if (beat == 828) scaryNote = true;
}