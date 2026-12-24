// Web port: same disk blur as https://www.shadertoy.com/view/Xltfzj, but with a fixed 24-sample
// Vogel (golden-angle) spiral and a per-pixel rotation instead of directions*quality rings.
// 4score's shadows used 16x16 = 257 reads per pixel (12 fps on phones); this is 25 reads.
// The directions/quality uniforms are still declared so scripts that set them keep working.

#pragma header
// web-skip: size==0

uniform float directions;
uniform float quality;
uniform float size; // blur radius in pixels

const int SAMPLES = 24;
const float GOLDEN = 2.39996323;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec2 radius = size / openfl_TextureSize.xy;
    // Keeps the legacy uniforms referenced (an unused input is compiled away and setting it fails).
    radius *= step(-1.0, directions + quality);

    // Per-pixel random rotation hides the sample pattern; at shadow alpha it reads as a smooth blur.
    float spin = fract(sin(dot(gl_FragCoord.xy, vec2(12.9898, 78.233))) * 43758.5453) * 6.28318530718;

    vec4 color = flixel_texture2D(bitmap, uv);
    for (int i = 0; i < SAMPLES; i++)
    {
        float f = float(i) + 0.5;
        float r = sqrt(f / float(SAMPLES));
        float a = f * GOLDEN + spin;
        color += flixel_texture2D(bitmap, uv + vec2(cos(a), sin(a)) * radius * r);
    }
    gl_FragColor = color / float(SAMPLES + 1);
}
