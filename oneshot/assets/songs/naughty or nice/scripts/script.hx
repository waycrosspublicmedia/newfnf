function postCreate() swapNotes = true;

function stepHit()
	switch(curStep) {
		case 1: camZoomingInterval = 16;
		case 64, 136, 1104, 1176: camZoomingInterval = 1;
		case 96, 1032, 1136:
			dad.cameraOffset.y -= 100;
			defaultCamZoom = 0.55;
		case 112, 1152:
			dad.cameraOffset.y -= 100;
			defaultCamZoom = 0.65;
		case 124, 1160:
			dad.cameraOffset.y -= 100;
			defaultCamZoom = 0.75;
		case 128, 1168:
			dad.cameraOffset.y += 300;
			defaultCamZoom = 0.45;
			camZoomingInterval = 2;
		case 144: camZoomingStrength = 1.25;
		case 648: defaultCamZoom = 0.55;
		case 656:
			camZoomingStrength = 1;
			defaultCamZoom = 0.45;
		case 720: camZoomingStrength = 1.25;
		case 1040:
			defaultCamZoom = 0.45;
			dad.cameraOffset.y += 100;
			camZoomingStrength = 1;
			camZoomingInterval = 2;
		case 1184:
			camZoomingInterval = 8;
			for (sl in strumLines.members)
				for (strum in sl.members)
					FlxTween.tween(strum, {alpha: 0.001}, 0.5, {ease: FlxEase.cubeIn});
	}