#pragma header

uniform float u_amount;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec2 offset = vec2(u_amount / openfl_TextureSize.x, 0.0);

    float r = flixel_texture2D(bitmap, uv - offset).r;
    float g = flixel_texture2D(bitmap, uv).g;
    float b = flixel_texture2D(bitmap, uv + offset).b;

    gl_FragColor = vec4(r, g, b, 1.0);
}