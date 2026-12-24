import funkin.backend.MusicBeatState;
var logo:FunkinSprite;

function postCreate() {
    MusicBeatState.skipTransIn = true;
	logo = new FunkinSprite(0, FlxG.height / 2 + (FlxG.height *  0.2));
	logo.loadSprite(Paths.image('menus/title/bloopylogo'));
	logo.animateAtlas.anim.addBySymbol('anim', 'teambloopy', 31.75, false);
    logo.playAnim('anim');
	FlxG.sound.play(Paths.sound('bloopy'));
	logo.scale.set(1, 1);
	logo.updateHitbox();
	logo.screenCenter(FlxAxes.X);
	add(logo);
    new FlxTimer().start(2.675,  function(t:FlxTimer){
        FlxTween.tween(FlxG.camera, {zoom: 0.01}, 0.407, {ease:FlxEase.linear});
    });
	new FlxTimer().start(3.082, function(_:FlxTimer) {
		this.data.onClose != null ? this.data.onClose() : null;
	});
}

function update(elapsed:Float){
	if(controls.ACCEPT)
		this.data.onClose != null ? this.data.onClose() : null;
}