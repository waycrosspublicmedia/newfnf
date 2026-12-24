import objects.VideoSprite;
import backend.ClientPrefs;

var video:VideoSprite;
var camVideo:FlxCamera;

var sherp = game.createRuntimeShader("sherpesgay");

var b:Bool = false;
var screen:FlxSprite;

function onCreate()
{
    sherp.setFloat("WIDTH", 0);
    sherp.setFloatArray("COLOR", [1.0, 1.0, 1.0, 1.0]);

    try {
        var dummyPath:String = Paths.video('bglow');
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
    camGame.bgColor = 0x0;

    FlxG.cameras.remove(camGame, false);
    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.remove(camOther, false);
    FlxG.cameras.add(camVideo, false);
    FlxG.cameras.add(camGame, true);
    FlxG.cameras.add(camHUD, false);
    FlxG.cameras.add(camOther, false);

    video = startVideo("bglow", true, false, false, false, camVideo);

    for(cam in [camGame, camHUD])
        cam.fade(0xFF000000, 10, true);

    var bla1:FlxSprite = new FlxSprite().makeGraphic(160, FlxG.height, FlxColor.BLACK);
    bla1.cameras = [camOther];
    add(bla1);

    var bla2:FlxSprite = new FlxSprite(FlxG.width - 160, 0).makeGraphic(160, FlxG.height, FlxColor.BLACK);
    bla2.cameras = [camOther];
    add(bla2);

    screen = new FlxSprite(100, 0).loadGraphic(Paths.image("rrrrr"));
    screen.scale.set(1.25, 1.07);
    screen.updateHitbox();
    screen.cameras = [camOther];
    screen.y -= FlxG.height;
    add(screen);
}

function onCreatePost()
{
    for(i in [game.timeBar, game.timeTxt, game.comboGroup, game.grpNoteSplashes, game.iconP1, game.iconP2])
        i.visible = false;

    game.healthBar.setColors(FlxColor.BLACK, FlxColor.WHITE);
}

function onUpdate(elapsed){
    scoreTxt.text = "Score: "+game.songScore+" | Misses: "+game.songMisses;
}

var coso = 0;
function onUpdatePost(elapsed)
{
    coso = coso + elapsed;
    sherp.setFloat("iTime", coso);
}

function onSongStart()
{
    video.play();
}

function onBeatHit(){
    if (b && curBeat % 2 == 0){
        var dad:FlxSprite = new FlxSprite(game.dad.x - 50, game.dad.y - 149).loadGraphic(game.dad.graphic);
        dad.frames.frames = game.dad.frames.frames;
        dad.animation.copyFrom(game.dad.animation);
        dad.colorTransform.color = 0xFFFFFFFF;
        dad.alpha = 1;
        add(dad);

        FlxTween.tween(dad.scale, {x: 1.3, y: 1.3}, 0.8, {ease: FlxEase.cubeOut});
        FlxTween.tween(dad, {alpha: 0}, 1.2, {ease: FlxEase.cubeOut, onComplete: ()->{
            dad.destroy();
        }});

        var bf:FlxSprite = new FlxSprite(game.boyfriend.x - 140, game.boyfriend.y + 96).loadGraphic(game.boyfriend.graphic);
        bf.frames.frames = game.boyfriend.frames.frames;
        bf.animation.copyFrom(game.boyfriend.animation);
        bf.colorTransform.color = 0xFFFFFFFF;
        bf.alpha = 1;
        add(bf);

        FlxTween.tween(bf.scale, {x: 1.1, y: 1.1}, 0.8, {ease: FlxEase.cubeOut});
        FlxTween.tween(bf, {alpha: 0}, 1.2, {ease: FlxEase.cubeOut, onComplete: ()->{
            bf.destroy();
        }});
    }
}

function onStepHit() //sherp.setFloat("WIDTH", 0);
{
    switch(curStep)
    {
        case 506:
            for(char in [dad, boyfriend]){
                FlxTween.color(char, (Conductor.stepCrochet / 1000) * 6, 0xFFFFFFFF, 0xFF000000);
                char.shader = sherp;
            }

            b = true;

            tweenShaderFloat(sherp, "WIDTH", 2, (Conductor.stepCrochet / 1000) * 6);
        case 768:
            for(char in [dad, boyfriend]){
                    FlxTween.color(char, (Conductor.stepCrochet / 1000) * 6, 0xFF000000, 0xFFFFFFFF);
                    char.shader = null;
                }

                b = false;

                tweenShaderFloat(sherp, "WIDTH", 0, (Conductor.stepCrochet / 1000) * 6);
        case 930:
            camGame.alpha = 0;
            camVideo.alpha = 0;
            camHUD.alpha = 0;

            FlxTween.tween(screen, {y: 0}, 1, {ease: FlxEase.bounceOut});
    }

    if(video != null)
        if((Std.int(FlxG.sound.music.time) - video.getTime()) > 1000)
            video.videoSprite.bitmap.time = Std.int(FlxG.sound.music.time);
}

function tweenShaderFloat(shader, param, value, duration, ?delay = 0)
{
    FlxTween.num(shader.getFloat(param), value, duration, {startDelay: delay, ease: FlxEase.smoothStepInOut}, function(num) { 
        shader.setFloat(param, num);
    });
}