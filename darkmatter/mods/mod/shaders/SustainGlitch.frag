#pragma header
uniform float iTime;
uniform float strength;
float displacement(float blocks,vec2 uv){return (fract(sin(dot(vec2(iTime,floor(uv.y*blocks)),vec2(12.9898,78.233)))*43758.5453)*2.0-1.0)*0.00375*strength;}
void main(){
 vec2 uv=openfl_TextureCoordv;vec4 center=flixel_texture2D(bitmap,uv);
 float wide=displacement(4.0,uv),narrow=displacement(2.0,uv);
 vec3 rgb=vec3(flixel_texture2D(bitmap,uv+vec2(wide,0.0)).r,
 flixel_texture2D(bitmap,uv+vec2(narrow*0.16666666,0.0)).g,
 flixel_texture2D(bitmap,uv+vec2(narrow,0.0)).b);
 gl_FragColor=vec4(min(rgb,vec3(center.a)),center.a);
}
