function onDadHit(e)
	if (health > 0.023)
		health -= 0.023 * 0.5;

function onSongStart() camZoomingStrength = 1.25;

function stepHit() {
	switch(curStep) {
		case 6, 22, 28, 38, 54, 60: bump(0.03);
		case 64:
			camZoomingStrength = 1.5;
			camZoomingInterval = 1;
			defaultCamZoom = 0.6;
		case 120, 248, 504, 1016:
			camZoomingInterval = 2;
			defualtCamZoom = 0.65;
		case 128, 256, 1024:
			camZoomingInterval = 1;
			defaultCamZoom = 0.55;
		case 376:
			camZoomingInterval = 2;
			defaultCamZoom = 0.7;
		case 384:
			camZoomingStrength = 1.25;
			camZoomingInterval = 1;
			defaultCamZoom = 0.55;
		case 512:
			camZoomingStrength = 1.5;
			camZoomingInterval = 1;
			defaultCamZoom = 0.55;
		case 768: camZoomingInterval = 4;
		case 774, 790, 806, 822, 838, 854, 870, 876, 1158: bump(0.045);
		case 880:
			camZoomingInterval = 1;
			defaultCamZoom = 0.6;
		case 896: defaultCamZoom = 0.55;
		case 1144:
			camZoomingInterval = 8;
			defaultCamZoom = 0.7;
		case 1152:
			bump(0.045);
			camZoomingStrength = 0;
			defaultCamZoom = 0.55;
	}
}