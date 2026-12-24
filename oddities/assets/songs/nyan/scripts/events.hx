import openfl.system.Capabilities;

var black:FlxSprite;
var blackCam:FlxCamera;
var shader1 = new CustomShader("bloom");
var shader2 = new CustomShader("perspective");

var bar1:FlxSprite = new FlxSprite(0,0).makeSolid(200, FlxG.height, FlxColor.BLACK);
var bar2:FlxSprite = new FlxSprite(FlxG.width - 200,0).makeSolid(200, FlxG.height, FlxColor.BLACK);

var tiltCam:Bool = false;

function postCreate(){
	
	FlxG.cameras.add(blackCam = new FlxCamera(), false);
    blackCam.bgColor = 0x00000000;

	camGame.angle = -10;

	black = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
	black.cameras = [blackCam];
	black.screenCenter(FlxAxes.XY);
	add(black);

	bar1.cameras = bar2.cameras = [camHUD];
	add(bar1);
	add(bar2);

	for (i in 0...playerStrums.members.length){
		playerStrums.members[i].x -= 325;
	}

	for(i in 0...cpuStrums.members.length){
		cpuStrums.members[i].x -= 400;
	}
}

function update(elapsed){


	for (i in 0...playerStrums.members.length)playerStrums.members[i].y = lerp(playerStrums.members[i].y, 40, 0.05);
	if (!tiltCam) camHUD.angle = lerp(camHUD.angle, 0, 0.05);
}

function beatHit(curBeat){
	if(tiltCam){
		if (curBeat % 2 == 0) camHUD.angle = 2 else camHUD.angle = -2;
	}
	switch(curBeat){
		case 0:
			camGame.zoom += 0.5;
			FlxTween.tween(camGame, {angle: 0, zoom:defaultCamZoom}, (Conductor.crochet / 1000) * 16, {ease:FlxEase.linear});	
			FlxTween.tween(black, {alpha: 0}, (Conductor.crochet / 1000) * 16, {ease:FlxEase.linear});
		case 48:
			FlxTween.tween(bar1, {x: -200}, Conductor.crochet/250, {ease:FlxEase.circOut, onComplete: function(){
				remove(bar1);
			}});
			FlxTween.tween(bar2, {x: FlxG.width}, Conductor.crochet/250, {ease:FlxEase.circOut, onComplete: function(){
				remove(bar2);
			}});

			for (i in 0...playerStrums.members.length) FlxTween.tween(playerStrums.members[i], {x: playerStrums.members[i].x + 325}, (Conductor.crochet/1000), {ease:FlxEase.circOut});
			for (i in 0...cpuStrums.members.length) FlxTween.tween(cpuStrums.members[i], {x: cpuStrums.members[i].x + 400}, (Conductor.crochet/1000), {ease:FlxEase.circOut});
		case 80:
			hishader();
			tiltCam = true;
		case 238:
			byeshader();
			tiltCam = false;
		case 240:
			hishader();
		case 243:
			byeshader();
		case 244:
			hishader();
		case 247:
			byeshader();
		case 248:
			hishader();
		case 259:
			byeshader();
		case 260:
			hishader();
		case 263:
			byeshader();
		case 264:
			hishader();
		case 275:
			byeshader();
		case 276:
			hishader();
		case 279:
			byeshader();
		case 280:
			hishader();
		case 291:
			byeshader();
		case 292:
			hishader();
		case 295:
			byeshader();
		case 296:
			hishader();
		case 400:
			black.alpha = 1;
			FlxTween.tween(black, {alpha: 0}, 10, {ease:FlxEase.linear});
			camGame.zoom += 1;
			FlxTween.tween(camGame, {zoom:defaultCamZoom}, 10, {ease:FlxEase.linear});	
	}
}

function stepHit(curStep){
	switch(curStep){
		case 1854:
			camZoomingInterval = 0;
			FlxTween.tween(camGame, {zoom: 0.4}, 2, {ease:FlxEase.linear});	
			FlxTween.tween(black, {alpha: 1}, 2, {ease:FlxEase.linear});	
	}
}


function byeshader(){
	if (Options.gameplayShaders){
		FlxG.camera.removeShader(shader1);
		FlxG.camera.removeShader(shader2);
		camHUD.removeShader(shader1);
	}
}

function hishader(){
	if (Options.gameplayShaders){
		camGame.addShader(shader1);
		camGame.addShader(shader2);
		camHUD.addShader(shader1);
	}
}