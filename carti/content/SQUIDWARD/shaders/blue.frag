#pragma header

uniform float AMT;
uniform float SPEED;
uniform float iTime;
uniform float hue;
uniform float pix;

float random2d(vec2 n){
    return fract(sin(dot(n,vec2(12.9898,4.1414)))*43758.5453);
}

float randomRange(in vec2 seed,in float min,in float max){
    return min+random2d(seed)*(max-min);
}

float insideRange(float v,float bottom,float top){
    return step(bottom,v)-step(top,v);
}

void main()
{
    // web: the scripts use pix = 0.00001 (no visible pixelation); texSize / pix then overflows mediump floats on
    // phones, so pixelate only when the cells are at least a thousandth of a texel.
    vec2 uv = openfl_TextureCoordv.xy;
    if (pix > 0.001) {
        vec2 pixelSize = openfl_TextureSize.xy / pix;
        uv = floor(uv * pixelSize) / pixelSize;
    }

    float time=floor(iTime*SPEED);
    vec4 outCol=flixel_texture2D(bitmap,uv);
    
    float maxOffset=AMT/32.;
    // WebGL 1 (GLSL ES 1.00) needs a constant loop bound: 40 steps of .25 covers AMT up to 1, as the original's 10*AMT.
    float limit=10.*AMT;
    for(int k=0;k<40;k++){
        float i=float(k)*.25;
        if(i>=limit) break;
        float sliceY=random2d(vec2(time,2345.+i));
        float sliceH=random2d(vec2(time,925.+i))*.075;
        if(insideRange(openfl_TextureCoordv.y,sliceY,fract(sliceY+sliceH))==1.){
            vec2 uvOff=uv.xy;
            uvOff.x+=randomRange(vec2(time,25.+i),-maxOffset,maxOffset);
            outCol=flixel_texture2D(bitmap,uvOff);
        }
    }

    // web: the original derived H from the pixel and then overwrote it with the uniform; that dead code is gone.
    float Cmax = max(outCol.x, max(outCol.y, outCol.z));
    float Cmin = min(outCol.x, min(outCol.y, outCol.z));
    float V = Cmax;
    float S = Cmax == 0. ? 0. : (Cmax - Cmin) / Cmax;
    float H = hue / 2. * 360.;
        
    float C = V * S;
    float X = C * (1. - abs(mod(H / 60., 2.) - 1.));
    float m = V - C;
    
    vec3 rgbP = vec3(0.);
    
    if(0. <= H && H < 60.){
        rgbP = vec3(C, X, 0.);
    } else if(60. <= H && H < 120.){
        rgbP = vec3(X, C, 0.);
    } else if(120. <= H && H < 180.){
        rgbP = vec3(0., C, X);
    } else if(180. <= H && H < 240.){
        rgbP = vec3(0., X, C);
    } else if(240. <= H && H < 300.){
        rgbP = vec3(X, 0., C);
    } else {
        rgbP = vec3(C, 0., X);
    }

    gl_FragColor = vec4(rgbP.x + m, rgbP.y + m, rgbP.z + m, outCol.a);

}