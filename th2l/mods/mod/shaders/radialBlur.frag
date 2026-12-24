#pragma header
// web-skip: blurWidth==0

uniform float cx;        // center x (0.0 to 1.0)
uniform float cy;        // center y (0.0 to 1.0)
uniform float blurWidth; // blur strength (0.0 = none, higher = stronger)

const int nsamples = 12; // Web port: was 30
const float blurStart = 1.0;

void main()
{
    vec2 center = vec2(cx, cy);
    vec2 uv = openfl_TextureCoordv;
    vec2 dir = uv - center;
    
    vec4 color = texture2D(bitmap, uv);
    
    if (blurWidth == 0.0) { gl_FragColor = color; return; }
    float webJitter = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) - 0.5;
    float stepSize = blurWidth / float(nsamples - 1);
    
    for (int i = 1; i < nsamples; i++)
    {
        float scale = blurStart + (float(i) + webJitter) * stepSize;
        vec2 sampleUV = center + dir * scale;
        color += texture2D(bitmap, sampleUV);
    }
    
    color /= float(nsamples);
    
    gl_FragColor = color;
}