//SHADERTOY PORT FIX
#pragma header
vec2 uv;
vec2 fragCoord;
vec2 iResolution;
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main
//SHADERTOY PORT FIX

uniform float skew;



float lerpp(float a, float b, float t){
	return a + (b - a) * t;
}
void main(void){
    uv = openfl_TextureCoordv.xy;
    fragCoord = openfl_TextureCoordv*openfl_TextureSize;
    iResolution = openfl_TextureSize;

	float dfb = uv.y;
	vec4 c = vec4(0.0,0.0,0.0,0.0);
	vec2 pos = uv;
	pos.x = uv.x+(skew*dfb);
	if(pos.x > 0.0 && pos.x < 1.0){
		gl_FragColor = flixel_texture2D( bitmap, pos);
	}
	
}
