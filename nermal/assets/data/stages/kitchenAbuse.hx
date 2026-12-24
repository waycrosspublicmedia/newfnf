

function postCreate() {
	potassets.addAnim('idle', 'pot0');
	potassets.addAnim('sludge', 'groundSludge');
	potassets.addAnim('fallen', 'potFallen');
	potassets.playAnim('idle');

	var lasag:FunkinSprite = new FunkinSprite(FlxG.random.int(-500, 300), FlxG.random.int(500, -300));
	lasag.loadSprite(Paths.image('game/lasagna'));

	var lasagWarn:FunkinSprite = new FunkinSprite(0,0,Paths.image('game/warning'));
	lasagWarn.loadSprite(Paths.image('game/warning'));

	door.addAnim('open', 'door', 24, false);
	door.playAnim('open');
	door.stopAnim();

	smoke.addAnim('idle', 'Smoke', 5);
	smoke.playAnim('idle', true);

	smoke.visible = false;
	fire.visible = false;
	fireblendMultiply.visible = false;
}

function beatHit(beat) {
    switch (beat) {
		case 462:
		potassets.playAnim('fallen');
		FlxTween.tween(potassets, {y: potassets.y + 10}, 0.5, {ease: FlxEase.bounceOut});
		case 464:
		smoke.visible = true;
		fire.visible = true;
		fireblendMultiply.visible = true;
	}
}


