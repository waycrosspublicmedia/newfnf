import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.addons.display.FlxBackdrop;
import flixel.effects.FlxFlicker;
import funkin.options.OptionsMenu;
import funkin.backend.MusicBeatState;

static var comeInFromRight:Bool = false;
var stripes, idiots, selectorbase, selector, logo, border;
var textGroup:Array<FunkinText> = [];
var menuItems:Array<String> = ['play', 'options', 'credits'];
var curSelected:Int = 0;
var canNotSelect:Bool = false;

function create() {
	FlxG.camera.bgColor = 0xFFC9FAFF;
	FlxG.camera.scroll.x = comeInFromRight ? FlxG.width : -FlxG.width;
	comeInFromRight = false;
	
	CoolUtil.playMenuSong(true);

	stripes = new FlxBackdrop(null, FlxAxes.XY, 250, -300).makeGraphic(100, 1000, 0xFF6097CF);
	stripes.angle = 45;
	stripes.velocity.set(100, 100);
	stripes.scale.set(0.5, 0.5);
	stripes.updateHitbox();
	stripes.scrollFactor.set();
	add(stripes);

	idiots = new FunkinSprite().loadGraphic(Paths.image('menus/title/idiots'));
	idiots.setGraphicSize(1280, 720);
	idiots.screenCenter();
	add(idiots);

	selectorbase = new FunkinSprite().loadGraphic(Paths.image('menus/title/selectorbase'));
	selectorbase.setGraphicSize(1280, 720);
	selectorbase.screenCenter();
	add(selectorbase);

	selector = new FunkinSprite().loadGraphic(Paths.image('menus/title/selector'));
	selector.setGraphicSize(1280, 720);
	selector.screenCenter();
	add(selector);

	logo = new FunkinSprite().loadGraphic(Paths.image('menus/title/logo'));
	logo.setGraphicSize(1280, 720);
	logo.screenCenter();
	logo.x -= 15;
	add(logo);

	border = new FunkinSprite().loadGraphic(Paths.image('menus/title/border'));
	border.scale.set(FlxG.width/border.width, FlxG.height/border.height);
	border.updateHitbox();
	border.scrollFactor.set();
	border.zoomFactor = 0;
	add(border);
	
	for (i => name in menuItems) {
		var entry = new FunkinText(835 - (35 * (i + 1)), 90 + (150 * (i + 1)), 0, name.toUpperCase());
		entry.setFormat(Paths.font('fptext.ttf'), 75);
		entry.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
		entry.bakedRotationAngle = 8.5;
		entry.angle = 8.5;
		entry.antialiasing = true;
		entry.ID = i;
		add(entry);

		textGroup.push(entry);
	}

	for (entry in textGroup) {
		var isSelected = (entry.ID == curSelected);
		entry.size = isSelected ? 85 : 75;
		entry.alpha = isSelected ? 1 : 0.7;
	}

	updateSelection(0);

	FlxTween.tween(FlxG.camera.scroll, {x: 0}, 1, {ease: FlxEase.cubeOut});
}

// Web port: taps
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { webTapX = FlxG.mouse.screenX; webTapY = FlxG.mouse.screenY; }
	return FlxG.mouse.justReleased && Math.abs(FlxG.mouse.screenX - webTapX) < 12 && Math.abs(FlxG.mouse.screenY - webTapY) < 12;
}

function update() {
	var webPick = false;
	if (webTapped() && !canNotSelect && subState == null)
		for (entry in textGroup)
			if (FlxG.mouse.overlaps(entry)) { curSelected = entry.ID; updateSelection(0); webPick = true; }
	if (controls.UP_P)
		updateSelection(-1);
	if (controls.DOWN_P)
		updateSelection(1);
	if ((controls.ACCEPT || webPick) && !canNotSelect) {
		FlxG.sound.play(Paths.sound('select'), 1.2);

		canNotSelect = true;

		if (menuItems[curSelected] != 'play') {
			FlxTween.tween(selector, {x: selector.x + 5}, 0.35, {ease: FlxEase.backOut});
	
			FlxFlicker.flicker(textGroup[curSelected], 1, Options.flashingMenu ? 0.06 : 0.15, false, false, function(f:FlxFlicker) {
				switch (menuItems[curSelected]) {
					case 'options':
						FlxG.switchState(new OptionsMenu());
					case 'credits':
						FlxTween.tween(FlxG.camera.scroll, {x: FlxG.width}, 1, {ease: FlxEase.cubeIn, onComplete: () -> {
							MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
							FlxG.switchState(new ModState('menus/Credits'));
						}});
				}
			});
	
			for (entry in textGroup) {
				if (entry.ID != curSelected)
					FlxTween.tween(entry, {alpha: 0, size: 50}, 0.85, {ease: FlxEase.quadIn});
				else
					FlxTween.tween(entry, {size: 90}, 0.45, {ease: FlxEase.quadOut});
			}
		} else
			openSubState(new ModSubState('substates/PlaySubState'));
	}

}

function updateSelection(f:Int) {
	if (!canNotSelect) {
		curSelected += f;
		curSelected = curSelected > (textGroup.length - 1) ? 0 : curSelected < 0 ? (textGroup.length - 1) : curSelected;

		FlxG.sound.play(Paths.sound('scroll'), 1.2);

		for (entry in textGroup) {
			var isSelected = (entry.ID == curSelected);
			FlxTween.cancelTweensOf(entry, ['size', 'alpha']);
			FlxTween.tween(entry, {alpha: isSelected ? 1 : 0.7, size: isSelected ? 85 : 75}, 0.35, {ease: FlxEase.quadOut});

			if (isSelected) {
				FlxTween.cancelTweensOf(selector, ['x', 'y']);
				FlxTween.tween(selector, {x: entry.x - 1125 + (curSelected > 0 ? 12 : 0), y: entry.y - 420}, 0.35, {ease: FlxEase.quadOut});
			}
		}
	}
}

function beatHit(curBeat) {
	if (!canNotSelect) {
		FlxG.camera.zoom = 1.025;
		FlxTween.cancelTweensOf(FlxG.camera, ['zoom']);
		FlxTween.tween(FlxG.camera, {zoom: 1}, Conductor.crochet / 1000, {ease: FlxEase.quadOut});
	}
}

function onDestroy()
	FlxG.camera.bgColor = 0xFF000000;