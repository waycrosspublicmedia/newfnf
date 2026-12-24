#pragma header
// web-skip: power==0
// Web port (fast pass): rewritten by incoming-cne-ports/shaders-mcm-fast.py
uniform float power;

void main()
{
	vec2 uv0 = openfl_TextureCoordv;
	if (abs(power) < 0.00001) { gl_FragColor = flixel_texture2D(bitmap, uv0); return; }
	vec2 p = uv0 - 0.5;
	vec4 sum = vec4(0.0);
	// desktop: 20 taps, tap i rotated by power*(0+1+..+i); here every other tap (i = 1, 3, .., 19)
	for (int j = 0; j < 10; j++) {
		float i = float(2 * j + 1);
		float ang = power * i * (i + 1.0) * 0.5;
		float s = sin(ang), c = cos(ang);
		vec2 q = vec2(c * p.x + s * p.y, -s * p.x + c * p.y);
		vec4 t = flixel_texture2D(bitmap, q + 0.5);
		sum += t * t; // gamma 2.0 instead of pow(2.2): no pow per tap
	}
	gl_FragColor = sqrt(sum / 10.0);
}
