var bg:FlxSprite;
var char = null;

function create(){
    bg = new FlxSprite(-2200, -1300).loadGraphic(Paths.image('bgs/riddled/riddled'));
    insert(members.indexOf(dad)-1,bg);

    gf.scrollFactor.set(1, 1);

    char = strumLines.members[3].characters[0];
    char.x = 100;
    char.y = -450;
}

function beatHit(curBeat){
    switch(curBeat){
        case 192:
            FlxTween.tween(strumLines.members[2].characters[0], {x: -460}, 2, {ease: FlxEase.circOut});
        case 196:
            iconP2.setIcon(strumLines.members[2].characters[0].curCharacter);
            healthBar.createFilledBar(0xFF936F1B, 0xFF1D3FA0);
            healthBar.updateBar();
            iconP2.y += 15;
    }
}