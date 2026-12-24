// KEEPING THIS HERE INCASE I WANA GO BACK TO IT

import funkin.backend.MusicBeatTransition;

import flixel.addons.transition.FlxTransitionableState;
import flixel.addons.transition.FlxTransitionSprite.GraphicTransTileCircle;
import flixel.addons.transition.TransitionData;

import flixel.graphics.FlxGraphic;
import flixel.math.FlxRect;
import flixel.util.FlxColor;

static var initTrans:Bool = false;

function create(event) {
    event.cancel();

    remove(blackSpr);
	remove(transitionSprite);
    
    init();
}

function init() {
    if (!initTrans) {
        initTrans = true;

        var circle:FlxGraphic = FlxGraphic.fromClass(GraphicTransTileCircle);
		circle.persist = true;
		circle.destroyOnNoUse = false;

        FlxTransitionableState.defaultTransIn.color = FlxColor.BLACK;
        FlxTransitionableState.defaultTransIn.type = "tiles";
        FlxTransitionableState.defaultTransIn.tileData = {
            asset: circle,
            width: 32,
            height: 32
        };
        FlxTransitionableState.defaultTransIn.region = new FlxRect(0, 0, FlxG.width, FlxG.height);

        FlxTransitionableState.defaultTransOut.color = FlxColor.BLACK;
        FlxTransitionableState.defaultTransOut.type = "tiles";
        FlxTransitionableState.defaultTransOut.tileData = {
            asset: circle,
            width: 32,
            height: 32
        };
        FlxTransitionableState.defaultTransOut.region = new FlxRect(0, 0, FlxG.width, FlxG.height);
    }

    matchTransData();
    transition();
}

function matchTransData() {
    FlxTransitionableState.defaultTransIn.duration = 0.4;
    FlxTransitionableState.defaultTransIn.direction.set(1, 1);
    FlxTransitionableState.defaultTransIn.tileData.asset = getAsset();

    FlxTransitionableState.defaultTransOut.duration = 0.4;
    FlxTransitionableState.defaultTransOut.direction.set(1, 1);
    FlxTransitionableState.defaultTransOut.tileData.asset = getAsset();

    transIn = FlxTransitionableState.defaultTransIn;
    transOut = FlxTransitionableState.defaultTransOut;
}

function getAsset():FlxGraphic{
	var graphic = FlxGraphic.fromClass(cast GraphicTransTileCircle);
	graphic.persist = true;
	graphic.destroyOnNoUse = false;

	return graphic;
}

function transition() {
    var newstate = newState != null;

    if (newState != null) {
        FlxG.switchState(newState);
    }
}