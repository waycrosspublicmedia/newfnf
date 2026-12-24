var textImageThing:FlxSprite = new FlxSprite().loadGraphic(Paths.image('menu/nextup/Text'));
textImageThing.scale.set(FlxG.width/textImageThing.width, FlxG.height/textImageThing.height);
textImageThing.screenCenter();
textImageThing.antialiasing = true;
textImageThing.alpha = 0;

var actualImageBro:FlxSprite = new FlxSprite().loadGraphic(Paths.image('menu/nextup/AintMyFirstRodeo'));
actualImageBro.scale.set(FlxG.width/actualImageBro.width, FlxG.height/actualImageBro.height);
actualImageBro.screenCenter();
actualImageBro.antialiasing = true;
actualImageBro.alpha = 0;


add(actualImageBro);
add(textImageThing);

function create() {
	eyeIntroSeen = false;
	
	new FlxTimer().start(0.5, function(tmr:FlxTimer) {
		FlxTween.tween(textImageThing, {alpha: 1}, 1.0, {ease: FlxEase.quadInOut});
	});
	new FlxTimer().start(2.3, function(tmr:FlxTimer) {
		FlxTween.tween(actualImageBro, {alpha: 1}, 0.3, {ease: FlxEase.quadInOut});
        FlxG.sound.play(Paths.sound("Jingle_CF"));
	});
	new FlxTimer().start(5, function(tmr:FlxTimer) {
        FlxTween.tween(textImageThing, {alpha: 0}, 1.0, {ease: FlxEase.quadInOut});
        FlxTween.tween(actualImageBro, {alpha: 0}, 2.0, {ease: FlxEase.quadInOut});
	});
	new FlxTimer().start(6, function(tmr:FlxTimer) {
		FlxG.switchState(new MainMenuState());
	});
}
