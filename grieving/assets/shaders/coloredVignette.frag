#pragma header

uniform vec3 color;
uniform float amount;
uniform float strength;

void main() {
	vec2 uv = getCamPos(openfl_TextureCoordv);
    vec3 sourceColor = textureCam(bitmap,uv).rgb;
    if (amount==0.0) { gl_FragColor=vec4(sourceColor,1.0);return; }
    vec3 col = strength==1.0 ? sourceColor : pow(sourceColor,vec3(1.0/strength));

	float vignette = mix(1.0, 1.0 - amount, distance(uv, vec2(0.5)));
	col = mix(col * color,col,vignette);
    if(strength!=1.0) col=pow(col,vec3(strength));

	gl_FragColor = vec4(col, 1.0);
}