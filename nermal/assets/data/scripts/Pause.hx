import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;
import flixel.addons.display.FlxBackdrop;
import flixel.util.FlxColor;
import openfl.display.BlendMode;
import funkin.game.PlayState;
import funkin.options.OptionsMenu;

var renderY:Float = 0.7;
var renderX:Float = 0.7;
var grpMenuItems:FlxTypedGroup<FlxText>;
static var curSelectedA:Int = 0;
var menuOptions:Array<String> = ["resume", "restart", "options", "back"];
var render:FlxSprite;

function create(event) {
	event.cancel();

	pauseCamBG = new FlxCamera();
	pauseCamBG.bgColor = FlxColor.TRANSPARENT;

	pauseCam = new FlxCamera();
	pauseCam.bgColor = FlxColor.TRANSPARENT;

	FlxG.cameras.add(pauseCamBG, false);
	FlxG.cameras.add(pauseCam, false);

	var bg = new FlxSprite();
	bg.makeGraphic(FlxG.width, FlxG.height, 0xFF574431);
	bg.alpha = 0.8;
	bg.cameras = [pauseCamBG];
	add(bg);

	var pattern = new FlxBackdrop(Paths.image("pattern"), FlxAxes.XY);

	pattern.velocity.set(20, 20);
	pattern.alpha = 0.2;
	pattern.blend = BlendMode.MULTIPLY;

	pattern.x = 500;
	pattern.y = 80;
	pattern.scale.set(1.1, 1.1);

	pattern.cameras = [pauseCamBG];

	add(pattern);

	render = new FlxSprite(700, 0);

	if (Paths.image(render.graphic) != null)
		render.loadGraphic(Paths.image(("game/renders/" + PlayState.SONG.meta.name.toLowerCase())));
	else
		render.loadGraphic(Paths.image("game/renders/placeholder"));

	render.scale.set(0.7, 0.7);

	render.cameras = [pauseCam];

	insert(2, render);

	var songName = new FlxText(550, 100, 500, PlayState.SONG.meta.name.toUpperCase());

	songName.setFormat(Paths.font("vcr.ttf"), 84, FlxColor.WHITE, FlxTextAlign.RIGHT);

	songName.scrollFactor.set(0, 0);
	songName.antialiasing = false;

	songName.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);

	songName.borderSize = 4;
	songName.cameras = [pauseCam];

	insert(10, songName);

	grpMenuItems = new FlxTypedGroup<FlxText>();
	add(grpMenuItems);

	for (i in 0...menuOptions.length) {
		var itemTxt = new FlxText(50, (i * 155) + 125, 0, StringTools.replace(menuOptions[i].toUpperCase(), "-", " "), 64);

		itemTxt.setFormat(Paths.font("vcr.ttf"), 74, FlxColor.WHITE, FlxTextAlign.LEFT);

		itemTxt.scrollFactor.set(0, 0);
		itemTxt.antialiasing = false;

		itemTxt.ID = i;

		itemTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);

		itemTxt.borderSize = 4;
		itemTxt.cameras = [pauseCam];

		grpMenuItems.add(itemTxt);
	}

    changeSelection(0);
	//
	switch (PlayState.instance.curSong) {
		case "abuse":
			render.offset.set(500, 150);
			render.setPosition(850, 350);

			renderX = 0.8;
			renderY = 0.8;

		case "nermal":
			render.offset.set(700, 150);
			render.setPosition(1100, 300);

			renderX = 0.7;
			renderY = 0.7;

		case "xd":
			render.offset.set(900, 100);
			render.setPosition(1200, 300);

			renderX = 0.7;
			renderY = 0.7;

		default:
			render.offset.set(200, 0);
			render.setPosition(700, 0);

			renderX = 0.7;
			renderY = 0.7;
	}

}

var newOpt:Int;

function update(e) {
	var tap = web.TouchControls.takeTap(FlxG.state.subState);
	if (tap != null) { // tap a row to choose it
		for (item in grpMenuItems.members)
			if (tap.x < item.x + item.width + 60 && tap.y >= item.y - 25 && tap.y < item.y + 125) {
				if (item.ID != curSelectedA) changeSelection(item.ID - curSelectedA, true);
				selectOption();
				return;
			}
	}
	if (controls.ACCEPT) {
		selectOption();
		return;
	}

	var shiftMult:Int = FlxG.keys.pressed.SHIFT ? 3 : 1;

	if (controls.UP_P)
		changeSelection(-shiftMult, true);
	else if (controls.DOWN_P)
		changeSelection(shiftMult, true);

	if (FlxG.mouse.wheel != 0)
		changeSelection(-shiftMult * FlxG.mouse.wheel, true);

	if (FlxG.mouse.justPressed && FlxG.mouse.overlaps(render)) {
		render.scale.x += 0.1;
		render.scale.y += 0.1;

		render.angle = FlxG.random.int(-10, 10);

		FlxG.sound.play(Paths.sound("squeak"));
	}

	render.scale.x = FlxMath.lerp(render.scale.x, renderX, 0.2);

	render.scale.y = FlxMath.lerp(render.scale.y, renderY, 0.2);

	render.angle = FlxMath.lerp(render.angle, 0, 0.2);
}

function changeSelection(change:Int = 0, playSound:Bool = true) {
	if (playSound)
		FlxG.sound.play(Paths.sound("click"));

	curSelectedA += change;

	if (curSelectedA < 0)
		curSelectedA = menuOptions.length - 1;

	if (curSelectedA >= menuOptions.length)
		curSelectedA = 0;
	itemTweens();
}

function itemTweens() {
	for (item in grpMenuItems.members) {
		FlxTween.cancelTweensOf(item);

		FlxTween.tween(item, {
			x: item.ID == curSelectedA ? 100 : 50
		}, 0.1, {
			ease: FlxEase.cubeOut
		});
	}
}

function selectOption() {
	switch (curSelectedA) {
		case 0:
			close();
		case 1:
			FlxG.resetState();
		case 2:
			FlxG.switchState(new OptionsMenu());
		case 3:
			FlxG.switchState(new MainMenuState());
	}

	return;
}
