
import funkin.editors.EditorPicker;
import funkin.options.OptionsMenu;
import funkin.backend.assets.ModsFolder;
import funkin.game.PlayState;
import flixel.addons.display.FlxBackdrop;
import openfl.display.BlendMode;
import flixel.text.FlxTextBorderStyle;

import flixel.FlxCamera;
import flixel.effects.FlxFlicker;

var heatShader:CustomShader = new CustomShader('heatShader');
var perspective:CustomShader = new CustomShader('perspective');
importScript('data/scripts/HandyDandy.hx');
var curSelected:Int = 0;
var canPress:Bool = true;
var options:Array<String> = ['play', 'freeplay', 'options'];
var newOpt:Int;
var selectors:FlxTypedGroup<FlxSprite>;
var camBG:FlxCamera;
var mainCam:FlxCamera;
var credscl:Array<Float> = [];

// assets
var sunset:FlxSprite;
var green:FlxSprite;
var fence:FlxSprite;
var grass:FlxSprite;
var house:FlxSprite;
var shed:FlxSprite;
var sun:FlxSprite;
var tree:FlxSprite;
var bush:FlxSprite;
var nermIllus:FlxSprite;
var lockGrp:FlxTypedGroup<FlxSprite>;

function create() {
	CoolUtil.playMenuSong();
	FlxG.mouse.visible = true;

	mainCam = new FlxCamera(0, 0);
	FlxG.cameras.reset(mainCam);
	FlxG.cameras.setDefaultDrawTarget(mainCam, true);
	mainCam.bgColor = FlxColor.TRANSPARENT;

	camBG = new FlxCamera(0, 0);
	FlxG.cameras.insert(camBG, 0);
	camBG.bgColor = FlxColor.BLACK;
	camBG.zoom = 1.25;
	camBG.addShader(perspective);

	// bg
	sunset = new FlxSprite();
	makeSprite(sunset, 0, 0, 'sunset');
	sunset.scrollFactor.set(0.575, 0.575);

	green = new FlxSprite();
	makeSprite(green, 0, 0, 'greenhouse');

	green.scrollFactor.set(0.775, 0.775);
	grass = new FlxSprite();
	makeSprite(grass, 0, 0, 'grass');

	fence = new FlxSprite();
	makeSprite(fence, 0, 0, 'fenec');

	house = new FlxSprite();
	makeSprite(house, 0, 0, 'jonhouse');
	house.scrollFactor.set(0.965, 0.965);

	shed = new FlxSprite();
	makeSprite(shed, 10, 0, 'shed');
	shed.scrollFactor.set(0.97, 0.95);

	sun = new FlxSprite();
	makeSprite(sun, 0, 0, 'sun');
	sun.scrollFactor = sunset.scrollFactor;
	sun.blend = BlendMode.ADD;
	sun.alpha = 0.3;

	tree = new FlxSprite();
	makeSprite(tree, 0, 0, 'tree');
	tree.scrollFactor.set(0.975, 0.975);

	bush = new FlxSprite();
	makeSprite(bush, -25, 0, 'bush');
	bush.scrollFactor.set(1.25, 1.25);
	bush.shader = heatShader;

	nermIllus = new FlxSprite();
	makeSprite(nermIllus, 600, 125, ((!FlxG.save.data.mainWeekBeaten ? 'aura' : 'illustration')));
	nermIllus.scale.set(0.85, 0.85);
	nermIllus.updateHitbox();
	nermIllus.scrollFactor.set(0.075, 0.075);
	nermIllus.antialiasing = true;
	nermIllus.cameras = [camBG];

	for (i in [sunset, green, fence, grass, house, shed, sun, tree, bush]) {
		i.antialiasing = true;
		var sc = 1.12;
		i.scale.set(sc, sc);
		i.updateHitbox();
		i.cameras = [camBG];
	}

	credits = new FlxText(1160, 680);
	credits.text = "Credits";
	credits.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, "center");
	credits.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	credits.borderSize = 2;
	credits.cameras = [mainCam];
	add(credits);

	creditbutton = new FlxSprite();
	makeSprite(creditbutton, 1125, 560, 'Ckey');
	creditbutton.scale.set(0.3, 0.3);
	creditbutton.cameras = [mainCam];
	add(creditbutton);
	credscl = [creditbutton.scale.x, creditbutton.scale.y];

	selectors = new FlxTypedGroup<FlxSprite>();
	add(selectors);
	selectors.cameras = [mainCam];

	lockGrp = new FlxTypedGroup<FlxSprite>();
	add(lockGrp);
	lockGrp.cameras = [mainCam];
	var selOffset = ['freeplay' => [125, 150]];
	for (i => option in options) {
		var sel:FlxSprite = new FlxSprite();
		sel.frames = Paths.getSparrowAtlas('menus/mainmenu/mItems/' + option);
		var weekBeat:Bool = FlxG.save.data.mainWeekBeaten;
		if (option == 'freeplay')
			sel.animation.addByPrefix('idle', (weekBeat ? 'basic' : 'white'), (weekBeat ? 24 : 1));
		else
			sel.animation.addByPrefix('idle', 'basic', 24);

		sel.animation.addByPrefix('selected', 'white', 1);
		sel.ID = i;
		sel.setPosition(25, 100 + (i * 200));
		var scl:Float = 0.625;
		sel.scale.set(scl, scl - (scl / 2));
		sel.updateHitbox();
		sel.scale.set(scl, scl);
		if (selOffset.exists(option))
			sel.offset.set(selOffset[option][0], selOffset[option][1]);
		sel.antialiasing = false;
		selectors.add(sel);
		var fpUnlock:Bool = !weekBeat && option == 'freeplay' ? true : false;
		if (fpUnlock) {
			var lock:FlxSprite = new FlxSprite(sel.x + (sel.width - (sel.width / 1.75)), sel.y + (sel.height / 3.5));
			lock.loadGraphic(Paths.image('menus/mainmenu/lock'));
			lock.scale.set(0.25, 0.25);
			lock.updateHitbox();
			lockGrp.add(lock);
		}
	}
	changeSelectors();
}

