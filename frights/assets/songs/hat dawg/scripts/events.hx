if (PlayState.difficulty != 'hard') disableScript();

function postCreate() {
    insert(members.indexOf(gf) +1, fatass = new FunkinSprite(1230, 200, Paths.image('stages/hat dawg/FatRobloxian')));
    fatass.addAnim('left', 'FatRobloxianLookLeft', 24);
    fatass.addAnim('right', 'FatRobloxianLookRight', 24);
    fatass.addAnim('line', 'FatRobloxianVoiceline', 24);
    fatass.visible = false;
}

function stepHit(curStep:Int) {
    switch (curStep) {
        case 176, 400:
            for (i => door in [stage.getSprite('doorleft'), stage.getSprite('doorright')]) 
                FlxTween.tween(door, {'scale.x': 1}, 2, {ease: FlxEase.cubeInOut, onComplete: i == 0 ? function(_) fatass.visible = !(gf.visible = !gf.visible) : null});
        case 240, 464:
            for (i => door in [stage.getSprite('doorleft'), stage.getSprite('doorright')]) 
                FlxTween.tween(door, {'scale.x': 0.01}, 2, {ease: FlxEase.cubeOut});
        case 372:
            fatass.playAnim('line');
        case 806:
            crazy.visible = !(dad.visible = !dad.visible);
            crazy.playAnim('grr', true);
        case 814:
            crazy.visible = !(dad.visible = !dad.visible);
    }
}

function onEvent(e:Event)
    if (e.event.name == 'Camera Movement')
        fatass.playAnim(e.event.params[0] ? 'right' : 'left', true);