// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;

// end of ShadertoyToFlixel header

uniform float rippleTime;
uniform float fadeTime;
uniform float cooldown;

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;

    float w = (0.5 - uv.x) * (iResolution.x / iResolution.y);
    float h = 0.5 - uv.y;
    float distanceFromCenter = length(vec2(w, h));

    float cycleLength = rippleTime + fadeTime + cooldown;
    float t = mod(iTime, cycleLength);

    float slope = 0.0;

    if (t < rippleTime + fadeTime)
    {
        float sinArg = distanceFromCenter * 10.0 - t * 10.0;

        // Fade in instead of fade out
        float fade = smoothstep(
            rippleTime,
            rippleTime + fadeTime,
            t
        );

        slope = cos(sinArg) * fade;
    }

    vec2 offset = normalize(vec2(w, h)) * slope * 0.03;

    fragColor = flixel_texture2D(bitmap, uv + offset);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}