if (PlayState.difficulty != 'pico')
    disableScript();

function postCreate() {
    dad.animation.finishCallback = (a)->{
        switch(a){
            case 'death': dad.alpha = 0;
        }
    }
}

var cancelCam:Bool = false;

function beatHit(curBeat:Int) {
	switch(curBeat){
		case 80:
			cancelCam = true;
			FlxTween.tween(camFollow, {x: 700, y: 270}, 1, {ease: FlxEase.cubeInOut});
			for (a in [newHUDcam, camHUD]) FlxTween.tween(a, {alpha: 0}, 1, {ease: FlxEase.cubeIn});
		case 86:
			noobJump.visible = true;
			noobJump.playAnim('noobjump');
		case 92:
			for (a in [newHUDcam, camHUD]) FlxTween.tween(a, {alpha: 1}, (Conductor.crochet / 1000) * 4, {ease: FlxEase.cubeOut});
		case 96: cancelCam = false;
	}
}

function onCameraMove(e) if (cancelCam) e.cancel();