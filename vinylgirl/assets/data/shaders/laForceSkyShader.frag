#pragma header

//You know the drill. www.shadertoy.com/view/MsKXzD

uniform float totalElapsed;

#define speed 0.5

// the amount of shearing (shifting of a single column or row)
// 1.0 = entire screen height offset (to both sides, meaning it's 2.0 in total)
#define xDistMag 0.005
#define yDistMag 0.005

// cycle multiplier for a given screen height
// 2*PI = you see a complete sine wave from top..bottom
#define xSineCycles 6.28
#define ySineCycles 6.28

void main(){
	vec2 fragCoord = openfl_TextureCoordv;

    // the value for the sine has 2 inputs:
    // 1. the time, so that it animates.
    // 2. the y-row, so that ALL scanlines do not distort equally.
    float time = totalElapsed*speed;
    float xAngle = time + fragCoord.y * ySineCycles;
    float yAngle = time + fragCoord.x * xSineCycles;
    
    vec2 distortOffset = 
        vec2(sin(xAngle), sin(yAngle)) * // amount of shearing
        vec2(xDistMag,yDistMag); // magnitude adjustment
    
    // shear the coordinates
    fragCoord += distortOffset;
    gl_FragColor = flixel_texture2D(bitmap, fragCoord);
}