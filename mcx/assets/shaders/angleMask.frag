#pragma header

uniform vec3 extraTint;
uniform vec2 endPosition;

vec2 hash22(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * vec3(.1031, .1030, .0973));
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.xx + p3.yz) * p3.zy);
}

vec3 gamma(in vec3 color) {
	return pow(color, vec3(1.0 / 2.2));
}

vec4 mainPass(vec2 uv) {
	vec4 base = texture2D(bitmap, uv);

	vec2 start = vec2(0.0, 0.0);
	vec2 end = vec2(endPosition.x / openfl_TextureSize.x, 1.0);

	vec2 offsetUV = uv - start;
	float dx = end.x - start.x;
	float dy = end.y - start.y;
	float angle = atan(dy, dx);

	float uvA = atan(offsetUV.y, offsetUV.x);

	if (uvA >= angle)
		return vec4(0.0);

	float edgeSmooth = 0.005;
	float mask = smoothstep(angle - edgeSmooth, angle + edgeSmooth, uvA);
	if (mask >= 1.0) return vec4(0.0);
	return base * (1.0 - mask);
}

vec4 antialias(vec2 uv) {
	const float AA_STAGES = 4.0;
	const float AA_TOTAL_PASSES = (AA_STAGES * AA_STAGES + 1.0);
	const float AA_JITTER = 1.0;

	vec4 color = mainPass(uv);

	for (float x = 0.0; x < AA_STAGES; x++) {
		for (float y = 0.0; y < AA_STAGES; y++) {
			vec2 jitter = 2.0 * hash22(vec2(x, y) + uv * 100.0) - 1.0;
			vec2 offset = AA_JITTER * jitter / openfl_TextureSize.xy;
			color += mainPass(uv + offset);
		}
	}

	return color / AA_TOTAL_PASSES;
}

void main() {
	vec2 uv = openfl_TextureCoordv;
	vec4 col = antialias(uv);
	col.rgb *= extraTint;
	gl_FragColor = col;
}
