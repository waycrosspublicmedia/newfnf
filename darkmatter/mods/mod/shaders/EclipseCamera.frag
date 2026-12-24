#pragma header
// web-skip: strength==0&rOffset==0&bOffset==0
uniform float strength;
uniform float rOffset;
uniform float bOffset;
// Camera-filter inputs already carry their alpha/color transform.
vec4 brightSample(vec2 uv){vec4 c=texture2D(bitmap,uv);c.rgb=min(c.rgb*(1.0+0.1296*strength),vec3(c.a));return c;}
void main(){
 vec2 uv=openfl_TextureCoordv;vec4 center=brightSample(uv);
 if(rOffset==0.0 && bOffset==0.0){gl_FragColor=center;return;}
 vec3 color=vec3(brightSample(uv-vec2(rOffset,0.0)).r,center.g,brightSample(uv-vec2(bOffset,0.0)).b);
 gl_FragColor=vec4(min(color,vec3(center.a)),center.a);
}
