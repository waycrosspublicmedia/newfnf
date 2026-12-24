#pragma header
// web-skip: size==0
uniform float directions;
uniform float quality;
uniform float size;
uniform float iTime;
void main(){
 vec2 uv=openfl_TextureCoordv;vec4 base=flixel_texture2D(bitmap,uv);
 if(abs(size)<0.0001){gl_FragColor=base;return;}
 vec2 r=vec2(size)*0.65/openfl_TextureSize;
 vec4 blur=base;
 blur+=flixel_texture2D(bitmap,uv+vec2(r.x,0.0));blur+=flixel_texture2D(bitmap,uv-vec2(r.x,0.0));
 blur+=flixel_texture2D(bitmap,uv+vec2(0.0,r.y));blur+=flixel_texture2D(bitmap,uv-vec2(0.0,r.y));
 vec2 d=r*0.70710678;
 blur+=flixel_texture2D(bitmap,uv+d);blur+=flixel_texture2D(bitmap,uv-d);
 blur+=flixel_texture2D(bitmap,uv+vec2(d.x,-d.y));blur+=flixel_texture2D(bitmap,uv+vec2(-d.x,d.y));
 gl_FragColor=blur/9.0;
}
