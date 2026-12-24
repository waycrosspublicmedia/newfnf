#pragma header
uniform float iTime;
void main() {
    vec2 uv = openfl_TextureCoordv.xy;
    uv.x -= 0.5;
    uv.y *= cos(uv.x / 1.4);
    uv.x += 0.5;
    gl_FragColor = flixel_texture2D(bitmap, uv);
}
