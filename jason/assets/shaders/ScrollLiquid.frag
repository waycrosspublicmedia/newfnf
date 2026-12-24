#pragma header

uniform float uTime;
uniform float uAmp;
uniform float uFreq;
uniform float uSpeed;
uniform float uScrollX;
uniform float uScrollY;
uniform float uPanX;
uniform float uPanY;
uniform float uBlur;
uniform float uBlue;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

vec2 ripple(vec2 p, float t) {
	return vec2(
		sin(p.y + t * 1.3 + sin(p.x * 0.7 + t * 0.9) * 2.0),
		cos(p.x - t * 1.1 + sin(p.y * 0.8 - t * 0.7) * 2.0)
	);
}

vec4 sampleAt(vec2 baseUv, float time) {
	float t = time * uSpeed;
	vec2 flow = vec2(uScrollX, uScrollY) * time;
	vec2 p = baseUv * uFreq + flow;

	vec2 w1 = ripple(p, t);
	vec2 w2 = ripple(p * 2.1 - flow * 1.6, -t * 1.4);
	vec2 w3 = vec2(
		noise(p * 1.3 + vec2(t * 0.5, -t * 0.3)),
		noise(p * 1.3 + vec2(-t * 0.4, t * 0.6) + 9.7)
	) * 2.0 - 1.0;

	vec2 warp = w1 * 0.55 + w2 * 0.3 + w3 * 0.6;

	vec2 uv = baseUv + warp * uAmp + vec2(uPanX, uPanY) * time;
	uv = abs(mod(uv + 1.0, 2.0) - 1.0);

	vec4 color = flixel_texture2D(bitmap, uv);
    color.rgb = mix(color.rgb, color.bgr, clamp(uBlue,0.0,1.0));
    return color;
}

void main() {
	vec2 uv = openfl_TextureCoordv;

	if (uBlur == 0.0) { gl_FragColor = sampleAt(uv, uTime); return; } // Web port: no blur, one sample
	vec4 sum = vec4(0.0);
	for (int i = 0; i < 4; i++) {
		float k = float(i) / 3.0;
		sum += sampleAt(uv, uTime - k * uBlur);
	}

	gl_FragColor = sum / 4.0;
}