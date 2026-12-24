import openfl.filters.ShaderFilter;

var transInSound:FlxSound = new FlxSound();
var transOutSound:FlxSound = new FlxSound();

function create(event) {
    event.cancel();
    transitionTween?.cancel();

    remove(blackSpr);
	remove(transitionSprite);

    transInSound.loadEmbedded(Paths.sound('transIn'));
    transOutSound.loadEmbedded(Paths.sound('transOut'));
    
    transHandler();
}

var transShader = new CustomShader('transitionShader');

function transHandler() {
    var newstate = newState != null;

    FlxG.cameras.add(camTrans = new FlxCamera(), false).bgColor = 0;
	cameras = [camTrans];

    transShader.coverage = newstate ? 1.0 : 2.3;
    
    camTrans?.filters = null;
    camTrans.addShader(transShader);

    if (newstate) transOutSound.play(true);
    else transInSound.play(true);

    FlxTween.tween(transShader, {coverage: newstate ? 2.3 : 1.0}, 0.8, {onComplete: function() {
		goToState();
	}});
}

function goToState() {
    finish();
}

function destroy() {
    if (camTrans != null && FlxG.cameras.list.contains(camTrans)) FlxG.cameras.remove(camTrans);
}
