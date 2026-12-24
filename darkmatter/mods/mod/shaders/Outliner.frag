#pragma header

uniform float amount;

vec4 layer(vec4 foreground, vec4 background) {
    return foreground * foreground.a + background * (1.0 - foreground.a);
}

vec4 replacer(vec4 col, vec3 target, vec3 replace) {
    const float threshold = 0.175;
    const float softness = 0.001; // avoid divide-by-zero

    float diff = distance(col.rgb, target) - threshold;
    float factor = clamp(diff / softness, 0.0, 1.0);
    vec3 mixed = mix(replace, col.rgb, factor);
    return vec4(mixed, col.a);
}

void main() {
    vec2 uv = openfl_TextureCoordv.xy;

    vec4 col = texture2D(bitmap, uv);

    vec3 colorReplace = vec3(amount,amount,amount); // same as vec3(amount, amount, amount)

    vec4 col_a = replacer(col, vec3(0.0, 0.0, 0.0), colorReplace);
    vec4 col_b = replacer(col_a, vec3(147.0/255.0, 81.0/255.0, 72.0/255.0), colorReplace);
    vec4 col_c = replacer(col_b, vec3(158.0/255.0, 43.0/255.0, 125.0/255.0), colorReplace);
    vec4 col_d = replacer(col_c, vec3(255.0/255.0, 45.0/255.0, 50.0/255.0), colorReplace);

    vec3 diff = col_d.rgb - col.rgb;
    float luminance = dot(diff, vec3(1.0));
    vec4 grayscale = vec4(vec3(luminance,luminance,luminance), col.a);
    grayscale.a *= amount;

    gl_FragColor = layer(grayscale, col);
}