#pragma header
// web-skip: binaryIntensity==0&negativity==0

uniform float binaryIntensity;
uniform float negativity;
    
void main() {

    #pragma body

    vec2 uv = openfl_TextureCoordv.xy;
        
    if (binaryIntensity==0.0) {
        vec4 sourceColor=texture2D(bitmap,uv);
        gl_FragColor=mix(sourceColor,vec4(vec3(1.0)-sourceColor.rgb,sourceColor.a)*sourceColor.a,negativity);return;
    }
    // get snapped position
    float psize = 0.04 * binaryIntensity;
    float psq = 1.0 / psize;
    
    float px = floor(uv.x * psq + 0.5) * psize;
    float py = floor(uv.y * psq + 0.5) * psize;
        
    vec4 colSnap = texture2D(bitmap, vec2(px, py));
        
    float lum = pow(1.0 - (colSnap.r + colSnap.g + colSnap.b) / 3.0, binaryIntensity);
        
    float qsize = psize * lum;
    float qsq = 1.0 / max(qsize,0.000001);
    
    float qx = floor(uv.x * qsq + 0.5) * qsize;
    float qy = floor(uv.y * qsq + 0.5) * qsize;
    
    float rx = (px - qx) * lum + uv.x;
    float ry = (py - qy) * lum + uv.y;
    
    vec4 mierdaColor = texture2D(bitmap, vec2(rx, ry));

    gl_FragColor = mix(mierdaColor, vec4(1.0 - mierdaColor.r, 1.0 - mierdaColor.g, 1.0 - mierdaColor.b, mierdaColor.a) * mierdaColor.a, negativity);
}