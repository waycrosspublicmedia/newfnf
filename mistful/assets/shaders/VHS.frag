#pragma header
// Web port (fast pass): rewritten by incoming-cne-ports/shaders-mcm-fast.py
uniform float iTime;
#define PI 3.141592654

vec3 RGB_to_YIQ(vec3 c) { return mat3(0.299, 0.587, 0.114, 0.596, -0.275, -0.321, 0.212, -0.523, 0.311) * c; }
vec3 YIQ_to_RGB(vec3 c) { return mat3(1.0, 0.956, 0.619, 1.0, -0.272, -0.647, 1.0, -1.106, 1.703) * c; }

void main()
{
	vec2 res = openfl_TextureSize;
	vec2 fragCoord = openfl_TextureCoordv * res;
	vec2 IQ = vec2(0.0);
	// desktop: 64 smear taps over a 16 x 4 window; here 8 of them spread over the same window
	for (int i = 0; i < 64; i += 8) {
		float fi = float(i);
		vec2 o = vec2(mod(fi, 16.0) - 8.0, floor(fi / 4.0) - 2.0);
		IQ += RGB_to_YIQ(flixel_texture2D(bitmap, (fragCoord + o) / res).xyz).yz;
	}
	IQ /= 8.0;
	vec4 here = flixel_texture2D(bitmap, openfl_TextureCoordv);
	vec3 color = vec3(RGB_to_YIQ(here.xyz).r, IQ * 1.2);
	color.x += (IQ.x * sin(fragCoord.x)) * (IQ.y * sin(fragCoord.y * PI * 0.5));
	gl_FragColor = vec4(YIQ_to_RGB(color), here.a);
}
