#pragma header
// web-skip: effect<=0&contrast==1&brightness==0|strength==0&contrast==1&brightness==0

uniform float effect;
uniform float strength;

uniform float contrast;
uniform float brightness;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec2 iResolution = vec2(1280.0, 720.0);

    vec4 color = flixel_texture2D(bitmap,uv);
    
    vec4 center = color;
    color.rgb *= contrast;
    color.rgb += vec3(brightness,brightness,brightness);

    if (effect <= 0.0 || strength == 0.0)
    {
        gl_FragColor = color;
        return;
    }


    vec2 off1 = vec2(1.3846153846) * effect;
    vec2 off2 = vec2(3.2307692308) * effect;

    color += center * 0.2270270270 * strength;
    color += flixel_texture2D(bitmap, uv + (off1 / iResolution)) * 0.3162162162 * strength;
    color += flixel_texture2D(bitmap, uv - (off1 / iResolution)) * 0.3162162162 * strength;
    color += flixel_texture2D(bitmap, uv + (off2 / iResolution)) * 0.0702702703 * strength;
    color += flixel_texture2D(bitmap, uv - (off2 / iResolution)) * 0.0702702703 * strength;

    gl_FragColor = color;
}