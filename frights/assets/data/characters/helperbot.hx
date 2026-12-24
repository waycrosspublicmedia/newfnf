var alt:Bool = false;
var lightning;

function postCreate() {
    lightning = new Character(x, y , 'electricity', false);
    lightning.scale.set(scale.x, scale.y);
    lightning.updateHitbox();
    lightning.blend = 0;
    PlayState.instance.add(lightning);
    
    new FlxTimer().start(0.01, function(_) {
        PlayState.instance.strumLines.members[0].characters.insert(0, lightning);
        lightning.setPosition(x - 75, y - 25);
    });
}

function onEvent(e:Event)
    if (e.event.name == 'Alt Animation Toggle' && e.event.params[2] == 0)
        alt = e.event.params[0];

function onNoteHit(e) {
    if (alt && e.note.strumLine.opponentSide) {
        e.preventDeletion();
        e.preventStrumGlow();
    }
}

function update() {
    lightning.offset.x = FlxG.random.float(-2, 2);
    lightning.offset.y = FlxG.random.float(-2, 2);
    lightning.alpha = FlxG.random.float(0.85, 1);

    lightning.visible = alt;
}