#pragma header
vec2 uv;
vec2 fragCoord;
vec2 iResolution;
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

uniform float Threshold;
uniform float Intensity;

vec4 blend(in vec2 Coord, in sampler2D Tex, in float MipBias) {
	vec2 TexelSize = MipBias/iResolution.xy;

	vec4 Color = texture(Tex, Coord);
    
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

void mainImage() {
    uv = openfl_TextureCoordv.xy;
    fragCoord = openfl_TextureCoordv*openfl_TextureSize;
    iResolution = openfl_TextureSize;

	vec2 uv = (fragCoord.xy/iResolution.xy)*vec2(1.0,1.0);

	vec4 Color = texture(iChannel0, uv);

	vec4 Highlight = clamp(blend(uv, iChannel0, 4.0)-Threshold,0.0,1.0)*1.0/(1.0-Threshold);

	fragColor = 1.0-(1.0-Color)*(1.2-Highlight*Intensity);
}