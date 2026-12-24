#pragma header
// web-skip: uAmp==0

uniform float uTime;
uniform float uAmp;
uniform float uFreq;
uniform float uSpeed;

void main() {
	vec2 uv = openfl_TextureCoordv;
	float t = uTime * uSpeed;

	float wx = sin(t + uv.y * uFreq) + sin(t * 0.63 + uv.x * uFreq * 0.7 + 1.7);
	float wy = cos(t * 0.81 + uv.x * uFreq) + cos(t * 0.47 + uv.y * uFreq * 0.6 + 4.1);

	uv.x += wx * 0.5 * uAmp;
	uv.y += wy * 0.5 * uAmp;

	uv = clamp(uv, 0.0, 1.0);

	gl_FragColor = flixel_texture2D(bitmap, uv);
}