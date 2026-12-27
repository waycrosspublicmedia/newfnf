function stepHit()
	switch(curStep) {
		case 128, 512: camZoomingInterval = 1;
		case 384: camZoomingInterval = 4;
		case 387, 390, 403, 406, 419, 422, 435, 438, 451, 454, 466, 470, 483, 486, 499, 502: bump(0.03);
		case 632:
			camZoomingInterval = 2;
			bfZoom = 0.7;
		case 640:
			bump(0.06);
			camZoomingInterval = 4;
			bfZoom = 0.6;
		case 760: dadZoom = 1.4;
		case 768:
			dadZoom = 1.3;
			camZoomingInterval = 1;
		case 896:
			bfZoom = 0.7;
			dadZoom = 1.4;
		case 1024:
			bfZoom = 0.6;
			dadZoom = 1.3;
			camZoomingInterval = 4;
		case 1040:
			for (sl in strumLines.members)
				for (strum in sl.members)
					FlxTween.tween(strum, {alpha: 0}, 1, {ease: FlxEase.cubeIn});
		case 1056: camHUD.fade(0xFF000000, 1);
	}