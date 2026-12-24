var glow;

function postCreate() {
    glow = new Character(x, y , 'horsemanglow', false);
    glow.scale.set(scale.x, scale.y);
    glow.updateHitbox();
    glow.blend = 0;
    PlayState.instance.add(glow);
    
    new FlxTimer().start(0.1, function(_) {
        PlayState.instance.strumLines.members[0].characters.insert(0, glow);
        glow.setPosition(x, y);
    });
}