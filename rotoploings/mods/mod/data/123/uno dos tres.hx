import flixel.math.FlxBasePoint;
import backend.ClientPrefs;

var healthBarbege:FlxSprite;
var fxCam:FlxCamera;
var shader;

function onSpawnNote(note) {
    for (note in notes) {
      if (!note.mustPress) {
        note.camera = fxCam;
        note.scrollFactor.set(0.85, 0.85);
      }
    }
}

var upBar; var downBar;
var barsCam:FlxCamera;

function onCreatePost()
{
    fxCam = new FlxCamera();
    fxCam.bgColor = 0x0;

    barsCam = new FlxCamera();
    barsCam.bgColor = 0x0;

    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.remove(camOther, false);
    FlxG.cameras.remove(camGame, false);

    FlxG.cameras.add(fxCam, false);
    FlxG.cameras.add(camGame, true);
    FlxG.cameras.add(barsCam, false);
    FlxG.cameras.add(camHUD, false);
    FlxG.cameras.add(camOther, false);

    for (bye in [game.comboGroup,game.timeBar,game.scoreTxt])
        bye.alpha = 0;

    FlxG.camera.bgColor = 0x0;

    game.healthBar.bg.alpha = 0;
    game.healthBar.y += 10;

    if(ClientPrefs.data.downScroll)
        game.healthBar.y -= 50;

    game.healthBar.scale.set(0.9, 1.6);
    game.healthBar.screenCenter(0x01);

    healthBarbege = new FlxSprite(10, game.healthBar.y - 68).loadGraphic(Paths.image("game/hud/123/healthbar"));
    healthBarbege.camera = camHUD;
    healthBarbege.scale.set(0.8, 0.8);
    healthBarbege.updateHitbox();
    healthBarbege.antialiasing = true;
    insert(members.indexOf(healthBar) + 14, healthBarbege);

    healthBarbege.screenCenter(0x01);

    for(icon in [game.iconP1, game.iconP2])
    {
        remove(icon);
        insert(members.indexOf(healthBarbege) + 1,icon);
    }

    for(i in [game.getLuaObject("sprite2"), game.getLuaObject("sprite1")])
        i.camera = fxCam;

    camFollow.setPosition(650, 500);
    camGame.zoom = defaultCamZoom = 0.8;
    camGame.snapToTarget();

    game.isCameraOnForcedPos = true;
    camHUD.alpha = 0;

    upBar = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF000000);
    upBar.camera = barsCam;
    add(upBar);

    downBar = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF000000);
    downBar.camera = barsCam;
    add(downBar);
}

function onSongStart()
{
    FlxTween.tween(upBar, {y: -670}, (Conductor.stepCrochet / 1000) * 32, {ease: FlxEase.expoOut});
    FlxTween.tween(downBar, {y: 670}, (Conductor.stepCrochet / 1000) * 32, {ease: FlxEase.expoOut});
}

var rating:FlxSprite;
function goodNoteHitPre(note)
{
    if(boyfriend.specialAnim)
        note.noAnimation = true;
}

function goodNoteHit(e)
{
    if(e.isSustainNote)
        return;

    if(rating != null){
        FlxTween.cancelTweensOf(rating);
        rating.destroy();
    }

    rating = new FlxSprite(10, 10).loadGraphic(Paths.image("game/hud/123/" + e.rating));
    rating.camera = camHUD;
    rating.scale.set(0.4, 0.4);
    rating.updateHitbox();
    add(rating);

    rating.screenCenter().x -= 520;
    rating.y -= 250;

    FlxTween.tween(rating.scale, {x: 0.5, y: 0.5}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadOut, type: FlxTween.BACKWARD});
    FlxTween.tween(rating, {alpha: 0}, 0.2, {
            startDelay: (Conductor.stepCrochet / 1000) * 8,
			onComplete: function(tween:FlxTween) {
				rating.kill();
			}
		});
}

var iconScale = FlxBasePoint.get(0.8, 0.8);
var waitTimer;
var wait = false;
var lastFrame = 0;

function onUpdatePost()
{
    iconP1.origin.set(100, 100);
    iconP1.setPosition((healthBarbege.x + healthBarbege.width) - 150, healthBarbege.y);
    iconP1.scale.set(iconScale.x, iconScale.y);

    iconP2.origin.set(100, 100);
    iconP2.setPosition(healthBarbege.x + 5, healthBarbege.y);
    iconP2.scale.set(iconScale.x, iconScale.y);

    fxCam.zoom = game.camGame.zoom;
    fxCam.scroll = game.camGame.scroll;

    if(boyfriend.y > -282)
    {
        boyfriend.velocity.y = 0;
        boyfriend.acceleration.y = 0;

        boyfriend.y = -282;
    }

    if(lastFrame != iconP2.animation.curAnim.curFrame)
    {
        FlxTween.cancelTweensOf(iconScale);

        FlxTween.tween(iconScale, {y: 0.7}, 0.2, {type: FlxTween.BACKWARD});
        lastFrame = iconP2.animation.curAnim.curFrame;
    }

    if(FlxG.keys.justPressed.SPACE)
    {
        if(wait)
            return;

        if(waitTimer != null)
            waitTimer.cancel();

        taunt();

        wait = true;
        waitTimer = new FlxTimer().start(0.5, function(){
            wait = false;
        });
    }
}

function taunt()
{
    var tauntSpr = new FlxSprite(850, 400).loadGraphic(Paths.image("taunt"));
    tauntSpr.velocity.y = -500;
    tauntSpr.acceleration.y = 4000;
    addBehindBF(tauntSpr);

    FlxTween.tween(tauntSpr, {alpha: 0}, 0.2, {onComplete: function(){
        tauntSpr.kill();
    }});

    boyfriend.playAnim("taunt", true);
    boyfriend.specialAnim = true;

    boyfriend.velocity.y = -1000;
    boyfriend.acceleration.y = 6000;

    FlxG.sound.play(Paths.sound("taunt"));
}

function onBeatHit()
{
    if(curBeat % 2 == 0)
        if(lastFrame == iconP2.animation.curAnim.curFrame)
            FlxTween.tween(iconScale, {x: 0.9, y: 0.9}, 0.2, {type: FlxTween.BACKWARD});
}

function onStepHit()
{
    switch(curStep)
    {
        case 114:
            for(strum in opponentStrums)
            {
                strum.x -= 260;
                strum.y -= 100;
                strum.camera = fxCam;
                strum.scrollFactor.set(0.85, 0.85);
            }

            FlxTween.tween(camHUD, {alpha: 1}, (Conductor.stepCrochet / 1000) * 4);
    }
}