#pragma header
// WEB PORT: same result as the mod's sunsetShader.frag, made cheaper for browsers: nothing to do while
// mixAmount is 0 (most of I Luv U), and the per-layer hue/contrast/saturation constants are precomputed.

uniform float mixAmount;

const vec3 grayscaleValues = vec3(0.3098039215686275, 0.607843137254902, 0.0823529411764706);
const float mixMultiplier = 0.8;
const mat3 HUE1 = mat3(0.992086988, 0.005120382, -0.027336150, -0.024517581, 1.004712315, 0.025388699, 0.032430593, -0.009832697, 1.001947451);
const mat3 HUE2 = mat3(0.862902489, 0.069078582, -0.279305550, -0.215780170, 1.031692322, 0.319907258, 0.352877681, -0.100770903, 0.959398292);

vec3 BlendMode_HardLight(vec3 base, vec3 blend){
	return mix(2.0*base*blend, 1.0 - 2.0*(1.0-base)*(1.0-blend), step(0.5000001, blend));
}

vec3 hsbc(vec3 color, float brightness, mat3 hue, float contrast, float saturation){
	color = hue * (color + brightness / 255.0);
	color = clamp((color - 0.25) * contrast + 0.25, 0.0, 1.0);
	vec3 grayscale = vec3(dot(color, grayscaleValues));
	return clamp(mix(grayscale, color, saturation), 0.0, 1.0);
}

vec4 applyColorEffect(vec4 base, vec2 a, vec2 r, vec2 g, vec2 b){
	return clamp(vec4(base.r * r.x + r.y/255.0, base.g * g.x + g.y/255.0, base.b * b.x + b.y/255.0, base.a * a.x + a.y/255.0), 0.0, 1.0);
}

void main(){
	vec4 textureColor = flixel_texture2D(bitmap, openfl_TextureCoordv);
	if(mixAmount <= 0.0 || textureColor.a <= 0.0){
		gl_FragColor = textureColor;
		return;
	}
	vec4 unmultColor = vec4(textureColor.rgb/textureColor.a, textureColor.a);

	vec4 layer1 = vec4(hsbc(unmultColor.rgb, -30.0, HUE1, 1.240714830, 2.980000000), unmultColor.a);
	layer1 = applyColorEffect(layer1, vec2(0.57, -26.0), vec2(0.1, -108.0), vec2(0.73, 30.0), vec2(0.89, -5.0));

	vec3 layer2 = mix(hsbc(unmultColor.rgb, 1.0, HUE2, 1.107412166, 1.120000000), vec3(1.0, 0.6, 0.4), 0.48);
	float layer2a = unmultColor.a;

	vec4 layer3 = applyColorEffect(unmultColor, vec2(0.31, -24.0), vec2(-0.16, -125.0), vec2(0.73, 31.0), vec2(0.89, -106.0));

	vec3 finalColor = clamp(mix(unmultColor.rgb, abs(unmultColor.rgb - layer1.rgb), layer1.a), 0.0, 1.0);
	finalColor = clamp(mix(finalColor, BlendMode_HardLight(finalColor, layer2), layer2a), 0.0, 1.0);
	finalColor = clamp(mix(finalColor, max(vec3(0.0), finalColor - layer3.rgb), layer3.a), 0.0, 1.0);

	gl_FragColor = vec4(mix(unmultColor.rgb, finalColor, mixAmount * mixMultiplier) * textureColor.a, textureColor.a);
}
