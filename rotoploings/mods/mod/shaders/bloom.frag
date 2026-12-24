#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

uniform float exposure;
uniform float bloomThreshold;
uniform float bloomIntensity;
uniform float bloomBlur;

// linear to tonemapped
vec3 ACES(vec3 x) {
    return x*(2.51*x + .03) / (x*(2.43*x + .59) + .14); // https://knarkowicz.wordpress.com/2016/01/06/aces-filmic-tone-mapping-curve/
}

// tonemapped to linear
vec3 ACES_Inv(vec3 x) {
    return (sqrt(-10127.*x*x + 13702.*x + 9.) + 59.*x - 3.) / (502. - 486.*x); // thanks to https://www.wolframalpha.com/input?i=2.51y%5E2%2B.03y%3Dx%282.43y%5E2%2B.59y%2B.14%29+solve+for+y
}

vec3 changeExposure(vec3 col, vec3 b) {
    b *= col;
    return b/(b-col+1.);
}

vec3 changeExposure(vec3 col, float b) {
    return changeExposure(col, vec3(b));
}

vec4 blend(in vec2 Coord, in sampler2D Tex, in float MipBias)
{
	vec2 TexelSize = MipBias/iResolution.xy;

	vec4 Color = texture(Tex, Coord);
    
    // Take 6 samples from the texture (Thanks to Envy24 for optimizing)
    // Web port: rings at 1, 1/2 and one ring at the mean of 1/3..1/6 (weight 4): 13 reads, not 25.
    for (int webR = 0; webR < 3; webR++) {
        float inv = webR == 0 ? 1.0 : (webR == 1 ? 0.5 : 0.2416667);
        float webRing = webR == 2 ? 4.0 : 1.0;
        Color += webRing * texture(Tex, Coord + vec2( TexelSize.x, TexelSize.y)*inv);
        Color += webRing * texture(Tex, Coord + vec2(-TexelSize.x, TexelSize.y)*inv);
        Color += webRing * texture(Tex, Coord + vec2( TexelSize.x,-TexelSize.y)*inv);
        Color += webRing * texture(Tex, Coord + vec2(-TexelSize.x,-TexelSize.y)*inv);
    }

	return Color/24.0;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec4 texColor = texture(iChannel0, uv);
    vec3 col = texColor.rgb;

    col = pow(col, vec3(2.2));
    col = ACES_Inv(col);

    // Apply exposure
    float e = exp2(exposure); // Convert EV-style exposure to multiplier
    col *= e;
    col = pow(ACES(col), vec3(1.0 / 2.2));

    vec4 highlight = clamp(blend(uv, iChannel0, bloomBlur) - bloomThreshold, 0.0, 1.0)
                     * (1.0 / (1.0 - bloomThreshold));
    vec3 finalColor = 1.0 - (1.0 - col) * (1.0 - highlight.rgb * bloomIntensity);

    fragColor = vec4(finalColor, texColor.a);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}