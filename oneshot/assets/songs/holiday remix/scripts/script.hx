var fuckYouBlendMode:FunkinSprite;
var vignette:FunkinSprite; // my dearest apologies
var yayTxt:FunkinText;

function postCreate() {
	fuckYouBlendMode = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000);
	fuckYouBlendMode.scrollFactor.set();
	fuckYouBlendMode.zoomFactor = 0;
	add(fuckYouBlendMode);

	vignette = new FunkinSprite().loadGraphic(Paths.image('effects/vignette'));
	vignette.zoomFactor = 0;
	vignette.scrollFactor.set();
	vignette.cameras = [camHUD];
	vignette.alpha = 0.001;
	vignette.color = 0xFF000000;
	add(vignette);

	yayTxt = new FunkinText(0, 0, FlxG.width, 'YAY', 100, 0xFFFFFFFF, false);
	yayTxt.borderSize = yayTxt.borderColor = 0;
	yayTxt.alignment = 'center';
	yayTxt.font = Paths.font('fptext.ttf');
	yayTxt.screenCenter();
	yayTxt.cameras = [camHUD];
	yayTxt.alpha = 0.001;
	insert(0, yayTxt);

	defaultCamZoom = 0.7;
}

function yeahWoo() {
	var downscrollMultiplier:Float = (downscroll ? -1 : 1);
	yayTxt.y = FlxG.height*downscrollMultiplier;
	yayTxt.alpha = 0.25;
	FlxTween.tween(yayTxt, {alpha: 0.5, y: yayTxt.y - ((FlxG.height/4)*downscrollMultiplier)}, 1, {ease: FlxEase.cubeOut, onComplete: () -> {
		FlxTween.tween(yayTxt, {alpha: 0.001, y: yayTxt.y + (50*downscrollMultiplier)}, 1, {ease: FlxEase.cubeIn});
	}});
}

function stepHit()
	switch(curStep) {
		case 32:
			FlxTween.tween(fuckYouBlendMode, {alpha: 0}, 4);
			FlxTween.num(0.7, 0.5, 4, {ease: FlxEase.cubeOut}, (value) -> {
				camGame.zoom = defaultCamZoom = value;
			});
		case 64:
			bump(0.03);
			camZoomingInterval = 1;
		case 128:
			camZoomingInterval = 4;
			defaultCamZoom = 0.6;
		// please forgive me
		case 132, 134, 140, 148, 150, 154, 156, 157, 164, 166, 172, 180, 182, 186, 188, 218, 250, 260, 262, 264, 268, 272, 276, 278, 282, 284, 286: bump(0.03);
		case 192, 208, 224, 240:
			bump(0.06);
			defaultCamZoom = 0.4;
		case 195, 211, 227, 243:
			bump(0.06);
			defaultCamZoom = 0.5;
		case 198, 214, 230, 246:
			bump(0.06);
			defaultCamZoom = 0.6;
		case 204, 220, 236, 252: defaultCamZoom = 0.5;
		case 288:
			camZoomingStrength = 0;
			FlxTween.tween(vignette, {alpha: 1}, (((Conductor.stepCrochet/1000)*4)*8)-0.01, {ease: FlxEase.cubeIn});
			FlxTween.num(0.5, 0.7, (((Conductor.stepCrochet/1000)*4)*8)-0.01, {ease: FlxEase.cubeIn}, (value) -> {
				camGame.zoom = defaultCamZoom = value;
			});
		case 320:
			FlxTween.tween(vignette, {alpha: 0.001}, ((Conductor.stepCrochet/1000)*4)-0.01, {ease: FlxEase.cubeInOut});
			FlxTween.num(0.7, 0.5, ((Conductor.stepCrochet/1000)*4)-0.01, {ease: FlxEase.cubeInOut}, (value) -> {
				camGame.zoom = defaultCamZoom = value;
			});
		case 324:
			camZoomingStrength = 1.25;
			bump(0.0375);
		// please forgive me
		case 326, 330, 332, 340, 342, 346, 348, 356, 358, 362, 364, 368, 371, 372, 374, 378, 380, 388, 390, 394, 396, 404, 406, 410, 412, 420, 422, 426, 428, 432, 435, 436, 438, 442, 444, 644: bump(0.0375);
		case 448:
			yeahWoo();
			camZoomingInterval = 1;
		case 640: camZoomingStrength = 0;
		case 752:
			FlxTween.num(0.5, 0.6, (((Conductor.stepCrochet/1000)*4)*4)-0.01, {ease: FlxEase.cubeIn}, (value) -> {
				camGame.zoom = defaultCamZoom = value;
			});
		case 768:
			yeahWoo();
			camZoomingStrength = 0;
			bump(0.06);
			defaultCamZoom = 0.5;
		case 776:
			for (sl in strumLines.members)
				for (strum in sl.members)
					FlxTween.tween(strum, {alpha: 0.001}, 0.5, {ease: FlxEase.cubeIn});
	}