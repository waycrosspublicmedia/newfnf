// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

#define PI 3.14159265359

// Web port: 12 directions (outline is at most 2 px wide) and no work at WIDTH 0.
#define SAMPLES 12

uniform float WIDTH;
uniform vec4 COLOR;

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 v_texCoord = fragCoord.xy / iResolution.xy;
    
    vec2 catUV = fragCoord.xy / iResolution.xy;
    vec2 texel = 1.0 / iResolution.xy;

    //OUTLINE
    // At WIDTH 0 every ring sample is this pixel, so the result is exactly this.
    if (WIDTH <= 0.0) { vec4 t = texture(iChannel0, catUV); fragColor = mix(COLOR * t.a, t, t.a); return; }
    float outlineAlpha = 0.;
	float angle = 0.0;
	for( int i=0; i<SAMPLES; i++ ){
		angle += 1.0/(float(SAMPLES)/2.0) * PI;
		vec2 testPoint = catUV + vec2(
            WIDTH * texel.x * cos(angle),
            WIDTH * texel.y * sin(angle)
        );
        testPoint = clamp(testPoint, vec2(0.0), vec2(1.0));
		float sampledAlpha = texture( iChannel0,  testPoint ).a;
		outlineAlpha = max( outlineAlpha, sampledAlpha );
	}
	fragColor = mix( vec4(0.0), COLOR, outlineAlpha );

	//TEXTURE
	vec4 tex0 = texture( iChannel0, v_texCoord );
	fragColor = mix( fragColor, tex0, tex0.a );
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}