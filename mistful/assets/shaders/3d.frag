#pragma header
// web-skip: curveX==0&curveY==0

// Web port: no initial values on these (mainMenuBG sets both every frame). Never write that keyword in a comment: OpenFL parses it.
uniform float curveX;
uniform float curveY;

void main() {
    vec2 pos = openfl_TextureCoordv;
    vec2 newPos = vec2((openfl_TextureCoordv.x * (1.0 - openfl_TextureCoordv.y)) + ((openfl_TextureCoordv.x + curveX) * openfl_TextureCoordv.y), openfl_TextureCoordv.y * (1.0 + curveY));
    gl_FragColor = flixel_texture2D(bitmap, newPos);
}