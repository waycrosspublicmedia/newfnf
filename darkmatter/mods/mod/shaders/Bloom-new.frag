#pragma header
// web-skip: strength==0
uniform float strength;
void main(){
 vec4 color=flixel_texture2D(bitmap,openfl_TextureCoordv);
 color.rgb=min(color.rgb*(1.0+0.1296*strength),vec3(color.a));
 gl_FragColor=color;
}
