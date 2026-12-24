#pragma header
// web-skip: brightness==1&size==0

// Web port: GLSL ES 1.0 rewrite of the original. WebGL needs constant loop bounds and no implicit
// int/float conversion; the maths is unchanged (directions/quality are capped at 64).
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

    if (brightness == 1.0 && size == 0.0) {
        gl_FragColor = color;
        return;
    }

    float q = float(quality);
    float dirStep = TWO_PI / directions;
    float maxApply = 0.0;

    for (int di = 0; di < 64; di++) {
        float d = float(di) * dirStep;
        if (d >= TWO_PI) break;
        for (int qi = 1; qi <= 64; qi++) {
            float i = float(qi) / q;
            if (i > 1.0) break;
            float x_movement = (sin(d) * size * i) / openfl_TextureSize.y;
            float y_movement = (cos(d) * size * i) / openfl_TextureSize.x;
            bloom += flixel_texture2D(bitmap, uv + vec2(x_movement, y_movement));
            bloom *= mix(1.0, 1.0 - (i / q), step(0.0, x_movement) + step(0.0, y_movement));

            maxApply += 1.0;
        }
    }

    float brightnessFactor = 1.0 - (1.0 / maxApply);
    bloom /= maxApply;

    float brightnessApply = brightness;
    if (brightness < 1.5)
        brightnessApply = mix(1.5, 0.0, abs(1.0-((brightness-1.0)*2.0)));

    gl_FragColor = color + ((bloom * brightnessFactor) * brightnessApply);
}
