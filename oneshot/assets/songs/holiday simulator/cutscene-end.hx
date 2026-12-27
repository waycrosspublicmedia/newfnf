var pages:Array<FunkinSprite> = [];
var pageIndex:Int = 0;

var music:FlxSound;

var canDoShit:Bool = true;

function create() {
	var files:Array<String> = Paths.getFolderContent('images/story/end');
	for (file in files) {
		var spr:FunkinSprite = new FunkinSprite().loadGraphic(Paths.image('story/end/' + StringTools.replace(file, '.png', '')));
		spr.zoomFactor = 0;
		spr.scrollFactor.set();
		spr.scale.set(0.35, 0.35);
		spr.updateHitbox();
		spr.screenCenter();
		spr.cameras = [PlayState.instance.camHUD];
		spr.alpha = 0.001;
		add(spr);
		pages.push(spr);
		FlxTween.tween(spr, {alpha: files.indexOf(file) == pageIndex ? 1 : 0.001, 'scale.x': 0.4, 'scale.y': 0.4}, 0.75, {ease: FlxEase.cubeOut, startDelay: 0.5});
	}

	new FlxTimer().start(0.5, () -> {
		music = FlxG.sound.play(Paths.music('storyTime'), 0.8, true);
	});

	PlayState.instance.camHUD.fade(0xFF000000, 0.001, true);
}

function changePage(amount:Int) {
	FlxG.sound.play(Paths.sound('pageflip' + (FlxG.random.bool(1) ? 'chips' : FlxG.random.bool(50) ? '1' : '2')));

	pages[pageIndex].alpha = 0.001;
	pageIndex += amount;
	pages[pageIndex].alpha = 1;
}

// Web port: taps
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { webTapX = FlxG.mouse.screenX; webTapY = FlxG.mouse.screenY; }
	return FlxG.mouse.justReleased && Math.abs(FlxG.mouse.screenX - webTapX) < 12 && Math.abs(FlxG.mouse.screenY - webTapY) < 12;
}

function update(elapsed:Float) {
	var webTap = webTapped(); // Web port: tap the right side for the next page (closes after the last), the left side for the previous one
	var webNext = webTap && FlxG.mouse.screenX >= FlxG.width * 0.35;
	var webDone = webNext && pageIndex == pages.length - 1;
	if (canDoShit) {
		if (controls.BACK || controls.ACCEPT || webDone) {
			canDoShit = false;
			music.fadeOut(1, 0, () -> {
				music.stop();
				close();
			});
			FlxTween.tween(pages[pageIndex], {alpha: 0, 'scale.x': 0.35, 'scale.y': 0.35}, 1, {ease: FlxEase.cubeIn});
		}

		if ((controls.LEFT_P || webTap && !webNext) && pageIndex != 0) changePage(-1);
		if ((controls.RIGHT_P || webNext && !webDone) && pageIndex != pages.length-1) changePage(1);
	}
}
