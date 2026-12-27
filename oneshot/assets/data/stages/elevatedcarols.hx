function postUpdate(elapsed)
    bgs.y = border.y = FlxMath.lerp(bgs.y, FlxMath.remapToRange(healthBar.percent, 0, 100, -3750, 1750), 0.01 * 120 * elapsed);