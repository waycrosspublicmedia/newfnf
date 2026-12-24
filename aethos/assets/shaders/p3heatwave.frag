// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

float rand(vec2 n)
{ 
    return fract(sin(dot(n, vec2(12.9898, 4.1414))) * 43758.5453);
}

float noise(vec2 n)
{
    const vec2 d = vec2(0.0, 1.0);
    vec2 b = floor(n), f = smoothstep(vec2(0.0), vec2(1.0), fract(n));
    
    return mix(mix(rand(b), rand(b + d.yx), f.x), mix(rand(b + d.xy), rand(b + d.yy), f.x), f.y);
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
	vec2 p_m = fragCoord.xy / iResolution.xy;
    vec2 p_d = p_m;
    
    p_d.y -= iTime * 0.1;
    
    vec4 dst_map_val = vec4(noise(p_d * vec2(30)));
    vec2 dst_offset = dst_map_val.xy;
    
    dst_offset -= vec2(0.5,0.5);
    dst_offset *= 0.5;
    dst_offset *= 0.01;
    dst_offset *= (1. - p_m.t);
    
    vec2 dist_tex_coord = p_m.st + dst_offset;
    fragColor = texture(iChannel0, dist_tex_coord);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}