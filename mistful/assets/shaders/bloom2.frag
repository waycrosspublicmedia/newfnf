#pragma header
// Web port (fast pass): rewritten by incoming-cne-ports/shaders-mcm-fast.py
uniform float dim;
uniform float Size;

void main()
{
	vec2 uv = openfl_TextureCoordv;
	vec4 base = flixel_texture2D(bitmap, uv);
	vec4 color = base;
	if (Size > 0.01) {
		vec2 radius = Size / openfl_TextureSize;
		const float TAU = 6.28318530718;
		for (int d = 0; d < 8; d++) {
			float a = float(d) * (TAU / 8.0);
			vec2 dir = vec2(cos(a), sin(a)) * radius;
			color += flixel_texture2D(bitmap, uv + dir * 0.5);
			color += flixel_texture2D(bitmap, uv + dir);
		}
		color /= (dim * 128.0 - 15.0) * (17.0 / 129.0); // desktop: 16 x 8 taps, same brightness
	} else {
		color = base * 129.0 / (dim * 128.0 - 15.0);
	}
	gl_FragColor = base / dim + color;
}
