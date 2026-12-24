#pragma header

// Web port: 20 jittered steps instead of 50.
const int NUM_SAMPLES = 20;
const float Exposure = 0.7; // Directly scale the effect (0 = no effect, 1 = full)
const float MyDecay = 1.0;
const float CircleSize = 1.0;

float Weight = 1.0 / float(NUM_SAMPLES);
float Decay = 1.0 - MyDecay / float(NUM_SAMPLES);

vec2 LightPos;
uniform vec2 _LightPos;

vec4 occlusion(vec2 q)
{
	float i = clamp(length((q-LightPos)*vec2(openfl_TextureSize.x/openfl_TextureSize.y, 1.0))/CircleSize, 0.0, 1.0);
	i = 1.0 - i*i;

	vec4 bg = vec4(i, 0.0, 0.0, i); // Change color to red
	vec4 fg = flixel_texture2D( bitmap, q ).rgba;

	float k = 1.0-fg.a;
	fg = vec4(k, 0.0, 0.0, k); // Change color to red

	return mix(fg, bg, k);
}

vec4 godray(vec2 texCoord)
{
	vec4 color = vec4(0, 0, 0, 0);
	float illuminationDecay = 1.0;

	for (int i = 0; i < NUM_SAMPLES; i++)
	{
		vec2 uv = mix(texCoord, LightPos, (float(i) + fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715))))) / float(NUM_SAMPLES));

		vec4 sampl = occlusion(uv);
		sampl *= illuminationDecay * Weight;
		color += sampl;
		illuminationDecay *= Decay;
	}

	return vec4( color * Exposure );
}

void main()
{
	vec2 uv = openfl_TextureCoordv.xy;
	vec2 fragCoord = uv * openfl_TextureSize.xy;

	LightPos = _LightPos;

	vec4 gr = godray(uv);
	gl_FragColor = gr + flixel_texture2D(bitmap, uv);
}