var newOpt:Int;

function update(elapsed:Float) {
	if (canPress) {
		updateCameraStuffs(elapsed);
		#if !NERMAL
		if (FlxG.keys.justPressed.SEVEN) {
			persistentUpdate = !(persistentDraw = true);
			openSubState(new EditorPicker());
		}
		if (controls.SWITCHMOD) {
			trace("This web build contains this mod only.");
			persistentUpdate = !(persistentDraw = true);
		}
		#end
		if (FlxG.keys.justPressed.C)
			FlxG.switchState(new ModState("nermal/ScrollingCredits"));

		for (sel in selectors) {
			if (FlxG.mouse.overlaps(sel)) {
				if (newOpt != sel.ID) {
					curSelected = newOpt = sel.ID;
					changeSelectors();
				}
				if (FlxG.mouse.justPressed)
					transitionState(options[curSelected]);
			}
		}
		if (FlxG.mouse.overlaps(creditbutton)) {
			creditbutton.scale.set(credscl[0] + 0.05, credscl[1] + 0.05);
			if (FlxG.mouse.justPressed)
				FlxG.switchState(new ModState("nermal/ScrollingCredits"));
		} else
			creditbutton.scale.set(credscl[0], credscl[1]);
		if (controls.UP_P)
			changeOption(-1);
		else if (controls.DOWN_P)
			changeOption(1);
		else if (controls.DOWN_P && controls.UP_P)
			changeOption(0);
		if (controls.ACCEPT)
			transitionState(options[curSelected]);
		if (controls.BACK)
			FlxG.switchState(new TitleState());
	}
}

