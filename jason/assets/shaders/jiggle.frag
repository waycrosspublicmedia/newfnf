#pragma header

uniform vec2 uBlur;
uniform vec4 uFrame;

vec4 sampleFrame(vec2 uv)
{
    vec2 lo = (uFrame.xy + 0.5) / openfl_TextureSize;
    vec2 hi = (uFrame.zw - 0.5) / openfl_TextureSize;
    return flixel_texture2D(bitmap, clamp(uv, lo, hi));
}

void main() // cj can you make it jiggle though? hah sus
{
    vec2 uv = openfl_TextureCoordv;

    if (dot(uBlur, uBlur) < 0.0001 || uFrame.z <= uFrame.x)
    {
        gl_FragColor = flixel_texture2D(bitmap, uv);
        return;
    }

    vec2 blurStep = uBlur / openfl_TextureSize;
    vec4 sum = vec4(0.0);
    for (int i = 0; i < 12; i++)
    {
        float t = float(i) / 11.0 - 0.5;
        sum += sampleFrame(uv + blurStep * t);
    }
    gl_FragColor = sum / 12.0;
}
