// (Yeah i could probably code this better but i dont care -lunar)
var defaultZoomTween:FlxTween;
var bfZoomTween:FlxTween;
var dadZoomTween:FlxTween;
var gfZoomTween:FlxTween;

function onEvent(eventEvent) {
    var params:Array = eventEvent.event.params;
    if (eventEvent.event.name == "Change Stage Zoom") {
        var shouldTween:Bool = params[4] == true || params[4] == "true" || params[4] == 1;

        if (shouldTween) {
            var flxease:String = params[7] + (params[7] == "linear" ? "" : params[8]);

            if (params[0]) {
                if (defaultZoomTween != null) defaultZoomTween.cancel();
                defaultZoomTween = FlxTween.num(defaultCamZoom, params[5], ((Conductor.crochet / 4) / 1000) * params[6], 
                {ease: Reflect.field(FlxEase, flxease)}, (val:Float) -> {defaultCamZoom = val;});
            }
            if (params[1]) {
                if (bfZoomTween != null) bfZoomTween.cancel();
                bfZoomTween = FlxTween.num(strumLineBfZoom, params[5], ((Conductor.crochet / 4) / 1000) * params[6], 
                {ease: Reflect.field(FlxEase, flxease)}, (val:Float) -> {strumLineBfZoom = val;});
            }
            if (params[2]) {
                if (dadZoomTween != null) dadZoomTween.cancel();
                dadZoomTween = FlxTween.num(strumLineDadZoom, params[5], ((Conductor.crochet / 4) / 1000) * params[6], 
                {ease: Reflect.field(FlxEase, flxease)}, (val:Float) -> {strumLineDadZoom = val;});
            }
            if (params[3]) {
                if (gfZoomTween != null) gfZoomTween.cancel();
                gfZoomTween = FlxTween.num(strumLineGfZoom, params[5], ((Conductor.crochet / 4) / 1000) * params[6], 
                {ease: Reflect.field(FlxEase, flxease)}, (val:Float) -> {strumLineGfZoom = val;});
            }
        } else {
            if (defaultZoomTween != null) defaultZoomTween.cancel();
            if (bfZoomTween != null) bfZoomTween.cancel();
            if (dadZoomTween != null) dadZoomTween.cancel();
            if (gfZoomTween != null) gfZoomTween.cancel();

            defaultZoomTween = null;
            bfZoomTween = null;
            dadZoomTween = null;
            gfZoomTween = null;

            if (params[0]) defaultCamZoom = params[5];
            if (params[1]) strumLineBfZoom = params[5];
            if (params[2]) strumLineDadZoom = params[5];
            if (params[3]) strumLineGfZoom = params[5];

            if (params[0] || params[1] || params[2] || params[3]) {
                FlxG.camera.zoom = params[5];
                forceInstantCamZoom = true;
            }
        }
    }
}