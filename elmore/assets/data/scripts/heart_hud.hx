import flixel.util.FlxAxes;

public var finesHP:FlxSpriteGroup;
public var grpHudUIAssets:FlxSpriteGroup;
var heart:FlxSprite;
var bords:FlxSprite;

function create()
    isSustainNote = false;

function postCreate() {
    for (items in [iconP1, iconP2, scoreTxt, missesTxt, accuracyTxt, healthBar,healthBarBG])
        items.kill();

    grpHudUIAssets = new FlxSpriteGroup();
    add(grpHudUIAssets);

    bords = new FlxSprite(-130, 740 + (Options.downscroll) ? -130 : 720).loadGraphic(Paths.image("hud/health_bar_thing"));
    bords.scale.set(0.55,0.55);
    bords.camera = camHUD;
    grpHudUIAssets.add(bords);

    heart = new FlxSprite(75, 600 + (Options.downscroll) ? 75 : 630).loadGraphic(Paths.image("hud/heart"));
    heart.scale.set(0.55,0.55);
    grpHudUIAssets.add(heart);
    grpHudUIAssets.camera = camHUD;

    finesHP = new FlxSpriteGroup();
    add(finesHP);

    for (i in 0...8){
        var hpThing = new FlxSprite((i * 38) + 250, 805 + (Options.downscroll) ? 75 : 790).loadGraphic(Paths.image("hud/health_bar_thing_2"));
        hpThing.scale.set(0.55,0.55);
        hpThing.updateHitbox();
        hpThing.ID = i;
        finesHP.add(hpThing);
        finesHP.camera = camHUD;
    }

    for(hud in [grpHudUIAssets, finesHP]) {
        hud.alpha = 0;
    }
}

function beatHit() {
    if(curBeat % 2 == 0){
        heart.scale.set(0.63, 0.63);
    }
}

var lifes:Float = 8;
function onPlayerMiss(event) {
    if (event.note.isSustainNote) return;
    lifes --;
}

function postUpdate() {
    heart.scale.set(lerp(heart.scale.x, 0.55, 0.2), lerp(heart.scale.y, 0.55, 0.2));

    finesHP.forEachAlive(function(item:FlxSprite) {
        item.visible = item.ID < lifes;
    }, false);
    if (lifes == 0) health = 0;
}

function stepHit() {
    switch(curStep) {
        case 256:
        for(hud in [grpHudUIAssets, finesHP]) {
        FlxTween.tween(hud, {alpha:1}, 1);
    }
    case 946:
        for(hud in [grpHudUIAssets, finesHP]) {
            hud.visible = false;
    }
    }
}