var listColor = [[0, -0.2, 0.2],
                 [0.68, -0.25, 0.2],
                 [0.85, -0.5, -0.25],
                 [0.3, -0.2, 0],
                 [0.75, -0.5, -0.25],
                 [0.15, -0.1, 0],
                 [0, -1, -0.5],
                ];

var beatDivision = [48, 24, 16, 12, 8, 6, 1];

var colorableType = [0]; //PUT YOUR NOTE TYPE ID HERE

var color = 6;

function onNoteCreation(event) {
    if (FlxG.save.data.noteQuantization) {
        var strumTime:Float = event.note.strumTime;
        var newTime:Float = strumTime;
        var currentBPM:Float = Conductor.bpm;

        for (change in Conductor.bpmChangeMap) {
            if (strumTime > change.songTime) {
                currentBPM = change.bpm;
                newTime = strumTime - change.songTime;
            }
        }

        var beatRow:Int = Math.round((newTime * 48) / (60000 / currentBPM));
        
        for (row in 0...beatDivision.length) {
            if (beatRow % beatDivision[row] == 0) {
                color = row;
                break;
            };
        };

        if (colorableType.contains(event.noteTypeID)) {
            event.note.shader = new CustomShader("ColorSwap");
            event.note.shader.uHsv = [listColor[color][0], listColor[color][1], listColor[color][2]];
            if (event.note.isSustainNote) event.note.shader.uHsv = event.note.prevNote.shader.uHsv;
        }
    }
}

function onNoteHit(e) {
    if (FlxG.save.data.noteQuantization) 
        if (e.note.shader != null) e.note.__strum.shader = e.note.shader;
}

function update(e) {
    if (FlxG.save.data.noteQuantization) {
        for (strumLine in strumLines.members) {
            for (i in 0...4) {
                var strum = strumLine.members[i];
                if (strum.animation.name != "confirm") strum.shader?.uHsv = [0, 0, 0];
            }
        }
    }
}