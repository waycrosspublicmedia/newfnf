#pragma header
// web-skip: brightness==1

#define PI 3.1415926535897932384626433832795
#define TWO_PI (PI*2.0)

uniform float brightness;
uniform float directions;
uniform float quality;
uniform float size;

void main(void) {
    vec2 uv = openfl_TextureCoordv.xy;
    vec4 color = flixel_texture2D(bitmap, uv);
    vec4 bloom = color;

    if (brightness == 1.) { // Web port: brightness 1 adds nothing, whatever the size
        gl_FragColor = color;
        return; // no need for all dat :D
    }

    // Web port: same ring weights as the original 8-direction loop, 12 reads instead of 32-80.
    vec2 px = size / openfl_TextureSize.yx;
    float brightnessFactor;
    if (quality < 5.0) {
        bloom = color * 0.000082;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, 0.72114)) * 0.000501;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.50992, 0.50992)) * 0.002443;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.66818, 0.00000)) * 0.009339;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.47248, -0.47248)) * 0.018682;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, -0.37500)) * 0.015617;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, -0.87500)) * 0.015617;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.26517, -0.26517)) * 0.015617;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.61872, -0.61872)) * 0.015617;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.37903, -0.00000)) * 0.016138;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.88793, -0.00000)) * 0.021235;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.26802, 0.26802)) * 0.032284;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.62786, 0.62786)) * 0.042480;
        brightnessFactor = 0.968750;
    } else if (quality < 8.0) {
        bloom = color * 0.000119;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, 0.67804)) * 0.001077;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.47945, 0.47945)) * 0.004109;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.62716, 0.00000)) * 0.012453;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.44347, -0.44347)) * 0.023195;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, -0.33333)) * 0.018015;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, -0.83333)) * 0.018015;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.23570, -0.23570)) * 0.018015;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.58926, -0.58926)) * 0.018015;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.33810, -0.00000)) * 0.018722;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.84822, -0.00000)) * 0.024482;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.23907, 0.23907)) * 0.034871;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.59978, 0.59978)) * 0.045600;
        brightnessFactor = 0.979167;
    } else {
        bloom = color * 0.000119;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, 0.64235)) * 0.001778;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.45421, 0.45421)) * 0.005823;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.59378, 0.00000)) * 0.015308;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.41987, -0.41987)) * 0.027077;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, -0.30000)) * 0.019976;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(0.00000, -0.80000)) * 0.019976;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.21213, -0.21213)) * 0.019976;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.56569, -0.56569)) * 0.019976;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.30511, -0.00000)) * 0.020816;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.81568, -0.00000)) * 0.027079;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.21575, 0.21575)) * 0.036820;
        bloom += flixel_texture2D(bitmap, uv + px * vec2(-0.57677, 0.57677)) * 0.047899;
        brightnessFactor = 0.987500;
    }

    float brightnessApply = brightness;
    if (brightness < 1.5)
        brightnessApply = mix(1.5, 0., abs(1.0-((brightness-1.0)*2.)));

    gl_FragColor = color + ((bloom * brightnessFactor) * brightnessApply);
    // if (uv.x > 0.5) gl_FragColor = vec4(brightnessApply, brightnessApply, brightnessApply, 1.0);
}