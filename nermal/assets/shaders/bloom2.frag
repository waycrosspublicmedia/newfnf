#pragma header

//BLOOM SHADER BY BBPANZU

const float amount = 1.0;

// GAUSSIAN BLUR SETTINGS
uniform float dim;
float Directions = 16.0;
float Quality = 8.0; 
uniform float Size; 
vec2 Radius;

void main(void)
{
    Radius = Size/openfl_TextureSize.xy;
 

	vec2 uv = openfl_TextureCoordv.xy ;
  float Pi = 6.28318530718; // Pi*2
  vec4 Color = texture2D( bitmap, uv);

  // Web port: 16-sample spiral instead of the Directions x Quality rings
    vec4 webDisk = vec4(0.0);
    {
        float webSpin = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) * 6.28318530718;
        for (int webK = 0; webK < 16; webK++) {
            float webF = (float(webK) + 0.5) / 16.0;
            float webA = float(webK) * 2.39996323 + webSpin;
            webDisk += flixel_texture2D(bitmap, uv + vec2(cos(webA), sin(webA)) * ((Size) * webF) / openfl_TextureSize.xy);
        }
        webDisk /= 16.0;
    }
    Color += webDisk * (Directions * Quality);
    
  Color /= (dim * Quality) * Directions - 15.0;
  vec4 bloom =  (flixel_texture2D( bitmap, uv)/ dim)+Color;

  gl_FragColor = bloom;

}