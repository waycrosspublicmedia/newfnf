#pragma header
uniform float progress;
uniform vec2 resoltuion;
void main()
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = openfl_TextureCoordv;
    
    // [0, 1] --> [-1, 1]
    uv = uv * 2.0 - 1.0;
    
    // Default aspect is 1:1, we want 16:9 (or whatever) so we elongate our x-axis
    float aspect = 1280.0 / 720.0;
    uv.x *= aspect;

    // Length of line from screen-centre [0, 0] to current uv position
    float d = length(uv);
    
    // Anything within the circle has a length of 1 or less
    // The step function returns 0 if the value (d) is less then the threshold (1.0)
    float circle = step(progress, d);
    
    // Output to screen
    gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0);
    gl_FragColor.a *= circle;

}