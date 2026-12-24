import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

var jpegify:CustomShader;

var jpegTweenVars = {
	strength: 0,
	quality: 150
};

function postCreate()
{
	jpegify = new CustomShader("jpegify");

	jpegify.u_strength = 0;
	jpegify.u_quality = 150;

	camGame.addShader(jpegify);
}

function onEvent(event)
{
	if (event.event.name == "JPEGify")
	{
		var params = event.event.params;

		var strength = params[0];
		var quality = params[1];
		var duration = params[2];

		FlxTween.cancelTweensOf(jpegTweenVars);

		if (duration <= 0)
		{
			jpegTweenVars.strength = strength;
			jpegTweenVars.quality = quality;

			jpegify.u_strength = strength;
			jpegify.u_quality = quality;
		}
		else
		{
			FlxTween.tween(jpegTweenVars, {
				strength: strength,
				quality: quality
			}, duration, {
				ease: FlxEase.linear,
				onUpdate: function(tween)
				{
					jpegify.u_strength = jpegTweenVars.strength;
					jpegify.u_quality = jpegTweenVars.quality;
				}
			});
		}
	}
}