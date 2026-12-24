importScript('data/scripts/HandyDandy');
var lasagnaYOffset:Float = 15;

function postUpdate(elapsed) {
	if (!FlxG.save.data.useOldNotes && !FlxG.save.data.pussyMode) {
		for (strumLine in strumLines) {
			strumLine.notes.forEachAlive(function(note) {
				if (note.noteType == "lasagNote")
					note.y += lasagnaYOffset;
			});
		}
	}
}

function onPlayerHit(event) {
	if (event.noteType == "lasagNote" && !FlxG.save.data.pussyMode) {
		makeLasagna(false);

		health -= 0.25;
		event.animCancelled = true;
		misses += 1;

		FlxG.sound.play(Paths.sound('lasagnasplat'));
	}
}

function onSongStart() {
	if (!FlxG.save.data.pussyMode)
		makeLasagna(true);
}

function makeLasagna(preload:Bool) {
	var lasag:FunkinSprite = new FunkinSprite(FlxG.random.int(-500, 300), FlxG.random.int(500, -300));
	lasag.loadSprite(Paths.image('game/lasagna'));
	lasag.animateAtlas.anim.addBySymbol('idle', 'splort', 24, false);
	lasag.playAnim('idle');
	lasag.scale.set(0.5, 0.5);
	lasag.updateHitbox();
	lasag.cameras = [camHUD];
	add(lasag);

	FlxTween.tween(lasag, {y: lasag.y + 60, alpha: 0}, 1.5, {
		ease: FlxEase.cubeIn,
		onComplete: function(twn:FlxTween) {
			lasag.visible = false;
			lasag.destroy();
			remove(lasag, true);
		}
	});
	if (preload)
		lasag.visible = false;
}

function onNoteCreation(event) {
	if (event.noteType == 'lasagNote') {
		if (FlxG.save.data.useOldNotes)
			event.noteSprite = 'game/notes/lasagNoteOld';
		else if (FlxG.save.data.pussyMode) {
			event.note.strumTime -= 999999;
			event.note.exists = event.note.active = event.note.visible = false;
		}
	}
}

function onPlayerMiss(event) {
	if (event.noteType == "lasagNote") {
		event.animCancelled = true;
		event.cancel(true);
		event.cancelResetCombo();
		var note:Note = event.note;
		remove(note);
		note.destroy();
	}
}
