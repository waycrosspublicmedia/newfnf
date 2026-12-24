// Web port of BiSide's character rim shadow (beni stage). The original (kept in shader-originals/) does not
// compile under WebGL's GLSL ES: implicit int->float, a function without a return, int/float mixing.
// Same effect: walk diagonally from each pixel until the sprite turns transparent; the shadow fades with the
// distance walked (intensity = 1 - steps/(shadowLength-1)). The walk takes at most 16 reads (was up to 45).
#pragma header

uniform vec4 color;
uniform float shadowLength;
uniform bool flipped;

const int MAX_STEPS = 16;

float alphaAt(vec2 p)
{
	if (p.x < 0.0 || p.x > 1.0 || p.y < 0.0 || p.y > 1.0) return 0.0;
	return flixel_texture2D(bitmap, p).a;
}

void main()
{
	vec2 uv = openfl_TextureCoordv;
	vec4 col = flixel_texture2D(bitmap, uv);
	// Premultiplied colour: a transparent pixel gives vec4(0) in the original formula too.
	if (col.a <= 0.0) { gl_FragColor = vec4(0.0); return; }

	float last = ceil(shadowLength) - 1.0; // last index the original loop reached
	float denom = shadowLength - 1.0;
	float intensity = 1.0;
	if (col.a >= 0.1 && last > 0.0)
	{
		float stride = max(1.0, last / float(MAX_STEPS));
		// The original offset is vec2(scalar): the same amount on x and y (a diagonal walk).
		vec2 dir = vec2((flipped ? -1.0 : 1.0) / openfl_TextureSize.x);
		intensity = 1.0 - last / denom;
		for (int k = 1; k <= MAX_STEPS; k++)
		{
			float i = min(float(k) * stride, last);
			if (alphaAt(uv + dir * i) < 0.1) { intensity = 1.0 - i / denom; break; }
			if (i >= last) break;
		}
	}
	gl_FragColor = vec4(mix(col.rgb, color.rgb * col.a, color.a * intensity), col.a);
}
