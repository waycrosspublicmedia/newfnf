#pragma header
// web-skip: distortion==0

//	 CHROMATIC ABBERATION https://www.shadertoy.com/view/wsdBWM
//	 by Tech_ (ported by lunar) 

uniform float distortion;

vec2 PincushionDistortion(vec2 uv, float strength) 
{
	vec2 st = uv - vec2(0.5, 0.5);
    float uvD = dot(st, st);
    // Equivalent radial warp, without atan/sin/cos/sqrt per color channel.
    return vec2(0.5) + st * (1.0 - strength * uvD);
}

vec4 ChromaticAbberation(sampler2D tex, vec2 uv) 
{
    float rChannel = flixel_texture2D(tex, PincushionDistortion(uv, ((0.3 * distortion) * 0.9) + (distortion * 0.1))).r;
    float gChannel = flixel_texture2D(tex, PincushionDistortion(uv, ((0.15 * distortion) * 0.9) + (distortion * 0.1))).g;
    float bChannel = flixel_texture2D(tex, PincushionDistortion(uv, ((0.075 * distortion) * 0.9) + (distortion * 0.1))).b;
    vec3 color = vec3(rChannel, gChannel, bChannel);

    vec4 retColor = vec4(color, flixel_texture2D(tex, uv).a);
    return retColor;
}

void main()
{
    if (distortion == 0.0) {
        gl_FragColor = flixel_texture2D(bitmap, openfl_TextureCoordv);
        return;
    }
    gl_FragColor = ChromaticAbberation(bitmap, openfl_TextureCoordv);
}