public var swapHealthBarIcons:Bool = false;
public var swapNotes:Bool = false;

function onCountdown(e) {
	if (swapNotes && e.swagCounter == 2) {
		for (strum in cpu.members)
			FlxTween.tween(strum, {x: 736 + ((Note.swagWidth * cpu.strumScale) * cpu.members.indexOf(strum))}, 0.5, {ease: FlxEase.cubeOut});

		for (strum in player.members)
			FlxTween.tween(strum, {x: 96 + ((Note.swagWidth * player.strumScale) * player.members.indexOf(strum))}, 0.5, {ease: FlxEase.cubeOut});
	}
}

public function bump(intensity:Float, ?cam:FlxCamera)
	if (Options.camZoomOnBeat) {
		if (cam == null) {
			camGame.zoom += intensity/2;
			camHUD.zoom += intensity;
		} else cam.zoom += intensity;
	}

function onEvent(_) {
	if (_.event.name == 'Camera Bump')
		bump(Std.parseFloat(_.event.params[0]), switch(_.event.params[1]) {
			case 'Both': null;
			case 'camGame': camGame;
			case 'camHUD': camHUD;
		});
	
	if (_.event.name == 'Camera Properties') {
		camZoomingInterval = Std.parseFloat(_.event.params[0]);
		camZoomingStrength = Std.parseFloat(_.event.params[1]);
	}
}

function postCreate() {
	if (swapHealthBarIcons) {
		healthBar.flipX = true;
		iconP1.flipX = !iconP1.flipX;
		iconP2.flipX = !iconP2.flipX;
	}
}

function postUpdate(elapsed:Float) {
	if (startingSong) camGame.snapToTarget();
	
	if (swapHealthBarIcons) {
		iconP2.x = healthBar.x + (healthBar.width * (FlxMath.remapToRange(healthBar.percent, 0, 100, 0, 1)) - 26);
		iconP1.x = healthBar.x + (healthBar.width * (FlxMath.remapToRange(healthBar.percent, 0, 100, 0, 1))) - (iconP1.width - 26);
	}   

	for (strum in strumLines) {
		if (!strum.cpu) continue;
		for (i in 0...strum.members.length)
			if (strum.members[i].getAnim() == 'confirm' && (strum.members[i].lastHit + (strum == player ? Conductor.crochet / 4.5 : Conductor.crochet / 5.5) < Conductor.songPosition))
				strum.members[i].playAnim('static');
	}
}