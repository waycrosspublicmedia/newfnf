#pragma header
// web-skip: blurSize<=0.01
// Web port (fast pass): rewritten by incoming-cne-ports/shaders-mcm-fast.py
uniform float blurSize;

void main()
{
	vec2 uv = openfl_TextureCoordv;
	vec4 color = flixel_texture2D(bitmap, uv);
	if (blurSize <= 0.01) { gl_FragColor = color; return; } // nothing to blur: one read
	vec2 radius = blurSize / openfl_TextureSize;
	const float TAU = 6.28318530718;
	for (int d = 0; d < 8; d++) {
		float a = float(d) * (TAU / 8.0);
		vec2 dir = vec2(cos(a), sin(a)) * radius;
		color += flixel_texture2D(bitmap, uv + dir * 0.5);
		color += flixel_texture2D(bitmap, uv + dir);
	}
	// desktop: 129 reads / 113; same ratio for 17 reads
	gl_FragColor = color / (17.0 * (113.0 / 129.0));
}
