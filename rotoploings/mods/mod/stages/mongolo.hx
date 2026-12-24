import flixel.addons.display.FlxBackdrop;
import flixel.math.FlxBasePoint;

var ogPos = [
    "pene" => FlxBasePoint.get(0, 0),
];

var back1:FlxBackdrop;  
var back2:FlxBackdrop;  
var barraesa:FlxSprite;

var mierdas1:FlxSprite;
var mierdas2:FlxSprite;
var mierdas3:FlxSprite;

function onCreate(){
    var white:FlxSprite = new FlxSprite(-2049, -1520).makeGraphic(5000, 3500, FlxColor.WHITE);
    addBehindGF(white);

    back1 = new FlxBackdrop(Paths.image("bgs/mongoloide/agryx_zone"), 0x10);
    back1.scale.set(3,3);
    back1.updateHitbox();
    back1.setPosition(-2650, -1520);
    back1.velocity.y = 50;

    back2 = new FlxBackdrop(Paths.image("bgs/mongoloide/mateoh_zone"), 0x10);
    back2.scale.set(3,3);
    back2.updateHitbox();
    back2.setPosition(730, -1520);
    back2.velocity.y = -50;

    barraesa = new FlxSprite(500, -500); 
    barraesa.frames = Paths.getSparrowAtlas("bgs/mongoloide/shit_mongologryx");
    barraesa.animation.addByPrefix("hud", "hud", 10, true);
    barraesa.scale.set(1.5,1.5);
    barraesa.updateHitbox();

    barraesa.animation.play("hud", true);

    mierdas1 = new FlxSprite(game.gf.x - 980, game.gf.y + 200); 
    mierdas1.frames = Paths.getSparrowAtlas("bgs/mongoloide/ELLEN_assets");
    mierdas1.animation.addByPrefix("idle", "idle_beat", 24, false);
    mierdas1.scale.set(1.5, 1.5);
    mierdas1.updateHitbox();
    addBehindGF(mierdas1);

    mierdas2 = new FlxSprite(game.gf.x + 200, game.gf.y + 100); 
    mierdas2.frames = Paths.getSparrowAtlas("bgs/mongoloide/lexod_dance");
    mierdas2.animation.addByPrefix("idle", "idl", 24, false);
    mierdas2.scale.set(1.65, 1.65);
    mierdas2.updateHitbox();
    addBehindGF(mierdas2);
    game.gf.visible = false;

    mierdas3 = new FlxSprite(game.gf.x + 1070, game.gf.y + 350); 
    mierdas3.frames = Paths.getSparrowAtlas("bgs/mongoloide/oxzy_apple_dance");
    mierdas3.animation.addByPrefix("idle", "dance idle", 24, false);
    mierdas3.scale.set(1.65, 1.65);
    mierdas3.updateHitbox();
    mierdas3.flipX = true;
    addBehindGF(mierdas3);
}

function onCreatePost()
{
    ogPos.set("dad", FlxBasePoint.get(dad.x, dad.y));
    ogPos.set("bf", FlxBasePoint.get(boyfriend.x, boyfriend.y));
}

function onBeatHit(){
    mierdas1.animation.play("idle", false);
}

function onSectionHit(){
    mierdas2.animation.play("idle", false);
    mierdas3.animation.play("idle", false);
}

var xd = false;

function onUpdate(){
    if (xd){
        game.camFollow.setPosition(650, 550);
    }
}

function onStepHit(){
    switch (curStep){
        case 352:
            game.isCameraOnForcedPos = true;
            game.defaultCamZoom = 0.45;
            FlxTween.tween(camGame, {zoom: 0.45}, 1, {ease: FlxEase.quadOut});
            xd = true;
        case 376:
            FlxTween.tween(dad, {x: dad.x - 2000}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.backIn});
            FlxTween.tween(boyfriend, {x: boyfriend.x + 2000}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.backIn});
        case 384:
            FlxTween.tween(dad, {x: ogPos.get("dad").x}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.backOut});
            FlxTween.tween(boyfriend, {x: ogPos.get("bf").x}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.backOut});

            camHUD.flash(0xFFFFFFFF, 2);
            addBehindGF(back1);
            addBehindGF(back2);
            addBehindGF(barraesa);
            remove(mierdas1);
            remove(mierdas2);
            remove(mierdas3);
            xd = false;
    }
}