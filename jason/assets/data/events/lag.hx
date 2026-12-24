var window = Application.current.window;
var fpsCrazy:Bool = false;
var defaultFps:Int;

var musicTime:Float;
var startPibby:Bool = false;
var moshshit:Float = 0;
var moshing = new CustomShader("meltGlitch");
moshing.meltPresence = 0;
var dieCam = new FlxCamera();

function postCreate(){
	defaultFps = window.frameRate;
}

function create(){
    FlxG.cameras.add(dieCam, false).bgColor = 0;
}

function setSongVolume(v:Float){
    if(inst!=null)inst.volume=v;
    if(vocals!=null) vocals.volume=v;
    for(strumLine in strumLines.members)if(strumLine.vocals!=null)strumLine.vocals.volume=v;
}

function onEvent(event) {
    if (event.event.name == "lag")
    {
        window.title = "";
        musicTime ??= inst.time;
        startPibby = true;
        canPause = false;
        if(Options.gameplayShaders)FlxG.game.addShader(moshing);
        new FlxTimer().start(2.5, () -> { FlxG.sound.play(Paths.sound('glitch'+FlxG.random.int(1,2)), 2.5); });

        FlxTween.num(1, 0, 5.25, {ease: FlxEase.linear}, (v:Float) -> { setSongVolume(v); });

        var transition = FlxG.sound.load(Paths.sound('transition'));
        var len:Float = transition.length / 1000;
        new FlxTimer().start(Math.max(0, 5.25 - len), () -> {
            transition.play();
            camZooming = false;
            FlxTween.tween(camGame, {zoom: camGame.zoom * 3}, len, {ease: FlxEase.expoIn});
        });
        new FlxTimer().start(5.25, () -> { 
            setSongVolume(0);
            for (camera in FlxG.cameras.list) camera.visible = false;
            moshing.meltPresence = 0;
            
            PlayState.isStoryMode = PlayState.chartingMode = PlayState.opponentMode = coopMode = false;
		    PlayState.loadSong("KADE", 'hard');
		    FlxG.switchState(new PlayState());
        });
    }
}

function beatHit(){
    if (!startPibby) return;
    if(inst!=null && inst.length>0)inst.time=musicTime;
    if(vocals!=null && vocals.length>0)vocals.time=musicTime;
    for(strumLine in strumLines.members)if(strumLine.vocals!=null && strumLine.vocals.length>0)strumLine.vocals.time=musicTime;
    if(Options.gameplayShaders){
        moshshit += 0.025;
        moshing.meltPresence = moshshit;
    }
}

function destroy(){
    if(Options.gameplayShaders)FlxG.game.removeShader(moshing);
}