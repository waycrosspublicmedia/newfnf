#pragma header

uniform float yellowStrength; // 0.0 to 1.0

void main() {
    vec4 color = flixel_texture2D(bitmap, openfl_TextureCoordv);
    
    // Boost red/green, reduce blue
    color.rgb = mix(color.rgb, vec3(color.r * 1.2, color.g * 1.1, color.b * 0.8), yellowStrength);
    
    gl_FragColor = color;
}