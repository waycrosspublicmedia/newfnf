import flixel.text.FlxText.FlxTextBorderStyle;
import lime.util.Assets;
import openfl.utils.Assets as OAssets;
import haxe.Json;
import flixel.addons.display.FlxBackdrop;
import funkin.backend.MusicBeatState;

var stripes:FlxBackdrop;
var bg, border, character, desc:FunkinSprite;
var thepeeps:Array<{name:String, role:String, text:Array<String>}> = [];
var curSelected:Int = 0;
var stupidText:Array<FunkinText> = [];
var descTxts:Array<FunkinText> = [];
var nameTxt:FunkinText;

function create() {
	CoolUtil.playMenuSong(true);

	FlxG.camera.bgColor = 0xFFC9FAFF;

	FlxG.camera.scroll.x = -FlxG.width;
	FlxTween.tween(FlxG.camera.scroll, {x: 0}, 1, {ease: FlxEase.cubeOut});

	thepeeps = Json.parse(Assets.getText(Paths.json('credits'))).credits;

	bg = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFFFFFFFF);
	bg.scrollFactor.set();
	add(bg);

	stripes = new FlxBackdrop(null, FlxAxes.XY, 250, -300).makeGraphic(100, 1000, 0xFFFFFFFF);
	stripes.angle = 45;
	stripes.velocity.set(100, 100);
	stripes.scale.set(0.5, 0.5);
	stripes.updateHitbox();
	stripes.scrollFactor.set();
	add(stripes);

	FlxTween.color(bg, 1, 0xFFC9FAFF, 0xFFFFE1C9, {ease: FlxEase.cubeInOut});
	FlxTween.color(stripes, 1, 0xFF6097CF, 0xFFCF8960, {ease: FlxEase.cubeInOut});

	character = new FunkinSprite().makeSolid(1, 1, 0xFFFFFFFF);
	add(character);

	desc = new FunkinSprite().loadGraphic(Paths.image('menus/credits/desc'));
	desc.scale.set(0.5, 0.5);
	desc.updateHitbox();
	desc.setPosition(FlxG.width-desc.width, FlxG.height-desc.height);
	add(desc);

	nameBar = new FunkinSprite().loadGraphic(Paths.image('menus/freeplay/creditsbar'));
	nameBar.scale.set(FlxG.width/nameBar.width, FlxG.height/nameBar.height);
	nameBar.updateHitbox();
	nameBar.flipX = true;
	add(nameBar);

	nameTxt = new FunkinText(765, 90, FlxG.width - 150, thepeeps[curSelected].name);
	nameTxt.setFormat(Paths.font('black.otf'), 40);
	nameTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
	add(nameTxt);

	border = new FunkinSprite().loadGraphic(Paths.image('menus/title/border'));
	border.scale.set(FlxG.width / border.width, FlxG.height / border.height);
	border.updateHitbox();
	border.scrollFactor.set();
	border.zoomFactor = 0;
	add(border);

    // good to know that I can preload shenanigans in codename - InvertZ
    for (sec in thepeeps)
        if (!(OAssets.cache.getBitmapData(sec.name)))
            OAssets.cache.setBitmapData(sec.name, (new FlxSprite().loadGraphic(Paths.image('menus/credits/renders/' + sec.name))));

	reloadCharacter(curSelected);
}

function reloadCharacter(index:Int) {
	if (thepeeps[index] != null) {
		for (i in descTxts)
			remove(i);
		
		for (i => line in thepeeps[curSelected].text) {
			var txt = new FunkinText(desc.x + 222 - (16*i), desc.y + 50 + (25*i), 700, line);
			txt.setFormat(Paths.font('black.otf'), 16);
			add(txt);
			descTxts.push(txt);
		}

		nameTxt.text = thepeeps[curSelected].name;

		character.loadGraphic(Paths.image('menus/credits/renders/' + thepeeps[index].name));
		character.scale.set(0.6, 0.6);
		character.screenCenter();
        character.x -= 200;
		character.color = 0xFFFFE0C6;

        switch (thepeeps[index].name) {
            default:
                character.offset.set();
            case 'Zozerkul':
                character.offset.set(-40, 0);
            case 'SlimeyBrooke':
                character.offset.set(-38, 0);
			case 'CheeseWithCake':
				character.offset.set(-200, -5);
        }

		FlxTween.cancelTweensOf(character, ['color']);
		FlxTween.color(character, 0.3, character.color, 0xFFFFFFFF);
	}
}

// Web port: taps
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { webTapX = FlxG.mouse.screenX; webTapY = FlxG.mouse.screenY; }
	return FlxG.mouse.justReleased && Math.abs(FlxG.mouse.screenX - webTapX) < 12 && Math.abs(FlxG.mouse.screenY - webTapY) < 12;
}

function update(elapsed:Float) {
	if (webTapped()) changeSelection(FlxG.mouse.screenX < FlxG.width / 2 ? -1 : 1);
	if (controls.UP_P || controls.LEFT_P)
		changeSelection(-1);
	if (controls.DOWN_P || controls.RIGHT_P)
		changeSelection(1);
    if (controls.BACK) {
		FlxTween.tween(FlxG.camera.scroll, {x: -FlxG.width}, 1, {ease: FlxEase.cubeIn, onComplete: () -> {
			MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
			comeInFromRight = true;
			FlxG.switchState(new ModState('menus/MainMenu'));
		}});
		FlxTween.color(bg, 1, 0xFFFFE1C9, 0xFFC9FAFF, {ease: FlxEase.cubeInOut});
		FlxTween.color(stripes, 1, 0xFFCF8960, 0xFF6097CF, {ease: FlxEase.cubeInOut});
	}
}

function changeSelection(indent:Int) {
	var len = thepeeps.length - 1;
	if (indent != 0)
		FlxG.sound.play(Paths.sound('scroll'), 1.2);
	curSelected = curSelected + indent > len ? 0 : curSelected + indent < 0 ? len : curSelected + indent;
	reloadCharacter(curSelected);
}

function onDestroy()
	FlxG.camera.bgColor = 0xFF000000;
