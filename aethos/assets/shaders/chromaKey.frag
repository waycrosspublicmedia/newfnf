#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define iChannel0 bitmap
uniform sampler2D iChannel1;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec4 tex = flixel_texture2D(iChannel0,uv);
    float newG = min(tex.g, max(tex.r, tex.b));
    float d = abs(tex.g - newG);
    tex.g = newG;
    if (d > 0.0) {
        uv.y = 1.0 - uv.y;
        vec4 tex2 = flixel_texture2D(iChannel1, uv);
        tex = mix(tex, tex2, smoothstep(0.0, 0.33, d));
        tex.a *= 1.0 - smoothstep(0.0, 0.33, d);
    }

    fragColor = tex;
}

void main() {
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}
