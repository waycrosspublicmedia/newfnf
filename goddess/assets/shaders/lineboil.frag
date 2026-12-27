// web-skip: strength==0
#pragma header

uniform float time;
uniform float strength;
uniform float fps;
uniform vec2 scale;
uniform sampler2D noise;

#define BOIL_OFFSET vec2(3.141592653589793, 2.718281828459045)

void main() {
    vec2 uv = openfl_TextureCoordv.xy;
    vec2 safeScale = max(scale, vec2(0.0001));

    // Keep the distortion tied to the sprite UV, while using fract() so the noise wraps.
    vec2 noiseUv = fract(uv / safeScale);

    // Advance the noise pattern over time like the Godot version.
    vec2 noiseOffset = vec2(floor(time * fps)) * BOIL_OFFSET;
    float noiseSample = texture2D(noise, noiseUv + noiseOffset).r * 6.283185307179586;

    // Convert the noise sample to a 2D direction and offset the UV.
    vec2 direction = vec2(cos(noiseSample), sin(noiseSample));
    vec2 squiggleUv = uv + direction * strength * 0.01;

    gl_FragColor = flixel_texture2D(bitmap, squiggleUv);
}
