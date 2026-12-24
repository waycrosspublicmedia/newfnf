#pragma header
// web-skip: rOffset==0&gOffset==0&bOffset==0
uniform float rOffset;
uniform float gOffset;
uniform float bOffset;
void main(){
 vec2 uv=openfl_TextureCoordv;
 vec4 center=flixel_texture2D(bitmap,uv);
 vec3 rgb=vec3(flixel_texture2D(bitmap,uv-vec2(rOffset,0.0)).r,
              gOffset==0.0?center.g:flixel_texture2D(bitmap,uv-vec2(gOffset,0.0)).g,
              flixel_texture2D(bitmap,uv-vec2(bOffset,0.0)).b);
 gl_FragColor=vec4(min(rgb,vec3(center.a)),center.a);
}
