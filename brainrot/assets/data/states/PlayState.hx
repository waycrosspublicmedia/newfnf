introLength = 0;

function postCreate() {
    remove(comboGroup);
    cinematicBarManager();

    for(strumLine in strumLines.members) {
        for(strum in strumLine.members)
            strum.x -= 50;
    }
}

var barTop:FlxSprite;
var barBottom:FlxSprite;

function cinematicBarManager() {
    barTop = new FlxSprite(0, -FlxG.height).makeSolid(FlxG.width * 2, FlxG.height, FlxColor.BLACK);
    barBottom = new FlxSprite(0, FlxG.height).makeSolid(FlxG.width * 2, FlxG.height, FlxColor.BLACK);

    for (bars in [barTop, barBottom]) {
        bars.camera = camHUD;
        bars.screenCenter(0x01);
        insert(0, bars);
    }

    cinematicBars(true, 0.001, 14);
}

public static function cinematicBars(show:Bool = false, ?time:Float = 1, ?position:Float = 3.35) {
    FlxTween.cancelTweensOf(barTop);
    FlxTween.cancelTweensOf(barBottom);

    if (show) {
        FlxTween.tween(barTop, {y: -FlxG.height + ((FlxG.height / 2) / position)}, time, {ease: FlxEase.quadOut});
        FlxTween.tween(barBottom, {y: FlxG.height - ((FlxG.height / 2) / position)}, time, {ease: FlxEase.quadOut});
    } else {
        FlxTween.tween(barTop, {y: -FlxG.height}, time, {ease: FlxEase.quadOut});
        FlxTween.tween(barBottom, {y: FlxG.height}, time, {ease: FlxEase.quadOut});
    }
}