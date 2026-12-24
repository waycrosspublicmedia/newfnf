function create() {
    playMenuMusic(null);
}

function postCreate() {
    forceTrans = true;
    
    window.title = PlayState.SONG.meta.displayName;
    if (PlayState.SONG.meta.artist != null)
        window.title += ' | ' + PlayState.SONG.meta.artist;

    new FlxTimer().start(0.001, function(_) {
        cinematicBarManager();
    });
}

var barTop:FlxSprite;
var barBottom:FlxSprite;

public static var camCinematics:FlxCamera;

function cinematicBarManager() {
    camCinematics = new FlxCamera();
    camCinematics.bgColor = 0;
    
    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.add(camCinematics, false);
    FlxG.cameras.add(camHUD, false);

    barTop = new FlxSprite(0, -FlxG.height).makeSolid(FlxG.width * 2, FlxG.height, FlxColor.BLACK);
    barBottom = new FlxSprite(0, FlxG.height).makeSolid(FlxG.width * 2, FlxG.height, FlxColor.BLACK);

    for (bars in [barTop, barBottom]) {
        bars.cameras = [camCinematics];
        bars.screenCenter(FlxAxes.X);
        add(bars);
    }

    if (PlayState.SONG.meta.displayName.toLowerCase() != "aethos") cinematicBars(true, 0.001, 12);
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