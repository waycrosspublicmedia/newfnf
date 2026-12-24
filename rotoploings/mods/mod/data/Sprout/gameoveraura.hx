import psychlua.LuaUtils;
import backend.MusicBeatState;
import flixel.FlxObject;
import flixel.math.FlxBasePoint;
import states.FreeplayState;

function onGameOver()
{
    FlxG.animationTimeScale = 1;
    boyfriend.stunned = true;
    PlayState.deathCounter++;

    game.paused = true;
    game.canResync = false;
    game.canPause = false;

    game.persistentUpdate = false;
    game.persistentDraw = false;
    FlxTimer.globalManager.clear();
    FlxTween.globalManager.clear();
    FlxG.camera.setFilters([]);

    vocals.stop();
    opponentVocals.stop();
    FlxG.sound.music.stop();

    game.isDead = true;

    CustomSubstate.openCustomSubstate('GAMEOVERSIGMA', true);

    return LuaUtils.Function_Stop;
}

var camFollow:FlxObject;

function onCustomSubstateCreate(n){
    if(n == 'GAMEOVERSIGMA'){
        FlxG.camera.zoom = 0.2;
        FlxG.camera.flash(0xFF990000, 2);

        for(i in [game.getLuaObject("base"), game.getLuaObject("sprout")])
            if(i.alpha > 0)
                FlxTween.color(i, 2, 0xFFFFFFFF, 0xFF990000, {ease: FlxEase.expoOut});

        FlxG.sound.playMusic(Paths.music("sproutgameover"));

        for(objs in [game.getLuaObject("sprite1"), game.getLuaObject("circulo")])
                FlxTween.color(objs, 2, 0xFFFFFFFF, 0xFF000000, {ease: FlxEase.expoOut});

        camHUD.visible = false;

        PlayState.instance.boyfriend.visible = false;
        PlayState.instance.dad.visible = false;

        var boyfriend = new Character(PlayState.instance.boyfriend.x, PlayState.instance.boyfriend.y, "mia200", true);
        boyfriend.camera = camGame;
        boyfriend.skipDance = true;
		CustomSubstate.instance.add(boyfriend);

        var dad = new Character(PlayState.instance.dad.x, PlayState.instance.dad.y - 50, "leche200", false);
        dad.camera = camGame;
        dad.skipDance = true;
		CustomSubstate.instance.add(dad);

        dad.playAnim("die");
        boyfriend.playAnim("die");

        camFollow = new FlxObject(0, 0, 1, 1);
		camFollow.setPosition(600, 300);

		FlxG.camera.focusOn(new FlxBasePoint(FlxG.camera.scroll.x + (FlxG.camera.width / 2), FlxG.camera.scroll.y + (FlxG.camera.height / 2)));
		FlxG.camera.follow(camFollow, "lockon", 0.5);
		add(camFollow);

        FlxTween.tween(camFollow, {y: 400}, 4, {ease: FlxEase.expoInOut});
    }
}

function onCustomSubstateUpdatePost(n){
    if(n == "GAMEOVERSIGMA")
    {
        if(controls.BACK)
        {
            FlxG.camera.visible = false;
            FlxG.sound.music.stop();
            PlayState.deathCounter = 0;
            PlayState.seenCutscene = false;
            PlayState.chartingMode = false;

            MusicBeatState.switchState(new FreeplayState());
            FlxG.sound.playMusic(Paths.music('freakyMenu'));
        }

        if(controls.ACCEPT)
        {
            FlxG.sound.music.stop();
            FlxG.sound.play(Paths.music("sproutrecover"));

            FlxG.camera.fade(0xFF000000, 4, false, function(){
                MusicBeatState.resetState();
            });
        }
    }
}