#pragma header
const float dim=1.8;
const float Directions=16.0;
const float Quality=5.0;
const float Size=18.0;
void main(){
 vec2 uv=openfl_TextureCoordv;
 vec4 raw=texture2D(bitmap,uv),base=flixel_texture2D(bitmap,uv);
 float samples=max(1.0,Quality*Directions);
 float divisor=max(0.0001,dim*samples-15.0);
 if(abs(Size)<0.0001){gl_FragColor=base/max(dim,0.0001)+(raw+base*samples)/divisor;return;}
 vec2 r=vec2(Size)*0.65/openfl_TextureSize;
 vec4 blur=base;
 blur+=flixel_texture2D(bitmap,uv+vec2(r.x,0.0));blur+=flixel_texture2D(bitmap,uv-vec2(r.x,0.0));
 blur+=flixel_texture2D(bitmap,uv+vec2(0.0,r.y));blur+=flixel_texture2D(bitmap,uv-vec2(0.0,r.y));
 vec2 d=r*0.70710678;
 blur+=flixel_texture2D(bitmap,uv+d);blur+=flixel_texture2D(bitmap,uv-d);
 blur+=flixel_texture2D(bitmap,uv+vec2(d.x,-d.y));blur+=flixel_texture2D(bitmap,uv+vec2(-d.x,d.y));
 gl_FragColor=base/max(dim,0.0001)+(raw+(blur/9.0)*samples)/divisor;
}
