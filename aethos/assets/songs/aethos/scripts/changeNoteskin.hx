function create() {
    for (i in 0...strumLines.members.length) {
        strumLines.members[i].onNoteUpdate.add(onNoteUpdate);
    }
}

function postCreate() {
    graphicCache.cache(Paths.image('game/notes/aethosArrows'));
    graphicCache.cache(Paths.image('game/splashes/blood'));
}

function beatHit(beat:Int) {
    if (beat == 416) {
        for (i in 0...3) {
            for (strumLine in strumLines.members[i]) updateStrumSkin(strumLine, 'game/notes/aethosArrows');
            for (strumLine in strumLines.members[i].notes) updateNoteSkin(strumLine, 'game/notes/aethosArrows');
        }
        changeSplash = true;
    }
}

var directions:Array<String> = ["left", "down", "up", "right"];
var colors:Array<String> = ["purple", "blue", "green", "red"];

function updateStrumSkin(strum:Strum, newSkin:String) {
    strum.frames = Paths.getSparrowAtlas(newSkin);

    strum.animation.addByPrefix("static", 'arrow${directions[strum.ID].toUpperCase()}');
    strum.animation.addByPrefix("pressed", '${directions[strum.ID]} press', 24, false);
    strum.animation.addByPrefix("confirm", '${directions[strum.ID]} confirm', 24, false);

    strum.animation.play('static');
    strum.updateHitbox();
}

function updateNoteSkin(note:Note, newSkin:String){
    var noteAnim:String = note.animation.name;
    note.frames = Paths.getSparrowAtlas(newSkin);

    var color:String = ["purple", "blue", "green", "red"][note.strumID % 4];

    note.animation.addByPrefix(noteAnim, switch(noteAnim){
        case 'scroll': '${color}0';
        case 'hold': '${color} hold piece';
        case 'holdend': '${(color == "purple" ? 'pruple end hold' : '${color} hold end')}0';
    });

    note.animation.play(noteAnim);
    note.updateHitbox();
}

var changeSplash:Bool = false;

function onNoteUpdate(e) {
    if (!changeSplash) return;

    if (e.note.splash != "aethosSplash") e.note.splash = "aethosSplash";
}