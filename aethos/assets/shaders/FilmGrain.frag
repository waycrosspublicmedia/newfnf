#pragma header

uniform float iTime;
uniform float strength;

float random(vec2 uv)
{
    return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453123);
}

void main()
{
    vec2 uv = openfl_TextureCoordv;

    vec4 color = flixel_texture2D(bitmap, uv);

    float grain = random(uv * vec2(1280.0, 720.0) + iTime * 100.0);

    grain = (grain - 0.5) * strength;

    color.rgb += grain;

    gl_FragColor = color;
}