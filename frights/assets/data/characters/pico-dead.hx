var adjustColor:CustomShader = new CustomShader('adjustColor');

function postCreate() {
	adjustColor.brightness = -40;
	adjustColor.hue = -40;
	adjustColor.contrast = 25;
	adjustColor.saturation = -40;
	this.shader = adjustColor;
}