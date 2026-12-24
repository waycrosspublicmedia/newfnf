#pragma header
// Web port (fast pass): rewritten by incoming-cne-ports/shaders-mcm-fast.py
uniform float dim;
uniform float Directions;
uniform float Quality;
uniform float Size;

void main()
{
	vec2 uv = openfl_TextureCoordv;
	vec4 base = flixel_texture2D(bitmap, uv);
	vec4 color = base;
	float dirs = min(Directions, 8.0);
	float qual = min(Quality, 3.0);
	const float TAU = 6.28318530718;
	if (dirs >= 1.0 && qual >= 1.0 && Size > 0.01) {
		for (int di = 0; di < 8; di++) {
			if (float(di) >= dirs) break;
			float a = float(di) * TAU / dirs;
			vec2 dir = vec2(cos(a), sin(a)) * Size / openfl_TextureSize;
			for (int qi = 1; qi <= 3; qi++) {
				if (float(qi) > qual) break;
				color += flixel_texture2D(bitmap, uv + dir * (float(qi) / qual));
			}
		}
	}
	// desktop divides Directions x Quality taps by (dim*Q*D - 15); scale to the taps actually taken
	float wanted = max(Directions, 0.0) * max(Quality, 0.0);
	float taken = (dirs >= 1.0 && qual >= 1.0 && Size > 0.01) ? floor(dirs) * floor(qual) : 0.0;
	color *= (wanted + 1.0) / (taken + 1.0);
	color /= dim * Quality * Directions - 15.0;
	gl_FragColor = base / dim + color;
}
