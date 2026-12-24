public var donutScales:Array<Float> = [0.55, 0.6, 0.53, 0.78, 0.93, 1];
public var rainingDonuts:Bool = false;

function beatHit(beat:Int) {
    switch (beat) {
        case 344:
            rainingDonuts = true;
            donutRain();
        case 431:
            rainingDonuts = false;
    }
}

function donutRain() {
    if (!rainingDonuts) return;

    var donutWow = new FlxSprite(FlxG.random.float(-100, 1280), -250);
    donutWow.acceleration.y = FlxG.random.float(75, 350);
    donutWow.frames = Paths.getSparrowAtlas("donutSpin");
    donutWow.animation.addByPrefix("idle", "spin", 12, true);
    donutWow.setGraphicSize(donutWow.width * FlxG.random.float(0.5, 0.75));
    donutWow.angle = FlxG.random.int(0, 360);
    donutWow.animation.play("idle", true);
    donutWow.alpha = 0.875;
    donutWow.cameras = [camHUD];
    insert(0, donutWow);

    new FlxTimer().start(FlxG.random.float(0.065, 0.375), function(_) {
        donutRain();
    });
}
