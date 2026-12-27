import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.group.FlxSpriteGroup;

var funGroup:FlxSpriteGroup;
var songBar:FunkinSprite;
var songTxt, creditsTxt:FunkinText;

function postCreate() {
	funGroup = new FlxSpriteGroup(-FlxG.width);
	funGroup.cameras = [camHUD];
	add(funGroup);

	songBar = new FunkinSprite().loadGraphic(Paths.image('menus/pause/songbar'));
	songBar.scale.set(FlxG.width/songBar.width, FlxG.height/songBar.height);
	songBar.updateHitbox();
	if (downscroll) songBar.y = 445; // Web port: the bar goes with its text
	funGroup.add(songBar);

	songTxt = new FunkinText(116, (downscroll ? FlxG.height - 225 : 50), 500, PlayState.SONG.meta.name);
	songTxt.setFormat(Paths.font('black.otf'), 69);
	songTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
	webFitTitle(songTxt, downscroll ? 529 : 84);
	funGroup.add(songTxt);

	var stupid:Array<String> = CoolUtil.coolTextFile(Paths.file('data/freeplaySonglist.txt'));
	var ass:String = '';
	for (dumb in stupid) {
		if (dumb.split('--')[0] == PlayState.SONG.meta.name.toLowerCase()) {
			ass = dumb.split('--')[1];
			break;
		}
	}

	creditsTxt = new FunkinText(116, 178, 500, 'BY: ' + ass);
	creditsTxt.setFormat(Paths.font('light.otf'), 40);
	creditsTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 5);
	if (downscroll) creditsTxt.y = 523 - creditsTxt.height;
	funGroup.add(creditsTxt);
}

// Web port: a long title gets smaller until it fits the bar on one line, instead of wrapping out of it.
function webFitTitle(txt:FunkinText, barTop:Float) {
	txt.wordWrap = false;
	txt.fieldWidth = 0;
	while (txt.width > 480 && txt.size > 24) txt.size -= 2;
	txt.y = barTop + (88 - txt.height) / 2;
}

function onSongStart()
	FlxTween.tween(funGroup, {x: 0}, 0.5, {ease: FlxEase.cubeOut, onComplete: () -> {
		FlxTween.tween(funGroup, {x: -FlxG.width}, 0.5, {ease: FlxEase.cubeIn, startDelay: 1, onComplete: () -> {remove(funGroup);}});
	}});