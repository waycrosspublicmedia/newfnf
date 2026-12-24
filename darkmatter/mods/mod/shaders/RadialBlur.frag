#pragma header
// web-skip: size==0
uniform float size;
void main(){
 vec2 uv=openfl_TextureCoordv;
 if(abs(size)<0.00001){gl_FragColor=flixel_texture2D(bitmap,uv);return;}
 vec2 stepUV=(vec2(0.5)-uv)*(0.01*size);
 vec4 color=vec4(0.0);
 // Pair adjacent taps using bilinear sampling; retain the original kernel centre.
 for(int i=0;i<5;i++)color+=flixel_texture2D(bitmap,uv+(float(i)*2.0+0.5)*stepUV);
 gl_FragColor=color*0.2;
}
