function onEvent(event) {
    if (event.event.name == 'camzoom') {
        FlxTween.tween(camGame, {zoom: event.event.params[0]}, event.event.params[1], {ease: FlxEase.linear, onComplete: function() {
                defaultCamZoom = Std.parseInt(event.event.params[0]);
            }
        });
    }
}