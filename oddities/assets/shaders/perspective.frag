#pragma header
uniform float iTime;
void main(){
 vec2 uv=openfl_TextureCoordv;
 float dx=abs(uv.x-0.5),dy=abs(uv.y-0.5);
 float direction=uv.y<=0.5?1.0:-1.0;
 vec2 coords=vec2(uv.x,uv.y+dx*dx*dy*direction);
 gl_FragColor=flixel_texture2D(bitmap,coords);
}
