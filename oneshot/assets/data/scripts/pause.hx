import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.group.FlxSpriteGroup;

var bg, selectBar, continueSpr, exit, restart, scoreDeaths, songBar:FunkinSprite;
var leftSide:FlxSpriteGroup;
var rightSide:FlxSpriteGroup;
var curSelected:Int = 0;
var songTxt, creditsTxt, scoreTxt:FunkinText;

function create(e) {
	e.cancel();

	camera = new FlxCamera();
	camera.bgColor = 0x66000000;
	FlxG.cameras.add(camera, false);

	leftSide = new FlxSpriteGroup(-FlxG.width);
	leftSide.cameras = [camera];
	add(leftSide);

	rightSide = new FlxSpriteGroup(FlxG.width);
	rightSide.cameras = [camera];
	add(rightSide);

	bg = new FunkinSprite().loadGraphic(Paths.image('menus/pause/bg'));
	selectBar = new FunkinSprite().loadGraphic(Paths.image('menus/pause/selectbar'));
	continueSpr = new FunkinSprite().loadGraphic(Paths.image('menus/pause/continue'));
	exit = new FunkinSprite().loadGraphic(Paths.image('menus/pause/exit'));
	restart = new FunkinSprite().loadGraphic(Paths.image('menus/pause/restart'));
	scoreDeaths = new FunkinSprite().loadGraphic(Paths.image('menus/pause/scoredeaths'));
	songBar = new FunkinSprite().loadGraphic(Paths.image('menus/pause/songbar'));

	for (i in [bg, selectBar, continueSpr, exit, restart, scoreDeaths, songBar]) {
		i.scale.set(FlxG.width/i.width, FlxG.height/i.height);
		i.updateHitbox();
		if (i != songBar) rightSide.add(i);
		else leftSide.add(i);
	}

	continueSpr.alpha = exit.alpha = restart.alpha = 0.5;

	scoreTxt = new FunkinText(1000, 25, 260, 'SCORE: ' + game.songScore + '\nMISSES: ' + game.misses);
	scoreTxt.setFormat(Paths.font('light.otf'), 24);
	scoreTxt.color = 0xFF000000;
	scoreTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.WHITE, 2);
	scoreTxt.alignment = 'right';
	rightSide.add(scoreTxt);

	songTxt = new FunkinText(116, 50, 500, PlayState.SONG.meta.name);
	songTxt.setFormat(Paths.font('black.otf'), 69);
	songTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
	webFitTitle(songTxt, 84);
	leftSide.add(songTxt);

	var stupid:Array<String> = CoolUtil.coolTextFile(Paths.file('data/freeplaySonglist.txt'));
	var ass:String = '';
	for (dumb in stupid) {
		if (dumb.split('--')[0] == PlayState.SONG.meta.name.toLowerCase()) {
			ass = dumb.split('--')[1];
			break;
		}
	}

	creditsTxt = new FunkinText(116, 178, 500, 'BY: ' + ass + '\n' + Conductor.songPosition < 0 ? '0:00' : CoolUtil.timeToStr(Conductor.songPosition).split('.')[0] + ' - ' + CoolUtil.timeToStr(game.inst.length).split('.')[0]);
	creditsTxt.setFormat(Paths.font('light.otf'), 40);
	creditsTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
	leftSide.add(creditsTxt);

	FlxTween.tween(leftSide, {x: 0}, 0.5, {ease: FlxEase.cubeOut});
	FlxTween.tween(rightSide, {x: 0}, 0.5, {ease: FlxEase.cubeOut});

	updateSel(0);
}

function updateSel(amount:Int) {
	curSelected = FlxMath.wrap(curSelected + amount, 0, 2);
	FlxG.sound.play(Paths.sound('scroll'), 1.2);
}

// Web port: a long title gets smaller until it fits the bar on one line, instead of wrapping out of it.
function webFitTitle(txt:FunkinText, barTop:Float) {
	txt.wordWrap = false;
	txt.fieldWidth = 0;
	while (txt.width > 480 && txt.size > 24) txt.size -= 2;
	txt.y = barTop + (88 - txt.height) / 2;
}

// Web port: taps. Positions are read through this menu's own camera: the song's camera is zoomed, which moved every tap.
var webTapPos = null;
function webTapAt() return webTapPos = FlxG.mouse.getScreenPosition(camera, webTapPos);
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { var p = webTapAt(); webTapX = p.x; webTapY = p.y; }
	if (!FlxG.mouse.justReleased) return false;
	var p = webTapAt();
	return Math.abs(p.x - webTapX) < 24 && Math.abs(p.y - webTapY) < 24;
}

function update(elapsed:Float) {
	var webPick = false;
	if (rightSide.x == 0 && webTapped()) { // Web port: tap a button (three slanted bars, each about 165 high)
		var y = webTapAt().y;
		if (webTapPos.x > FlxG.width * 0.5 && y > 190 && y < 690) {
			var at = y < 390 ? 0 : y < 542 ? 1 : 2;
			if (at != curSelected) updateSel(at - curSelected);
			webPick = true;
		}
	}
	if (rightSide.x == 0) {
		if (controls.UP_P)
			updateSel(-1);
		if (controls.DOWN_P)
			updateSel(1);
		if (controls.ACCEPT || webPick)
			switch(curSelected) {
				case 0: close();
				case 1:
					parentDisabler.reset();
					PlayState.instance.registerSmoothTransition();
					FlxG.resetState();
				case 2:
					CoolUtil.playMenuSong();
					FlxG.switchState(PlayState.isStoryMode ? new MainMenuState() : new FreeplayState());
			}

		continueSpr.x = CoolUtil.fpsLerp(continueSpr.x, curSelected == 0 ? 0 : 50, 0.24);
		restart.x = CoolUtil.fpsLerp(restart.x, curSelected == 1 ? -100 : 0, 0.24);
		exit.x = CoolUtil.fpsLerp(exit.x, curSelected == 2 ? -125 : 0, 0.24);

		selectBar.x = CoolUtil.fpsLerp(selectBar.x, switch(curSelected) {
			default: 0;
			case 1: -90;
			case 2: -165;
		}, 0.24);
		selectBar.y = CoolUtil.fpsLerp(selectBar.y, 165*curSelected + switch(curSelected) {
			case 0: -10;
			case 1: 5;
			case 2: -25;
		}, 0.24);

		for (i in [continueSpr, restart, exit])
			i.alpha = CoolUtil.fpsLerp(i.alpha, curSelected == [continueSpr, restart, exit].indexOf(i) ? 1 : 0.5, 0.32);
	}
}
