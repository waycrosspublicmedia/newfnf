#pragma header
// web-skip: strength<=0
// Web port (fast pass): rewritten by incoming-cne-ports/shaders-mcm-fast.py
uniform float iTime;
uniform float strength;
#define PI 3.1415

float plasma(vec2 uv) {
	float v = 0.0;
	float k = 4.0;
	vec2 c = uv * k - k / 2.0;
	v += sin(c.x + iTime);
	v += sin((c.y + iTime) / 2.0);
	v += sin((c.x + c.y + iTime) / 3.0);
	c += k / 2.0 * vec2(sin(iTime / 3.2), cos(iTime / 2.62));
	v += sin(sqrt(c.x * c.x + c.y * c.y + 1.0) + iTime);
	return v / 2.0;
}

float sum3(vec3 p) { return p.r + p.g + p.b; }

void main()
{
	vec2 res = openfl_TextureSize;
	vec2 uv = openfl_TextureCoordv;
	vec4 orig = flixel_texture2D(bitmap, uv);
	if (strength <= 0.0) { gl_FragColor = orig; return; }
	float pl = plasma(uv);
	float angle = tan(pl);
	float dist = max(cos(pl), 0.0) * strength / 10.0;
	vec2 diff = vec2(cos(angle), sin(angle)) * dist;
	uv -= diff;
	vec2 pixDiff = diff * res;
	float pixDist = floor(length(pixDiff));
	vec3 origCol = flixel_texture2D(bitmap, uv).rgb;
	vec2 furthestPix = vec2(0.0);
	vec3 furthestCol = vec3(0.0);
	float n = min(pixDist, 16.0); // desktop: one step per pixel; here at most 16 steps over the same span
	for (int k = 0; k < 16; k++) {
		if (float(k) >= n) break;
		float a = float(k) / n;
		vec3 col = flixel_texture2D(bitmap, fract((uv + pixDiff * a) / res)).rgb;
		vec3 d = abs(origCol - col);
		if (sum3(d) > sum3(furthestCol)) { furthestCol = d; furthestPix = pixDiff * a; }
	}
	gl_FragColor = vec4(flixel_texture2D(bitmap, uv + furthestPix).rgb, orig.a);
}
