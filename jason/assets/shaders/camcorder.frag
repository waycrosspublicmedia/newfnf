#pragma header

uniform float uTime;

float rand(vec2 co) {
    return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

vec3 tex(vec2 uv) {
    return flixel_texture2D(bitmap, uv).rgb;
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    float a = flixel_texture2D(bitmap, uv).a;

    float o = 0.003;
    vec3 col = tex(uv) * 0.4;
    col += tex(uv + vec2(o, 0.0)) * 0.15;
    col += tex(uv - vec2(o, 0.0)) * 0.15;
    col += tex(uv + vec2(0.0, o)) * 0.15;
    col += tex(uv - vec2(0.0, o)) * 0.15;

    float w = 0.012;
    vec3 glow = tex(uv + vec2(w, 0.0)) + tex(uv - vec2(w, 0.0)) + tex(uv + vec2(0.0, w)) + tex(uv - vec2(0.0, w));
    glow = max(glow * 0.25 - 0.45, 0.0);
    col += glow * 1.2;

    float luma = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(col, vec3(luma) * vec3(1.2, 1.05, 0.4), 0.65);
    col = (col - 0.5) * 1.25 + 0.5;
    col *= 1.15;

    float hi = smoothstep(0.65, 1.0, luma);
    col += hi * vec3(0.3, 0.0, 0.25);
    float lo = 1.0 - smoothstep(0.0, 0.35, luma);
    col += lo * vec3(0.03, 0.0, 0.05);

    float t = floor(uTime * 15.0);
    vec2 g = floor(uv * vec2(640.0, 480.0));
    vec3 n = vec3(rand(g + t * 1.7), rand(g + t * 2.3 + 17.0), rand(g + t * 3.1 + 43.0)) - 0.5;
    float amt = 0.22 * (1.2 - clamp(luma, 0.0, 1.0) * 0.6);
    col += n * amt;
    col += (rand(g + t * 4.9 + 91.0) - 0.5) * 0.1;

    vec2 q = uv - 0.5;
    col *= 1.0 - dot(q, q) * 1.1;
    col *= 0.98 + 0.02 * sin(uTime * 45.0);

    gl_FragColor = vec4(clamp(col, 0.0, 1.0), a);
}
