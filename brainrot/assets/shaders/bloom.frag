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

    // Web port: 16-sample weighted spiral instead of directions x quality rings.
    {
        float webSpin = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) * 6.28318530718;
        for (int webK = 0; webK < 16; webK++) {
            float webF = (float(webK) + 0.5) / 16.0;
            float webA = float(webK) * 2.39996323 + webSpin;
            vec2 sampleUV = clamp(uv + vec2(sin(webA), cos(webA)) * (size * webF) / openfl_TextureSize.yx, vec2(0.0), vec2(1.0));
            float weight = exp(-2.0 * webF);
            bloom += max(flixel_texture2D(bitmap, sampleUV) - threshold, 0.0) * weight;
            weightSum += weight;
        }
    }

    if (weightSum > 0.0) {
        bloom /= weightSum;
    }

    gl_FragColor = color + (bloom * brightness);
}