function changeSelectors() {
	FlxG.sound.play(Paths.sound('click'));
	for (sel in selectors)
		sel.animation.play(sel.ID == curSelected ? 'idle' : 'selected');
}

function changeOption(cool:Int) {
	var before:Int = curSelected;
	curSelected += cool;
	if (before != curSelected) {
		if (curSelected >= options.length)
			curSelected = 0;
		if (curSelected < 0)
			curSelected = options.length - 1;
		changeSelectors();
	}
}

// spritemaking
function makeSprite(sprite:FlxSprite, x:Float, y:Float, image:Sprite, scale:Array<Float> = null) {
	sprite.loadGraphic(Paths.image('menus/mainmenu/' + image));
	sprite.scale.set((scale != null ? scale[0] : 0.85), (scale != null ? scale[1] : 0.85));
	sprite.updateHitbox();
	sprite.setPosition(x, y - 6);
	add(sprite);
	sprite.antialiasing = false;
}

function makeBackdrop(sprite:FlxBackdrop, pos:Array<Float>, image:String, velocity:Float, axes:FlxAxes) {
	sprite.loadGraphic(Paths.image('menus/mainmenu/' + image));
	sprite.repeatAxes = FlxAxes.X;
	sprite.spacing.set(0.0, 0.0);
	sprite.scale.set(0.85, 0.85);
	sprite.velocity.x = velocity;
	sprite.updateHitbox();
	sprite.setPosition(pos[0], pos[1] - 6);
	add(sprite);
}

function updateCameraStuffs(elapsed:Float) {
	var offset:Array<Float> = [-125, -50];
	var mouseIntensity:Float = 0.05;
	var cameraIntensity:Float = 0.25;
	camBG.scroll.x = FlxMath.lerp(camBG.scroll.x, FlxMath.lerp(offset[0], FlxG.mouse.screenX, mouseIntensity), cameraIntensity);
	camBG.scroll.y = FlxMath.lerp(camBG.scroll.y, FlxMath.lerp(offset[1], FlxG.mouse.screenY, mouseIntensity), cameraIntensity);
}

var lockScl:Array<Float> = [];

function transitionState(state:String) {
	canPress = false;
	for (lock in lockGrp) {
		if (options[curSelected] == 'freeplay' && !FlxG.save.data.mainWeekBeaten) {
			FlxG.sound.play(Paths.sound('lock'));
			if (lockScl.length < 1)
				lockScl = [lock.scale.x, lock.scale.y];
			lock.scale.set(lockScl[0] + 0.1, lockScl[1] + 0.1);
			lock.angle = FlxG.random.float(-30, 30);
			FlxTween.cancelTweensOf(lock);
			FlxTween.tween(lock, {"scale.x": lockScl[0], "scale.y": lockScl[1], angle: 0}, 0.1, {ease: FlxEase.quartOut});
			canPress = true;
			return;
		}
	}
	FlxG.sound.play(Paths.sound('menu/confirm'));
	for (lock in lockGrp)
		FlxTween.tween(lock, {alpha: 0}, 1, {ease: FlxEase.quartOut});
	for (selector in selectors) {
		if (selector.ID != curSelected) {
			FlxTween.tween(selector, {alpha: 0}, 1, {ease: FlxEase.quartOut});
		} else {
			var scl:Array<Float> = [selector.scale.x, selector.scale.y];

			FlxTween.tween(selector, {"scale.x": scl[0] + 0.15, "scale.y": scl[1] + 0.15}, 1, {
				ease: FlxEase.quartOut,
				onComplete: function(twn:FlxTween) {
					switch (state) {
						case 'play':
							HandyDandy.loadWeek(['nermal', 'xd', 'abuse'], 'week n', 'n1');
						case 'freeplay':
							FlxG.switchState(new FreeplayState());
						case 'options':
							FlxG.switchState(new OptionsMenu());
						default:
							trace("no menu lol");
					}
				}
			});
		}
	}
}
