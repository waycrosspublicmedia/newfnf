#pragma header

uniform float strength;
uniform float pixel;
uniform float colorBoost;

void main()
{
    vec2 uv = openfl_TextureCoordv;

    vec2 p = pixel * vec2(1.0 / openfl_TextureSize.x, 1.0 / openfl_TextureSize.y);
    uv = floor(uv / p) * p;

    vec4 col = texture2D(bitmap, uv);

    col.rgb = floor(col.rgb * (-30.0 + strength * -30.0)) / (-14.0 + strength * -14.0);

    float avg = (col.r + col.g + col.b) / 3.0;
    col.rgb = mix(vec3(avg), col.rgb, 5.0 + colorBoost);

    col.rgb = (col.rgb - 0.5) * (1.0 + strength * 2.0) + 0.5;

    col.rg += sin(uv.yx * 40.0) * 0.01 * strength;

    gl_FragColor = col;
}