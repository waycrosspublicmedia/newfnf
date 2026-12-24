#pragma header
	

    uniform float Size;
    void main(){
        float Pi = 6.28318530718;
        float Directions = 16.0;
        float Quality = 9.0;

       
        vec2 Radius = Size/openfl_TextureSize.xy;
        
        vec4 Color = flixel_texture2D(bitmap, openfl_TextureCoordv.xy);
        

        // Web port: 20-sample spiral instead of the Directions x Quality rings
    vec4 webDisk = vec4(0.0);
    {
        float webSpin = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) * 6.28318530718;
        for (int webK = 0; webK < 20; webK++) {
            float webF = (float(webK) + 0.5) / 20.0;
            float webA = float(webK) * 2.39996323 + webSpin;
            webDisk += flixel_texture2D(bitmap, openfl_TextureCoordv.xy + vec2(cos(webA), sin(webA)) * ((Size) * webF) / openfl_TextureSize.xy);
        }
        webDisk /= 20.0;
    }
    Color += webDisk * (Directions * Quality);
        

        Color /= Quality * Directions - 15.0;
        gl_FragColor =  Color;
    }
    