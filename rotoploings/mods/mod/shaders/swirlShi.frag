// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header


// end of ShadertoyToFlixel header

#define resolution openfl_TextureSize
uniform float time;
uniform vec2 mouse; // not used here
uniform vec3 bgColor;
uniform vec3 lineColor;

vec2 hash(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(.1031, .1030, .0973));
    p3 += dot(p3, p3.yzx+33.33);
    return fract((p3.xx+p3.yz)*p3.zy) * 2.0 - vec2(1.0);
}

float noise(in vec2 p) {
    const float K1 = 0.366025404; // (sqrt(3) - 1) / 2;
    const float K2 = 0.211324865; // (3 - sqrt(3)) / 6;

    vec2 i = floor(p + (p.x + p.y) * K1);
    vec2 a = p - i + (i.x + i.y) * K2;
    float m = step(a.y, a.x);
    vec2 o = vec2(m, 1.0 - m);
    vec2 b = a - o + K2;
    vec2 c = a - 1.0 + 2.0 * K2;
    vec3 h = max(0.5 - vec3(dot(a, a), dot(b, b), dot(c, c)), 0.0);
    vec3 n = h * h * h * h * vec3(dot(a, hash(i + 0.0)), dot(b, hash(i + o)), dot(c, hash(i + 1.0)));
    return dot(n, vec3(70.0));
}

void main() {
    vec2 uv = (gl_FragCoord.xy - 0.5 * resolution.xy) / resolution.y;

    uv = vec2(noise(uv + time * 0.1), noise(uv + 10.0));
    float d = uv.x - uv.y;
    d *= 20.0;
    d = sin(d);
    d = d * 0.5 + 0.5;
    d = 1.0 - d;

    d = smoothstep(0.1, 0.1, d);

    vec3 col = vec3(mix(vec3(lineColor), vec3(bgColor), d));

    if (gl_FragCoord.a == 0.0)
    {
        gl_FragColor = vec4(0.0);
    }

    gl_FragColor = vec4(col, 1.0);
}