function onPostCountdown(event){
    if (event.swagCounter < 4 && event.swagCounter > 0){
        event.sprite.cameras = [camHUD];
        event.sprite.scale.x = 0.9;
        event.sprite.scale.y = 0.9;
        remove(event.sprite);
        insert(50, event.sprite);
        event.spriteTween.cancel();
        FlxTween.tween(event.sprite, {alpha: 0}, Conductor.crochet / 1000, {
            ease: FlxEase.cubeInOut,
            onComplete: function(twn:FlxTween)
            {
                remove(event.sprite, true);
            }
        });
    }
}