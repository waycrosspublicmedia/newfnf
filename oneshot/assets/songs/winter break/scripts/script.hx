function stepHit()
	switch(curStep) {
		case 1: camZoomingInterval = 8;
		case 92: bump(0.03);
		case 128: camZoomingInterval = 4;
		case 144: camZoomingInterval = 1;
		case 156, 280, 408: bfZoom = 0.35;
		case 160, 288: bfZoom = 0.3;
		case 411: bfZoom = 0.4;
		case 416:
			setDuet(dad, sunday);
			bfZoom = 0.3;
			camZoomingStrength = 1.25;
			dadZoom = 0.6;
		case 420: dadZoom = 0.7;
		case 543, 1087, 1496, 1759: camZoomingStrength = 0;
		case 544: setDuet(dad);
		case 576:
			camZoomingStrength = 1.5;
			camZoomingInterval = 8;
		case 588, 596, 614, 620, 628, 636, 652, 660, 678, 684, 692, 698, 964, 971, 974, 980, 987, 990, 996, 1003, 1006, 1012, 1019, 1028, 1035, 1038, 1044, 1051, 1054, 1060, 1067, 1070, 1076, 1083, 1086: bump(0.045); // darnell's fuckin crazy ass bass
		case 648, 664, 680, 696, 1084: bump(-0.03); // claps & the bell noise or something idk what it is
		case 704:
			camZoomingStrength = 1.25;
			camZoomingInterval = 1;
		case 952:
			bump(-0.03);
			camZoomingInterval = 2;
		case 960:
			camZoomingStrength = 1.5;
			setDuet(darnell, nene);
		case 1088: setDuet(darnell);
		case 1503: camZoomingStrength = 1.5;
		case 1116:
			for (sl in strumLines.members)
				for (strum in sl.members)
					FlxTween.tween(strum, {alpha: 0.001}, (Conductor.stepCrochet/1000)*4, {ease: FlxEase.cubeIn});

			camZoomingInterval = 4;
			camZoomingStrength = 1;
		case 1244:
			for (strum in cpuStrums.members)
				FlxTween.tween(strum, {alpha: 1}, (Conductor.stepCrochet/1000)*4, {ease: FlxEase.cubeIn});
		case 1308:
			for (strum in playerStrums.members)
				FlxTween.tween(strum, {alpha: 1}, (Conductor.stepCrochet/1000)*4, {ease: FlxEase.cubeIn});
		case 1368: bfZoom = 0.25;
		case 1376:
			setDuet(dad, sunday);
			bfZoom = 0.3;
			bump(-0.03);
			camZoomingInterval = 1;
			camZoomingStrength = 1.5;
		case 1504: setDuet(darnell, nene);
		case 1632:
			setDuet(dad);
			camZoomingInterval = 2;
			camZoomingStrength = 1.15;
	}