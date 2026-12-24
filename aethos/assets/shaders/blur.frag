// https://www.shadertoy.com/view/Xltfzj

#pragma header
// web-skip: size<=0
vec2 uv;
uniform float iTime;
    
uniform float directions; // BLUR DIRECTIONS (Default 16.0 - More is better but slower)
uniform float quality; // BLUR QUALITY (Default 4.0 - More is better but slower)
uniform float size; // BLUR SIZE (Radius)
    
void main()
{
    uv = openfl_TextureCoordv.xy;

    // Web perf: a zero-size blur averages identical samples; skip the 64+ fetches.
    if (size <= 0.0) {
        gl_FragColor = flixel_texture2D(bitmap, uv);
        return;
    }

    float Pi = 6.28318530718; // Pi*2
           
    vec2 Radius = size/openfl_TextureSize.xy;
        
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = (openfl_TextureCoordv*openfl_TextureSize) /openfl_TextureSize.xy;
    // Pixel colour
    vec4 Color = flixel_texture2D(bitmap, uv);
        
    // Blur calculations
    // Web port: 24-sample spiral instead of the directions x quality rings
    vec4 webDisk = vec4(0.0);
    {
        float webSpin = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) * 6.28318530718;
        for (int webK = 0; webK < 24; webK++) {
            float webF = (float(webK) + 0.5) / 24.0;
            float webA = float(webK) * 2.39996323 + webSpin;
            webDisk += flixel_texture2D(bitmap, uv + vec2(cos(webA), sin(webA)) * ((size) * webF) / openfl_TextureSize.xy);
        }
        webDisk /= 24.0;
    }
    Color += webDisk * (directions * quality);
        
    // Output to screen
    Color /= quality * directions + 1.0;
    gl_FragColor = Color;
}