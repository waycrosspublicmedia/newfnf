#pragma header
// web-skip: uOpacity==0

uniform sampler2D overlayTex;
uniform float uOpacity;
uniform float uBlue;

float lum(vec3 c) {
	return dot(c, vec3(0.3, 0.59, 0.11));
}

vec3 clipColor(vec3 c) {
	float l = lum(c);
	float n = min(min(c.r, c.g), c.b);
	float x = max(max(c.r, c.g), c.b);
	if (n < 0.0) c = l + (c - l) * l / (l - n);
	if (x > 1.0) c = l + (c - l) * (1.0 - l) / (x - l);
	return c;
}

vec3 setLum(vec3 c, float l) {
	return clipColor(c + (l - lum(c)));
}

void main() {
	vec4 base = flixel_texture2D(bitmap, openfl_TextureCoordv);
	vec4 over = texture2D(overlayTex, openfl_TextureCoordv);

	vec3 baseColor = base.a > 0.0 ? base.rgb / base.a : vec3(0.0);
	vec3 overColor = over.a > 0.0 ? over.rgb / over.a : vec3(0.0);

	overColor = mix(overColor, overColor.bgr, uBlue);

	vec3 blended = setLum(overColor, lum(baseColor));
	vec3 result = mix(baseColor, blended, over.a * uOpacity);

	gl_FragColor = vec4(result * base.a, base.a);
}