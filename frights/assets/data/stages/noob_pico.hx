import openfl.display.BlendMode;
import flixel.addons.display.FlxBackdrop;

public var noobJump:FunkinSprite;
var adjustColor:CustomShader = new CustomShader('adjustColor');
var lightingCam:FlxCamera;
var fog1, fog2, fog3:FlxBackdrop;

function postCreate() {
	FlxG.cameras.insert(lightingCam = new FlxCamera(), FlxG.cameras.list.indexOf(camHUD), false);
    lightingCam.bgColor = 0x00000000;
	MultiplyLayer.camera = Add_Layer.camera = lightingCam;

	adjustColor.brightness = -10;
	adjustColor.hue = -5;
	adjustColor.contrast = -25;
	adjustColor.saturation = -30;
	camGame.addShader(adjustColor);

	MultiplyLayer.blend = BlendMode.MULTIPLY;
	Add_Layer.blend = BlendMode.ADD;

	fog1 = new FlxBackdrop(Paths.image('stages/noob-pico/fogback'), FlxAxes.X);
	fog2 = new FlxBackdrop(Paths.image('stages/noob-pico/fogmiddle'), FlxAxes.X);
	fog3 = new FlxBackdrop(Paths.image('stages/noob-pico/fogtop'), FlxAxes.X);

	for (a => b in [fog1, fog2, fog3]){
		b.y += 450;
		b.camera = lightingCam;
		b.velocity.x = (a + 1) * 50;
		add(b);
	}

	noobJump = new FunkinSprite(643, 289, Paths.image('stages/noob-pico/noobjump'));
	noobJump.scale.set(1.24, 1.24);
	noobJump.updateHitbox();
	noobJump.addAnim('noobjump', 'noobjump', 24, false);
	noobJump.visible = false;
	noobJump.animateAtlas.anim.onComplete = ()->{
		switch(noobJump.getAnimName()){
			case 'noobjump':
				dad.alpha = 1;
				dad.playAnim('gun');
				noobJump.kill();
		}
	}
	insert(members.indexOf(stage.getSprite('spawnpile')), noobJump);
}

function postUpdate(elapsed:Float) {
    lightingCam.scroll.x = camGame.scroll.x;
    lightingCam.scroll.y = camGame.scroll.y;
    lightingCam.alpha = camGame.alpha;
    lightingCam.angle = camGame.angle;
    lightingCam.zoom = camGame.zoom;
}