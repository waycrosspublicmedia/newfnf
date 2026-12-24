#pragma header
// web-skip: intensity==0

uniform float intensity;
uniform float blurSize;

void main()
{
   vec4 center = flixel_texture2D(bitmap, openfl_TextureCoordv);
   if (intensity == 0.0) { gl_FragColor = center; return; }
   if (blurSize == 0.0) { gl_FragColor = center * (1.0 + 1.96 * intensity); return; }
   vec2 uv=openfl_TextureCoordv;
   // Pair neighboring Gaussian taps using linear interpolation. Keep the
   // original kernel width and 1.96 total bloom weight.
   vec2 inner=vec2(1.44444444*blurSize,0.0);
   vec2 outer=vec2(3.35714286*blurSize,0.0);
   vec4 sum=center*0.32;
   sum+=(flixel_texture2D(bitmap,uv-inner)+flixel_texture2D(bitmap,uv+inner))*0.27;
   sum+=(flixel_texture2D(bitmap,uv-outer)+flixel_texture2D(bitmap,uv+outer))*0.14;
   sum+=(flixel_texture2D(bitmap,uv-inner.yx)+flixel_texture2D(bitmap,uv+inner.yx))*0.27;
   sum+=(flixel_texture2D(bitmap,uv-outer.yx)+flixel_texture2D(bitmap,uv+outer.yx))*0.14;
   gl_FragColor=sum*intensity+center;
}
