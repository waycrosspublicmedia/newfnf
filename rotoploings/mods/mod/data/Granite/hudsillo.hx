import psychlua.LuaUtils;
import backend.MusicBeatState;
import flixel.FlxObject;
import flixel.math.FlxBasePoint;
import states.FreeplayState;

import flixel.ui.FlxBar;
import backend.ClientPrefs;

var barBG:FlxSprite;
var shade:FlxSprite;

var bar:FlxBar;

var totalHits = 0;
var notesCount = 0;

function onCreatePost()
{
    for (bye in [game.iconP1, game.iconP2, game.healthBar, game.comboGroup,game.timeBar,game.scoreTxt])
        bye.alpha = 0;

    barBG = new FlxSprite(0, FlxG.height).loadGraphic(Paths.image("game/hud/granite/bg"));
    barBG.screenCenter(0x01);
    barBG.camera = camHUD;
    barBG.y -= barBG.height + 20;
    insert(0, barBG);

    if(ClientPrefs.data.downScroll)
        barBG.y = 0;

    for(i in 0...game.unspawnNotes.length)
    {
        if(game.unspawnNotes[i].mustPress && !game.unspawnNotes[i].isSustainNote)
            notesCount = notesCount + 1;
    }

    bar = new FlxBar(0, barBG.y + 85, Type.resolveEnum("flixel.ui.FlxBarFillDirection").LEFT_TO_RIGHT, barBG.width - 50, barBG.height - 135, game, "totalNotesHit", 0, notesCount - 10);
    bar.createFilledBar(0xFF877B45, 0xFFFAE37F);
    bar.screenCenter(0x01);
    bar.camera = camHUD;
    insert(0, bar);

    shade = new FlxSprite(barBG.x, barBG.y).loadGraphic(Paths.image("game/hud/granite/shade"));
    shade.screenCenter(0x01);
    shade.camera = camHUD;
    insert(2, shade);
}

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
        video = game.startVideo("granitedie", true, false, false, true, camOther);
        video.finishCallback = function()
        {
            FlxG.camera.visible = false;
            MusicBeatState.resetState();
        };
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
    }
}