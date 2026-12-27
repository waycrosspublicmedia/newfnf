// web-skip: distortion==0
#pragma header

//	 CHROMATIC ABBERATION https://www.shadertoy.com/view/wsdBWM
//	 by Tech_ (ported by lunar)

uniform float distortion;

void main()
{
	vec2 st = openfl_TextureCoordv - 0.5;
	gl_FragColor = flixel_texture2D(bitmap, 0.5 + st * (1.0 - 0.3 * distortion * dot(st, st)));
}