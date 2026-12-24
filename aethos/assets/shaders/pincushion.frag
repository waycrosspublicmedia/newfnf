#pragma header
// web-skip: depth==0

uniform float depth;

void main()
{
    vec2 uv = openfl_TextureCoordv - 0.5;

    float dist = sqrt(dot(uv, uv)) * (1.0 + depth * dot(uv, uv));
    gl_FragColor = flixel_texture2D(bitmap, 0.5 + uv * dist / max(length(uv), 0.00001));
}
