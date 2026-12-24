// Web port of BiSide's pause-menu blur (songs/HUD.hx puts it on camGame and camHUD).
// Original: 16 directions x 3 rings = 49 reads per pixel on each camera (kept in shader-originals/).
// This takes 16 reads on a golden-angle spiral (radius 8 px, linear radius like the rings) with a
// per-pixel rotation; same brightness (original divides center + 48 taps by 48).
#pragma header

uniform float iTime; // declared by the original; kept so scripts that set it still work

const float Size = 8.0;
const int SAMPLES = 16;
const float GOLDEN = 2.39996323;

void main()
{
	vec2 uv = openfl_TextureCoordv;
	vec2 radius = Size / openfl_TextureSize.xy;
	float spin = 6.28318530718 * fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715))));

	vec4 ring = vec4(0.0);
	for (int i = 0; i < SAMPLES; i++)
	{
		float f = float(i) + 0.5;
		float a = f * GOLDEN + spin;
		ring += flixel_texture2D(bitmap, uv - vec2(cos(a), sin(a)) * radius * (f / float(SAMPLES)));
	}
	gl_FragColor = (flixel_texture2D(bitmap, uv) + ring * (48.0 / float(SAMPLES))) / 48.0;
}
