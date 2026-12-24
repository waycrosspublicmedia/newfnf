#pragma header
// web-skip: brightness<=0|size<=0

#define PI 3.1415926535897932384626433832795
#define TWO_PI (PI * 2.0)

uniform float brightness;
uniform float threshold;
uniform float directions;
uniform int quality;
uniform float size;

void main(void) {
    vec2 uv = openfl_TextureCoordv.xy;
    vec4 color = flixel_texture2D(bitmap, uv);
    
    if (brightness <= 0.0 || size <= 0.0) {
        gl_FragColor = color;
        return;
    }

    vec4 bloom = vec4(0.0);
    float weightSum = 0.0;

    vec4 highlight = max(color - threshold, 0.0);

    // Web port: 12 reads on two staggered rings with the original falloff.
    vec2 px = size / openfl_TextureSize.yx;
    for (int webK = 0; webK < 6; webK++) {
        float a = float(webK) * 1.04719755;
        vec2 inner = vec2(sin(a), cos(a)) * 0.28, outer = vec2(sin(a + 0.52359878), cos(a + 0.52359878)) * 0.76;
        bloom += max(flixel_texture2D(bitmap, clamp(uv + inner * px, vec2(0.0), vec2(1.0))) - threshold, 0.0) * 0.106;
        bloom += max(flixel_texture2D(bitmap, clamp(uv + outer * px, vec2(0.0), vec2(1.0))) - threshold, 0.0) * 0.060667;
    }
    weightSum = 1.0;

    if (weightSum > 0.0) {
        bloom /= weightSum;
    }

    gl_FragColor = color + (bloom * brightness);
}