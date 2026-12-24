import funkin.game.cutscenes.VideoCutscene;

var overlay:FlxSprite;
var overlayCam:FlxCamera;

function postCreate() {
    overlayCam = new FlxCamera(0, 0, FlxG.width, FlxG.height, 1);
    overlayCam.bgColor = FlxColor.TRANSPARENT;
    FlxG.cameras.add(overlayCam, false);

    overlay = new FlxSprite(-FlxG.width).makeGraphic(FlxG.width * 2.5,FlxG.height * 2.5,0xFF000000);
    overlay.cameras = [overlayCam];
    add(overlay);

    var video:VideoCutscene = new VideoCutscene(Paths.video("intro_cutscene"), function() {
            remove(overlay);
            FlxG.cameras.remove(overlayCam);
            PlayState.seenCutscene = true;
            startCountdown();
        }
    );
    openSubState(video);
}

function onStartCountdown(event:CancellableEvent) {
    if (!PlayState.seenCutscene)
        event.cancel();
}