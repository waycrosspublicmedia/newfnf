
    
    varying float openfl_Alphav;
		varying vec4 openfl_ColorMultiplierv;
		varying vec4 openfl_ColorOffsetv;
		varying vec2 openfl_TextureCoordv;

		uniform bool openfl_HasColorTransform;
		uniform vec2 openfl_TextureSize;
		uniform sampler2D bitmap;

		uniform bool hasTransform;
		uniform bool hasColorTransform;

		vec4 flixel_texture2D(sampler2D bitmap, vec2 coord)
		{
			vec4 color = texture2D(bitmap, coord);
			if (!hasTransform)
			{
				return color;
			}

			if (color.a == 0.0)
			{
				return vec4(0.0, 0.0, 0.0, 0.0);
			}

			if (!hasColorTransform)
			{
				return color * openfl_Alphav;
			}

			color = vec4(color.rgb / color.a, color.a);

			mat4 colorMultiplier = mat4(0.0);
			colorMultiplier[0][0] = openfl_ColorMultiplierv.x;
			colorMultiplier[1][1] = openfl_ColorMultiplierv.y;
			colorMultiplier[2][2] = openfl_ColorMultiplierv.z;
			colorMultiplier[3][3] = openfl_ColorMultiplierv.w;

			color = clamp(openfl_ColorOffsetv + (color * colorMultiplier), 0.0, 1.0);

			if (color.a > 0.0)
			{
				return vec4(color.rgb * color.a * openfl_Alphav, color.a * openfl_Alphav);
			}
			return vec4(0.0, 0.0, 0.0, 0.0);
		}
	

    
    uniform float amount;
    uniform float SPEED;
    uniform float iTime;
    uniform float hue;
    uniform float pix;
    
    vec4 layer(vec4 foreground, vec4 background) {
    return foreground * foreground.a + background * (1.0 - foreground.a);
    }  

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
    vec2 pixelSize = openfl_TextureSize.xy / max(pix, 0.0001);
    vec2 uv = floor(openfl_TextureCoordv.xy * pixelSize) / pixelSize;

    float time=floor(iTime*SPEED);
    vec4 outCol=flixel_texture2D(bitmap,uv);
    
    float maxOffset=amount/32.;
    // Web port: remember the last matching slice and read it once after the loop.
    vec2 webHit=uv; float webFound=0.;
    for(int slice=0;slice<160;slice++){
        float i=float(slice)*0.25;
        if(i>=10.*amount) break;
        float sliceY=random2d(vec2(time,2345.+float(i)));
        float sliceH=random2d(vec2(time,925.+float(i)))*.075;
        float hOffset=randomRange(vec2(time,25.+float(i)),-maxOffset,maxOffset);
        vec2 uvOff=uv.xy;
        uvOff.x+=hOffset;
        if(insideRange(openfl_TextureCoordv.y,sliceY,fract(sliceY+sliceH))==1.){
            webHit=uvOff; webFound=1.;
        }
    }
    if(webFound==1.) outCol=flixel_texture2D(bitmap,webHit);

    float Cmax = max(outCol.x, max(outCol.y, outCol.z));
    float Cmin = min(outCol.x, min(outCol.y, outCol.z));
    float delta = Cmax - Cmin;
    
    float H = 0.;
    float S = 0.;
    float V = Cmax;
    
    if(delta == 0.){
        H = 0.;
    } else if(outCol.x >= outCol.y && outCol.x >= outCol.z){
        H = 60. * mod((outCol.y - outCol.z) / delta, 6.);
    } else if(outCol.y >= outCol.x && outCol.y >= outCol.z){
        H = 60. * ((outCol.z - outCol.x) / delta + 2.);
    } else if(outCol.z >= outCol.y && outCol.z >= outCol.x){
        H = 60. * ((outCol.x - outCol.y) / delta + 4.);
    }
    
    if(Cmax == 0.){
        S = 0.;
    } else {
        S = delta / Cmax;
    }
    
    H = hue / 360. * 360.;
        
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
        
    vec4 tintedImage = vec4(rgbP.x + m, rgbP.y + m, rgbP.z + m, outCol.a * 0.3);

    gl_FragColor = layer(tintedImage,flixel_texture2D(bitmap,uv));

    }
    
    