import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

var adjustColor:CustomShader;

var colorTweenVars = {
	contrast: 0,
	hue: 0,
	saturation: 0,
	brightness: 0
};

function postCreate()
{
	adjustColor = new CustomShader("adjustColor");

	adjustColor.contrast = 0;
	adjustColor.hue = 0;
	adjustColor.saturation = 0;
	adjustColor.brightness = 0;

	camGame.addShader(adjustColor);
}

function onEvent(event)
{
	if (event.event.name == "Adjust Color")
	{
		var params = event.event.params;

		var contrast = params[0];
		var hue = params[1];
		var saturation = params[2];
		var brightness = params[3];
		var duration = params[4];

		FlxTween.cancelTweensOf(colorTweenVars);

		if (duration <= 0)
		{
			colorTweenVars.contrast = contrast;
			colorTweenVars.hue = hue;
			colorTweenVars.saturation = saturation;
			colorTweenVars.brightness = brightness;

			adjustColor.contrast = contrast;
			adjustColor.hue = hue;
			adjustColor.saturation = saturation;
			adjustColor.brightness = brightness;
		}
		else
		{
			FlxTween.tween(colorTweenVars, {
				contrast: contrast,
				hue: hue,
				saturation: saturation,
				brightness: brightness
			}, duration, {
				ease: FlxEase.linear,
				onUpdate: function(tween)
				{
					adjustColor.contrast = colorTweenVars.contrast;
					adjustColor.hue = colorTweenVars.hue;
					adjustColor.saturation = colorTweenVars.saturation;
					adjustColor.brightness = colorTweenVars.brightness;
				}
			});
		}
	}
}