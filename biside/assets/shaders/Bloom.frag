// Web port of BiSide's camera bloom (beni stage). Original: 16 directions x 8 rings = 129 reads per
// screen pixel (kept in shader-originals/). This takes 16 reads on a golden-angle spiral with the same
// linear radius distribution (radius 8 px) and a per-pixel rotation, scaled to the same brightness:
// out = center/dim + (center + 128 * ringAverage) / (dim*8*16 - 15).
#pragma header

const float dim = 1.8;
const float Size = 8.0;
const int SAMPLES = 16;
const float GOLDEN = 2.39996323;

void main(void)
{
	vec2 uv = openfl_TextureCoordv.xy;
	vec2 radius = Size / openfl_TextureSize.xy;
	float spin = 6.28318530718 * fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715))));

	vec4 center = flixel_texture2D(bitmap, uv);
	vec4 ring = vec4(0.0);
	for (int i = 0; i < SAMPLES; i++)
	{
		float f = float(i) + 0.5;
		float a = f * GOLDEN + spin;
		ring += flixel_texture2D(bitmap, uv + vec2(cos(a), sin(a)) * radius * (f / float(SAMPLES)));
	}
	vec4 color = (center + ring * (128.0 / float(SAMPLES))) / (dim * 8.0 * 16.0 - 15.0);
	gl_FragColor = center / dim + color;
}
