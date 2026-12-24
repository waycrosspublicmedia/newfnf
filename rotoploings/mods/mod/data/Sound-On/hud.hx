import objects.VideoSprite;
import sys.FileSystem;
import substates.GameOverSubstate;
import backend.ClientPrefs;
import psychlua.LuaUtils;
import backend.MusicBeatState;
import flixel.FlxObject;
import flixel.math.FlxBasePoint;
import states.FreeplayState;


var video:VideoSprite;

var loIcon:FlxSprite;
var bfIcon:FlxSprite;

var camVideo:FlxCamera;

var ogPos = [312, 367];

function onCreate()
{
    try {
        var dummyPath:String = Paths.video('maximo');
        if (!FileSystem.exists(dummyPath)) {
            trace('VideoWarmUp: dummy video missing (' + dummyPath + '), skipping warm-up');
            return;
        }
        var dummyVideo:VideoSprite = new VideoSprite(dummyPath, true, false, false);
        if (dummyVideo.videoSprite != null) {
            dummyVideo.videoSprite.visible = false;
            if (dummyVideo.videoSprite.bitmap != null)
                dummyVideo.videoSprite.bitmap.visible = false;
        }
        game.add(dummyVideo);
        dummyVideo.play();
        trace('VideoWarmUp: primed VLC decoder pipeline (self-destroys on end)');
    } catch (e:Dynamic) {
        trace('VideoWarmUp: warm-up skipped (' + e + ')');
    }

    camVideo = new FlxCamera();
    camVideo.bgColor = 0x0;

    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.remove(camOther, false);
    FlxG.cameras.add(camVideo, false);
    FlxG.cameras.add(camHUD, false);
    FlxG.cameras.add(camOther, false);

    camFollow.setPosition(600, -800);
    FlxG.camera.snapToTarget();

    video = startVideo("cinematic-lo", true, false, false, false, camVideo);
}

function onCreatePost()
{
    GameOverSubstate.characterName = "bf-dead-lo";

    for(i in [game.timeBar, game.timeTxt, game.comboGroup, game.grpNoteSplashes, game.iconP1, game.iconP2])
        i.visible = false;

    var lusi = new FlxSprite(490, 80);
    lusi.frames = Paths.getSparrowAtlas("game/backgrounds/tobal/lalusi");
    lusi.animation.addByPrefix("idle", "lalusi", 24, true);
    lusi.animation.play("idle");
    lusi.scrollFactor.set(0.8, 0.8);
    addBehindDad(lusi);

    loIcon = new FlxSprite(FlxG.width, FlxG.height);
    loIcon.frames = Paths.getSparrowAtlas("game/hud/tobalin/lo");
    loIcon.animation.addByPrefix("normal", "lo chill", 24, true);
    loIcon.animation.addByPrefix("muereperra", "lo mad", 24, true);
    loIcon.camera = camHUD;
    loIcon.scale.set(0.6, 0.6);
    loIcon.updateHitbox();
    insert(0, loIcon);

    loIcon.x -= loIcon.width + 20;
    loIcon.y -= loIcon.height + 20;

    bfIcon = new FlxSprite(20, FlxG.height);
    bfIcon.frames = Paths.getSparrowAtlas("game/hud/tobalin/boyfrien");
    bfIcon.animation.addByPrefix("normal", "bf chill", 24, true);
    bfIcon.animation.addByPrefix("muereperra", "bf mad", 24, true);
    bfIcon.camera = camHUD;
    bfIcon.scale.set(0.6, 0.6);
    bfIcon.updateHitbox();
    insert(0, bfIcon);

    bfIcon.y -= bfIcon.height + 20;
    camHUD.alpha = 0;

    if(ClientPrefs.data.downScroll)
    {
        bfIcon.y = loIcon.y = 20;
    }
}

function onStepHit()
{
    switch(curStep)
    {
        case 78:
            video.play();
        case 128:
            FlxTween.tween(camHUD, {alpha: 1}, 2);
    }

    if(curStep > 164)
        camHUD.alpha = 1;
}

function onUpdatePost(e)
{
    bfIcon.animation.play((game.health > 0.5) ? "normal" : "muereperra");
    loIcon.animation.play((game.health < 1.5) ? "normal" : "muereperra");

    dad.setPosition(FlxMath.lerp(ogPos[0], dad.x, Math.exp(-e * 20)), FlxMath.lerp(ogPos[1], dad.y, Math.exp(-e * 20)));
}

var coso = 30;

function opponentNoteHit(note){ 
    if(note.isSustainNote)
        return;

    switch(note.noteData)
    {
        case 0:
            dad.x -= coso;
        case 1:
            dad.y += coso;
        case 2:
            dad.y -= coso;
        case 3:
            dad.x += coso;
    }
}

function onEvent(e, value1, value2)
{
    switch(e)
    {
        case "(STEPS) Target Camera":
            var value1Parts:Array<String> = value1.split(',');
            var target:String = value1Parts[0].toLowerCase();

            switch(target)
            {
                case 'bf' | 'boyfriend':
                    game.callOnScripts('onMoveCamera', ['boyfriend']);
                case 'dad' | 'opponent':
                    game.callOnScripts('onMoveCamera', ['dad']);
                case 'gf' | 'girlfriend':
                    game.callOnScripts('onMoveCamera', ['gf']);
            }
    }
}