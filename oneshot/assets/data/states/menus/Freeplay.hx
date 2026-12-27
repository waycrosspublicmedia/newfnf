import flixel.text.FlxText.FlxTextBorderStyle;
import funkin.backend.MusicBeatState;
import funkin.savedata.FunkinSave;

var bg, creditsBar, listBar:FunkinSprite;
var canDoShit:Bool = true;
var curSelected:Int = 0;
var songList:Array<{name:String, artists:String, length:String, icons:Array<String>}> = [];
var stupidText:Array<FunkinText> = [];
var creditsTxt:FunkinText;

var leftIcon, rightIcon:HealthIcon;

function create() {
	CoolUtil.playMenuSong(true);

	bg = new FunkinSprite().loadGraphic(Paths.image('menus/freeplay/bg'));
	creditsBar = new FunkinSprite().loadGraphic(Paths.image('menus/freeplay/creditsbar'));
	listBar = new FunkinSprite().loadGraphic(Paths.image('menus/freeplay/listbar'));
	for (i in [bg, creditsBar, listBar]) {
		i.scrollFactor.set();
		i.scale.set(FlxG.width/i.width, FlxG.height/i.height);
		i.updateHitbox();
		add(i);
	}
	creditsBar.alpha = 0.5;

	songList = [for (i in CoolUtil.coolTextFile(Paths.file('data/freeplaySonglist.txt'))) {
		name: i.split('--')[0].toUpperCase(),
		artists: i.split('--')[1].toUpperCase(),
		length: i.split('--')[2].toUpperCase(),
		icons: [i.split('--')[3], i.split('--')[4]]
	}];
	for (i => data in songList) {
		var entry = new FunkinText(0, 0, 500, data.name.toUpperCase());
		entry.setFormat(Paths.font('fptext.ttf'), 75);
		entry.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
		entry.bakedRotationAngle = 8.5;
		entry.angle = 8.5;
		entry.antialiasing = true;
		entry.x = (800 - (22*i)) + (i == curSelected ? 0 : 110);
		entry.y = 70 + (i == curSelected ? 0 : 50) + (i == curSelected ? 0 : (200*(i-1)) + 100);
		entry.offset.y = switch(data.name) {
			default: 0;
			case 'snowday': -10;
			case 'naughty or nice' | 'elevated carols' | 'winter break' | 'holiday remix' | 'holiday simulator': 10;
			case 'dearest decimation': 12.5;
		}
		entry.ID = i;
		add(entry);

		stupidText.push(entry);
	}

	creditsTxt = new FunkinText(75, 60, FlxG.width - 150, 'dick lol');
	creditsTxt.setFormat(Paths.font('fptext.ttf'), 75);
	creditsTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
	creditsTxt.scrollFactor.set();
	add(creditsTxt);

	changeSelection(0);
}

function changeSelection(amount:Int) {
	curSelected += amount;
	curSelected = FlxMath.wrap(curSelected, 0, songList.length-1);
	creditsTxt.text = 'BY: ' + songList[curSelected].artists + '\n' + songList[curSelected].length + ' - ' + FunkinSave.getSongHighscore(songList[curSelected].name, 'normal').score;
	FlxG.sound.play(Paths.sound('scroll'), 1.2);

	remove(leftIcon);
	remove(rightIcon);
	leftIcon = new HealthIcon(songList[curSelected].icons[0], false);
	rightIcon = new HealthIcon(songList[curSelected].icons[1], true);
	for (i => spr in [leftIcon, rightIcon]) {
		spr.x = i == 0 ? 150 : 500;
		spr.y = 350;
		spr.scale.set(2.25, 2.25);
		spr.scrollFactor.set();
		add(spr);
	}
}

// Web port: taps
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { webTapX = FlxG.mouse.screenX; webTapY = FlxG.mouse.screenY; }
	return FlxG.mouse.justReleased && Math.abs(FlxG.mouse.screenX - webTapX) < 12 && Math.abs(FlxG.mouse.screenY - webTapY) < 12;
}

function update(elapsed:Float) {
	var webPick = false;
	if (webTapped() && canDoShit)
		for (i => entry in stupidText)
			if (FlxG.mouse.overlaps(entry)) {
				if (i != curSelected) changeSelection(i - curSelected);
				webPick = true;
				break;
			}
	if (controls.UP_P && canDoShit) changeSelection(-1);
	if (controls.DOWN_P && canDoShit) changeSelection(1);

	for (i => entry in stupidText) {
		entry.x = CoolUtil.fpsLerp(entry.x, (800 - (30*i)) + (i == curSelected ? 0 : 110), 0.12);
		entry.alpha = CoolUtil.fpsLerp(entry.alpha, i == curSelected ? 1 : 0.5, 0.24);
	}
	FlxG.camera.scroll.x = CoolUtil.fpsLerp(FlxG.camera.scroll.x, -20*curSelected, 0.12);
	FlxG.camera.scroll.y = CoolUtil.fpsLerp(FlxG.camera.scroll.y, 125*curSelected, 0.12);

	if (controls.BACK)
		FlxG.switchState(new MainMenuState());

	if ((controls.ACCEPT || webPick) && canDoShit) {
		FlxG.sound.play(Paths.sound('select'), 1.2);

		canDoShit = false;

		if (Options.flashingMenu) FlxG.camera.flash(0x41FFFFFF);
		FlxG.camera.zoom = 1.05;
		FlxTween.tween(FlxG.camera, {zoom: 1}, 0.5, {onComplete: () -> {
			MusicBeatState.skipTransOut = true;
			FlxG.camera.fade(0xFF000000, 0.5, false, () -> {
				PlayState.loadSong(songList[curSelected].name, 'normal', false, false);
				FlxG.switchState(new PlayState());
			});
		}, ease: FlxEase.cubeOut});
	}
}

function beatHit() {
	for (i in [leftIcon, rightIcon]) {
		FlxTween.cancelTweensOf(i);
		i.scale.set(2.25, 2.25);
		FlxTween.tween(i, {'scale.x': 2, 'scale.y': 2}, ((Conductor.stepCrochet/1000)*2)-0.01, {ease: FlxEase.cubeOut});
	}
}