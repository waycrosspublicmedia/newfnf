import flixel.effects.FlxFlicker;
import flixel.addons.effects.FlxTrail;
import Xml;

var bg;
var story;
var freeplay;
var modething;
var curSelected = 0;
var origin = 0;
var select = false;
var trail;

function postCreate() {
    bg = new FunkinSprite().makeSolid(1280, 720, 0xFF000000);
    bg.alpha = 0.001;
    add(bg);

    modething = new FunkinSprite().loadGraphic(Paths.image('menus/select/selector'));
    modething.setGraphicSize(1280, 720);
    modething.screenCenter();
    origin = modething.x;
    modething.alpha = 0.001;
    modething.x -= (1280 * 1.5);
    add(modething);

    trail = new FlxTrail(new FlxSprite().makeSolid(1, 1, 0xFFFFFFFF));
    add(trail);

    story = new FunkinSprite().loadGraphic(Paths.image('menus/select/story'));
    story.setGraphicSize(1280, 720);
    story.screenCenter();
    story.alpha = 0.001;
    story.x -= 1280;
    add(story);

    freeplay = new FunkinSprite().loadGraphic(Paths.image('menus/select/freeplay'));
    freeplay.setGraphicSize(1280, 720);
    freeplay.screenCenter();
    freeplay.alpha = 0.001;
    freeplay.x -= 1280;
    add(freeplay);

    for (i=>r in [modething, story, freeplay])
        FlxTween.tween(r, {x: origin}, 0.15 * (i + 2), {ease: FlxEase.backOut, onComplete: function(twn:FlxTween) {
            if (i == 2) {
                trail.target = modething;
                select = true;
                FlxTween.tween(modething, {alpha: 1}, 0.6);
            }
        }});

    for (t in [bg, story, freeplay])
        FlxTween.tween(t, {alpha: t == bg ? 0.6 : 1}, 0.2);

    changeSelection(0);
}

// Web port: taps
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { webTapX = FlxG.mouse.screenX; webTapY = FlxG.mouse.screenY; }
	return FlxG.mouse.justReleased && Math.abs(FlxG.mouse.screenX - webTapX) < 12 && Math.abs(FlxG.mouse.screenY - webTapY) < 12;
}

function update() {
    var webPick = false;
    if (webTapped() && select) { // Web port: tap a side to choose it
        var side = FlxG.mouse.screenX < FlxG.width / 2 ? 1 : 0;
        curSelected = side; changeSelection(0, true);
        webPick = true;
    }
    if (select) {
        if (controls.LEFT_P)
            changeSelection(-1);
        if (controls.RIGHT_P)
            changeSelection(1);
        if (controls.ACCEPT || webPick) {
            remove(trail);
            select = false;
            var isFreeplay = curSelected == 0;

            FlxG.sound.play(Paths.sound('select'));

            FlxTween.tween(!isFreeplay ? freeplay : story, {alpha: 0}, 1);

            FlxFlicker.flicker(isFreeplay ? freeplay : story, 1, Options.flashingMenu ? 0.06 : 0.15, false, false, function(f:FlxFlicker) {
                if (isFreeplay)
					FlxG.switchState(new FreeplayState());
				else {
					var xml:Xml = Xml.parse(Assets.getText(Paths.xml('weeks/weeks/holiday'))).firstElement();
					PlayState.loadWeek({
						name: 'holiday',
						id: '',
						sprite: '',
						chars: [],
						songs: [for (stupid in xml.elementsNamed('song')) {name: stupidShitFromAccess(stupid), hide: false}],
						difficulties: ['normal']
					}, 'normal');
					FlxG.switchState(new PlayState());
				}
            });
        }

        if (controls.BACK) {
            trail.visible = false;
            for (t in [bg, modething, story, freeplay])
                FlxTween.tween(t, {alpha: 0}, 0.2, {onComplete: function(t:FlxTween) {
                    remove(trail);
                    FlxG.state.stateScript.set('canNotSelect', false);
                    close();
                }});
        }
    }
}

// :/
function stupidShitFromAccess(xml:Xml) {
	var it = xml.iterator();
	if (!it.hasNext())
		throw name + " does not have data";
	var v = it.next();
	if (it.hasNext()) {
		var n = it.next();
		if (v.nodeType == Xml.PCData && n.nodeType == Xml.CData && StringTools.trim(v.nodeValue) == "") {
			if (!it.hasNext())
				return n.nodeValue;
			var n2 = it.next();
			if (n2.nodeType == Xml.PCData && StringTools.trim(n2.nodeValue) == "" && !it.hasNext())
				return n.nodeValue;
		}
		throw name + " does not only have data";
	}
	if (v.nodeType != Xml.PCData && v.nodeType != Xml.CData)
		throw name + " does not have data";
	return v.nodeValue;
}

function changeSelection(indent:Int, ?exact:Bool) {
    if (indent != 0) FlxG.sound.play(Paths.sound('scroll'), 1.2);
    curSelected += indent;
    if (exact != true) curSelected = curSelected > 1 ? 0 : curSelected < 0 ? 1 : 1;

    FlxTween.cancelTweensOf(modething, ['x', 'y']);
    FlxTween.tween(modething, {x: curSelected > 0 ? origin : 185}, 0.2, {ease: FlxEase.quadOut});
}