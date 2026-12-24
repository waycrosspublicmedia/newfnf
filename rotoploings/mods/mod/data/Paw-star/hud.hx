import flixel.math.FlxBasePoint;

var healthBG:FlxSprite;

function onCreatePost()
{
    game.healthBar.bg.visible = false;
    game.healthBar.scale.x = 0.9;
    game.healthBar.scale.y = 1.8;

    healthBG = new FlxSprite(0, game.healthBar.bg.y - 95).loadGraphic(Paths.image("game/hud/paw/hud"));
    healthBG.camera = camHUD;
    healthBG.scale.set(0.6, 0.6);
    healthBG.updateHitbox();
    healthBG.screenCenter(0x01);
    uiGroup.insert(uiGroup.members.indexOf(iconP1), healthBG);
}

var iconScale = FlxBasePoint.get(0.9, 0.9);

function onUpdatePost()
{
    iconP1.origin.set(105, 100);
    iconP1.setPosition((healthBG.x + healthBG.width) - 160, healthBG.y + 10);
    iconP1.scale.set(iconScale.x, iconScale.y);

    iconP2.origin.set(105, 100);
    iconP2.setPosition(healthBG.x, healthBG.y + 15);
    iconP2.scale.set(iconScale.x, iconScale.y);
}

function onBeatHit()
{
    if(curBeat % 2 == 0)
        FlxTween.tween(iconScale, {x: 1, y: 1}, 0.2, {ease: FlxEase.circOut, type: FlxTween.BACKWARD});
}