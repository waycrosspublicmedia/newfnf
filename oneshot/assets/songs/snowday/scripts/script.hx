import flixel.effects.particles.FlxTypedEmitter;
import flixel.effects.particles.FlxParticle;

var vignette:FunkinSprite; // my dearest apologies
var heartEmitter:FlxTypedEmitter;

var fuckYouBlendMode:FunkinSprite;

function postCreate() {
	fuckYouBlendMode = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000);
	fuckYouBlendMode.scrollFactor.set();
	fuckYouBlendMode.zoomFactor = 0;
	add(fuckYouBlendMode);

	defaultCamZoom = 0.7;

	vignette = new FunkinSprite().loadGraphic(Paths.image('effects/vignette'));
	vignette.zoomFactor = 0;
	vignette.scrollFactor.set();
	vignette.cameras = [camHUD];
	vignette.alpha = 0.001;

	// definitely did not just copy this code from a different mod cause i dont know how to use emitters
	heartEmitter = new FlxTypedEmitter(0, downscroll ? -100 : FlxG.height);
	heartEmitter.launchMode = 'square';
	heartEmitter.loadParticles(Paths.image('effects/heart'), 50, 0, false, false);
	heartEmitter.velocity.set(-25, downscroll?100:-100, 25, downscroll?200:-200, -45, 0, 45, downscroll?200:-200);
	heartEmitter.drag.set(0, 0, 0, 0, 5, 5, 10, 10);
	heartEmitter.width = FlxG.width;
	heartEmitter.lifespan.set(1, 4);
	heartEmitter.alpha.set(0.25, 0);
	heartEmitter.scale.set(2, 2, 2, 2, 0, 0, 0, 0);
	heartEmitter.cameras = [camHUD];
	add(heartEmitter);
	add(vignette);
}

function stepHit()
	switch(curStep) {
		case 16:
			FlxTween.tween(fuckYouBlendMode, {alpha: 0}, 2);
			FlxTween.num(0.7, 0.5, 2, {ease: FlxEase.cubeOut}, (value) -> {
				camGame.zoom = defaultCamZoom = value;
			});
		case 28, 30, 863, 927: bump(0.03);
		case 32:
			bump(0.03);
			camZoomingInterval = 1;
		case 160, 672, 1052: defaultCamZoom = 0.6;
		case 224, 292: defaultCamZoom = 0.5;
		case 288, 864: defaultCamZoom = 0.45;
		case 536:
			defaultCamZoom = 0.7;
			camZoomingInterval = 2;
		case 544:
			defaultCamZoom = 0.5;
			FlxTween.tween(vignette, {alpha: 0.5}, 1, {ease: FlxEase.cubeOut});
			heartEmitter.start(false, 0.5, 1000);
		case 796:
			heartEmitter.kill();
			defaultCamZoom = 0.45;
			FlxTween.color(vignette, 0.25, 0xFFFFFFFF, 0xFF000000);
		case 800:
			bump(0.03);
			FlxTween.tween(vignette, {alpha: 0}, 0.5, {ease: FlxEase.cubeOut});
			defaultCamZoom = 0.5;
			camZoomingInterval = 1;
		case 856, 920:
			bump(0.03);
			defaultCamZoom = 0.55;
			camZoomingInterval = 2;
		case 859, 923:
			bump(0.03);
			defaultCamZoom = 0.6;
		case 862, 926:
			bump(0.03);
			defaultCamZoom = 0.65;
		case 866:
			defaultCamZoom = 0.5;
			camZoomingInterval = 1;
		case 928:
			defaultCamZoom = 0.5;
			camZoomingInterval = 2;
		case 1056:
			bump(0.03);
			defaultCamZoom = 0.5;
			camZoomingStrength = 0;
	}