function postCreate() {
	overlay.blend = light.blend = windowLight.blend = 0;
	overlay.alpha = 0.2;
	light.alpha = 0.25;

	light.scale.set(0.275, 0.275);
	light.updateHitbox();
}

function onEvent(_)
	if (_.event.name == "Holiday Bump") {
		FlxTween.tween(dad, {y: dad.y - 69}, 0.25, {ease: FlxEase.cubeOut, onComplete: function () {
			FlxTween.tween(dad, {y: -200}, 0.25, {ease: FlxEase.cubeIn});
		}});
		FlxTween.tween(speaker, {y: speaker.y - 40}, 0.25, {ease: FlxEase.cubeOut, onComplete: function () {
			FlxTween.tween(speaker, {y: 500}, 0.25, {ease: FlxEase.cubeIn});
		}});
		FlxTween.tween(boyfriend, {y: boyfriend.y - 69}, 0.25, {ease: FlxEase.cubeOut, onComplete: function () {
			FlxTween.tween(boyfriend, {y: 425}, 0.25, {ease: FlxEase.cubeIn});
		}});
		FlxTween.tween(present, {y: present.y - 40}, 0.25, {ease: FlxEase.cubeOut, onComplete: function () {
			FlxTween.tween(present, {y: 100}, 0.25, {ease: FlxEase.cubeIn});
		}});
	}