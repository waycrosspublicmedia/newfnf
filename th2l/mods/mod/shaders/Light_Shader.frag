#pragma header

uniform vec4 uFrameBounds;

uniform float ang;
uniform float dist;
uniform float str;
uniform float thr;
uniform float angOffset;

uniform sampler2D altMask;
uniform bool useMask;
uniform float thr2;

uniform vec3 dropColor;
uniform float lightOpacity;

uniform float hue;
uniform float saturation;
uniform float brightness;
uniform float contrast;

uniform float AA_STAGES;

const vec3 GRAYSCALE = vec3(0.3098039215686275, 0.607843137254902, 0.0823529411764706);

const mat3 HUE_M1 = mat3(
	0.213, 0.213, 0.213,
	0.715, 0.715, 0.715,
	0.072, 0.072, 0.072
);

const mat3 HUE_M2 = mat3(
	0.787, -0.213, -0.213,
	-0.715, 0.285, -0.715,
	-0.072, -0.072, 0.928
);

const mat3 HUE_M3 = mat3(
	-0.213, 0.143, -0.787,
	-0.715, 0.140, 0.715,
	0.928, -0.283, 0.072
);

vec3 applyHueRotate(vec3 color, float hueDeg) {
	float angle = radians(hueDeg);
	mat3 m = HUE_M1 + cos(angle) * HUE_M2 + sin(angle) * HUE_M3;
	return m * color;
}

vec3 applySaturation(vec3 color, float value) {
	if (value > 0.0) {
		value *= 3.0;
	}
	value = 1.0 + (value / 100.0);

	vec3 gray = vec3(dot(color, GRAYSCALE));
	return clamp(mix(gray, color, value), 0.0, 1.0);
}

vec3 applyContrast(vec3 color, float value) {
	value = 1.0 + (value / 100.0);

	if (value > 1.0) {
		value = (((0.00852259 * exp(4.76454 * (value - 1.0))) * 1.01) - 0.0086078159) * 10.0;
		value += 1.0;
	}

	return clamp((color - 0.25) * value + 0.25, 0.0, 1.0);
}

vec3 applyHSBCEffect(vec3 color) {
	color += brightness / 255.0;
	color = applyHueRotate(color, hue);
	color = applyContrast(color, contrast);
	color = applySaturation(color, saturation);
	return color;
}

vec2 hash22(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.xx + p3.yz) * p3.zy);
}

float intensityPass(vec2 uv) {
	vec4 col = flixel_texture2D(bitmap, uv);

	if (col.a <= 0.001) {
		return 0.0;
	}

	float threshold = thr;

	if (useMask) {
		float maskB = texture2D(altMask, uv).b;
		threshold = mix(thr, thr2, step(0.0001, maskB));
	}

	vec3 straightRgb = col.rgb / col.a;
	float intensity = dot(straightRgb, GRAYSCALE);
	return step(threshold, intensity);
}

float antialias(vec2 uv) {
	const int MAX_AA = 4;
	const float AA_JITTER = 0.5;

	float stages = floor(clamp(AA_STAGES, 0.0, float(MAX_AA)));
	float value = intensityPass(uv);

	if (stages <= 0.0) {
		return value;
	}

	float totalPasses = stages * stages + 1.0;

	for (int i = 0; i < MAX_AA * MAX_AA; i++) {
		int x = i / MAX_AA;
		int y = i - MAX_AA * x;

		if (float(x) >= stages || float(y) >= stages) {
			continue;
		}

		vec2 offset = AA_JITTER * (2.0 * hash22(vec2(float(x), float(y))) - 1.0) / openfl_TextureSize.xy;
		value += intensityPass(uv + offset);
	}

	return value / totalPasses;
}

vec3 createDropShadow(vec3 color, float inAlpha, out float outAlpha) {
	outAlpha = inAlpha;

	if (lightOpacity <= 0.0 || str <= 0.0) {
		return color;
	}

	float intensity = antialias(openfl_TextureCoordv);

	float angle = ang + angOffset;
	vec2 dir = vec2(cos(angle), -sin(angle));
	vec2 checkedPixel = openfl_TextureCoordv + dir * (vec2(dist) / openfl_TextureSize.xy);

	float dropShadowAmount = 0.0;

	if (
		checkedPixel.x > uFrameBounds.x &&
		checkedPixel.y > uFrameBounds.y &&
		checkedPixel.x < uFrameBounds.z &&
		checkedPixel.y < uFrameBounds.w
	) {
		// .a from flixel_texture2D is the real alpha (not premultiplied against itself).
		dropShadowAmount = flixel_texture2D(bitmap, checkedPixel).a;
	}

	float rimAmount = clamp((1.0 - dropShadowAmount) * str * intensity * lightOpacity, 0.0, 1.0);
	outAlpha = max(inAlpha, rimAmount);

	return mix(color, dropColor, rimAmount);
}

void main() {
	vec4 col = flixel_texture2D(bitmap, openfl_TextureCoordv);
	if (col.a <= 0.001) {
		gl_FragColor = vec4(0.0);
		return;
	}

	vec3 unpremultipliedColor = col.rgb / col.a;
	vec3 outColor = applyHSBCEffect(unpremultipliedColor);

	float outAlpha;
	outColor = createDropShadow(outColor, col.a, outAlpha);

	gl_FragColor = vec4(outColor * outAlpha, outAlpha);
}
