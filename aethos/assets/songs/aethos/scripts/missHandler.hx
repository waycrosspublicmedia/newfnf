var missSound1:FlxSound = new FlxSound();
var missSound2:FlxSound = new FlxSound();
var missSound3:FlxSound = new FlxSound();

function postCreate() {
    missSound1 = FlxG.sound.load(Paths.sound('aethos/misses/missnote1'));
    missSound2 = FlxG.sound.load(Paths.sound('aethos/misses/missnote2'));
    missSound3 = FlxG.sound.load(Paths.sound('aethos/misses/missnote3'));
}

function onPlayerMiss(e) {
    for (char in strumLines.members[1].characters) {
        if (char.alpha > 0.01) {
            FlxTween.cancelTweensOf(char);
            FlxTween.color(char, 0.7, FlxColor.BLUE, FlxColor.WHITE);
        }
    }

    if (e.note.isSustainNote) return;
    [missSound1, missSound2, missSound3][FlxG.random.int(0, 2)].play();
}