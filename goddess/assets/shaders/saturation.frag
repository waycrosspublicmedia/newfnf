// web-skip: sat==1 & contrast==1
// SHADER BY LUNAR (the two colour matrices written out)
#pragma header

uniform float sat;
uniform float contrast;

void main(void)
{
    vec4 col = flixel_texture2D(bitmap, openfl_TextureCoordv);
    col.rgb = col.rgb * contrast + (1.0 - contrast) * 0.5 * col.a;
    col.rgb = mix(vec3(dot(col.rgb, vec3(0.3086, 0.6094, 0.0820))), col.rgb, sat);
    gl_FragColor = col;
}
