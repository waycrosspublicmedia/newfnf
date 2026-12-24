#pragma header
// web-skip: redOff==0&greenOff==0&blueOff==0

uniform vec2 redOff;
uniform vec2 greenOff;
uniform vec2 blueOff;

void main()
{
	vec2 uv = getCamPos(openfl_TextureCoordv);
    if (all(equal(redOff,vec2(0.0))) && all(equal(greenOff,vec2(0.0))) && all(equal(blueOff,vec2(0.0)))) {
        gl_FragColor=vec4(textureCam(bitmap,uv).rgb,texture2D(bitmap,openfl_TextureCoordv).a);return;
    }
	vec4 col;
	col.r = textureCam(bitmap, uv + redOff).r;
	col.g = textureCam(bitmap, uv + greenOff).g;
	col.b = textureCam(bitmap, uv + blueOff).b;
	col.a = texture2D(bitmap, openfl_TextureCoordv).a;

	gl_FragColor = col;
}