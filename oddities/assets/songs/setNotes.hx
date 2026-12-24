var daStrumID:Int = 0;
var noteName:FunkinText = new FunkinText(145, 687, 0, 'notes', 15, false);

function create(){
    switch(PlayState.SONG.meta.displayName){
        case "a little bit of trolling":{
            noteName.text = 'Troll_Notes';
        }
        case 'riddled':{
            noteName.text = 'riddled_notes';
        }
        case 'MLG':{
            noteName.text = 'sanic_notes';
        }
        case 'ignition':{
            noteName.text = 'BFDIA_NOTES';
        }
        case 'Cola':{
            noteName.text = 'EW_Notez';
        }
    }
    trace(noteName.text, PlayState.SONG.meta.displayName);
}

function onNoteCreation(e) if (e.strumLineID == daStrumID) if (curSong != 'nyan') e.noteSprite = "notes/" + noteName.text;

function onStrumCreation(e) if (e.player == daStrumID) if (curSong != 'nyan') e.sprite = "notes/" + noteName.text;