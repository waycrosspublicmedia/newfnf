function postCreate()
	camGame.fade(0xFF000000, 0.001);

function stepHit()
	switch(curStep) {
		case 16:
			bump(-0.06);
			camGame.fade(0xFF000000, 0.5, true);
			camZoomingInterval = 1;
			camZoomingStrength = 1.25;
		case 1032: bfZoom = 0.7;
		case 1040:
			bump(0.03);
			bfZoom = 0.6;
			camZoomingStrength = 0;
		case 1048: camGame.fade(0xFF000000, 1);
	}