#pragma header

uniform float iTime;
uniform float iStrength;
uniform float iSpeed;
uniform float iScale;
uniform float iCoverage;

float hash(vec2 p)
{
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

float noise(vec2 p)
{
    vec2 i = floor(p);
    vec2 f = fract(p);

    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));

    vec2 u = f * f * (3.0 - 2.0 * f);

    return mix(a, b, u.x)
         + (c - a) * u.y * (1.0 - u.x)
         + (d - b) * u.x * u.y;
}

float fbm(vec2 p)
{
    float v = 0.0;
    float a = 0.5;

    for (int i = 0; i < 4; i++)
    {
        v += noise(p) * a;
        p *= 2.0;
        a *= 0.5;
    }

    return v;
}

vec4 sampleBitmap(vec2 uv)
{
    return flixel_texture2D(bitmap, clamp(uv, 0.0, 1.0));
}

void main()
{
    vec2 uv = openfl_TextureCoordv;
    float t = iTime * iSpeed;

    vec4 original = sampleBitmap(uv);

    float alphaMask = smoothstep(0.0, 0.02, original.a);

    float bottomMask = 1.0 - smoothstep(0.08, 0.85, uv.y);
    float mask = mix(bottomMask, 1.0, clamp(iCoverage, 0.0, 1.0));
    mask *= alphaMask;

    vec2 p = vec2(uv.x * iScale * 0.6, uv.y * iScale * 1.5 - t);

    float n1 = fbm(p);
    float n2 = fbm(p + vec2(4.7, 1.3));

    float waveX = sin(uv.y * iScale * 4.0 + t * 3.0 + n1 * 6.2831853);
    float waveY = sin(uv.x * iScale * 1.5 - t * 2.0 + n2 * 6.2831853);

    vec2 offset = vec2(waveX, waveY) * iStrength * mask;
    offset += vec2(n1 - 0.5, n2 - 0.5) * iStrength * 0.8 * mask;

    float shimmer = (noise(vec2(uv.x * iScale * 6.0, uv.y * iScale * 3.0 + t * 5.0)) - 0.5) * 0.0018 * mask;
    offset.x += shimmer;

    vec4 distorted = sampleBitmap(uv + offset);

    vec4 color = mix(original, distorted, alphaMask);
    color.a = original.a;

    gl_FragColor = color;
}