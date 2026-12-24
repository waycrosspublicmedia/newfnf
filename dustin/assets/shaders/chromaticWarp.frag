#pragma header
// web-skip: distortion==0

//	 CHROMATIC ABBERATION https://www.shadertoy.com/view/wsdBWM
//	 by Tech_ (ported by lunar)

uniform float distortion;

vec2 PincushionDistortion(in vec2 uv, float strength)
{
	vec2 st = uv - 0.5;
    return 0.5 + st * (1.0 - strength * dot(st, st)); // Web port: same result without trigonometry
}

vec4 ChromaticAbberation(sampler2D tex, in vec2 uv)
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
    gl_FragColor = ChromaticAbberation(bitmap, openfl_TextureCoordv);
}