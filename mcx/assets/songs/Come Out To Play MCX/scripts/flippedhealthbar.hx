function postUpdate(elapsed)
{
    var center:Float = healthBar.x + healthBar.width * FlxMath.remapToRange(healthBar.percent, 100, 0, 1, 0);

    iconP1.x = center - (iconP1.width - 26);
    iconP2.x = center - 26;
}

function postCreate()
{
    healthBar.flipX = iconP1.flipX = iconP2.flipX = true;
}

function onSongStart()
{
    iconP1.origin.set(iconP1.width, iconP1.height / 2);
    iconP2.origin.set(0, iconP2.height / 2);
}