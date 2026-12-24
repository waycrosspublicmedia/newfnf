import lime.app.Application;
import funkin.backend.FunkinSprite;
import funkin.options.Options;

var bf:Character;

function create() {
	game.camHUD.visible = false;
	game.persistentUpdate = true;
	var dX:Float = game.dad.x;

	bf = new Character(game.dad.x + 0, game.dad.y + game.dad.globalOffset.y, "bf", true);
	game.insert(game.members.indexOf(game.dad) - 1, bf);
	game.dad.x = 4000;

	new FlxTimer().start(1, function(tmr:FlxTimer) {
		FlxG.sound.play(Paths.sound('cutscenesound'));
		new FlxTimer().start(1.721, function(tmr:FlxTimer) {
			game.camGame.shake(0.05, 0.05);
		});
		FlxTween.tween(game.dad, {x: dX}, 0.2, {ease: FlxEase.sineOut});
		game.dad.playAnim("kick", false, "kick");
		new FlxTimer().start(0.1, function(tmr:FlxTimer) {
			bf.playAnim("kick", false, "kick");
			game.camGame.shake(0.01, 0.05);
			FlxTween.tween(bf, {x: 100, y: bf.y - 2000}, 4, {
				ease: FlxEase.quintOut,
				onComplete: function(twn:FlxTween) {
					game.camHUD.visible = true;
					close();
				}
			});
		});
	});

	focusOn(bf);
}

function focusOn(char, snap:Bool = false) {
	var camPos = char.getCameraPosition();
	game.camFollow.setPosition(camPos.x, camPos.y);
	FlxG.camera.snapToTarget();
	camPos.put();
}
