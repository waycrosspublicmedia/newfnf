#pragma header
void main() {
    vec2 uv = getCamPos(openfl_TextureCoordv);
    float fade = smoothstep(0.8, 1.0, uv.y);
    gl_FragColor = mix(textureCam(bitmap, uv), vec4(0.0, 0.0, 0.0, 0.0), fade);
}
