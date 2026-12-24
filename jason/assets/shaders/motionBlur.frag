#pragma header

uniform float x; // direction x
uniform float y; // direction y
uniform float strength; // blur strength

// Web port: 12 jittered taps instead of 30.
const int nsamples = 12;

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec2 velocity = vec2(x, y) * strength;
    vec4 color = vec4(0.0);

    for(int i = 0; i < nsamples; i++) {
        float t = (float(i) + fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715))))) / float(nsamples) - 0.5;
        color += texture2D(bitmap, uv + velocity * t);
    }
    
    gl_FragColor = color / float(nsamples);
}
