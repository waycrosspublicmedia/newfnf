#pragma header
uniform float iTime;

void main() {
    vec2 uv = openfl_TextureCoordv;
    // Heatwave distortion
    uv.x += sin(uv.y * 25.0 + iTime * 4.0) * 0.004;
    gl_FragColor = flixel_texture2D(bitmap, uv);
}
