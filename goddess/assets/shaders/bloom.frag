// web-skip: brightness==1
#pragma header

#define PI 3.1415926535897932384626433832795
#define TWO_PI (PI*2.0)

uniform float brightness;
uniform float directions;
uniform int quality;
uniform float size;

void main(void) {
    vec2 uv = openfl_TextureCoordv.xy;
    vec4 color = flixel_texture2D(bitmap, uv);
    vec4 bloom = color;

    if (brightness == 1. && size == 0.) {
        gl_FragColor = color;
        return; // no need for all dat :D
    }

    float maxApply = 0.0;

    float q = float(quality);
    for (int a = 0; a < 8; a++) {
        float d = float(a) * TWO_PI / 8.0;
        vec2 dir = vec2(sin(d), cos(d)) * size / openfl_TextureSize.yx;
        float cut = step(0.0, dir.x) + step(0.0, dir.y);
        for (int j = 1; j <= 4; j++) {
            float i = float(j) / q;
            bloom += flixel_texture2D(bitmap, uv + dir * i);
            bloom *= mix(1.0, 1.0 - (i / q), cut);
        }
    }
    maxApply = 32.0;

    float brightnessFactor = 1.0 - (1.0 / maxApply);
    bloom /= maxApply;

    float brightnessApply = brightness;
    if (brightness < 1.5)
        brightnessApply = mix(1.5, 0.0, abs(1.0-((brightness-1.0)*2.)));

    gl_FragColor = color + ((bloom * brightnessFactor) * brightnessApply);
    // if (uv.x > 0.5) gl_FragColor = vec4(brightnessApply, brightnessApply, brightnessApply, 1.0);
}