#pragma header
// web-skip: meltPresence==0

uniform float meltPresence;

float hash(vec2 p)
{
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

vec3 rgb2hsv(vec3 c)
{
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
    vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));
    float d = q.x - min(q.w, q.y);
    float e = 1.0e-10;
    return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

vec3 hsv2rgb(vec3 c)
{
    vec3 p = abs(fract(c.xxx + vec3(0.0, 2.0 / 3.0, 1.0 / 3.0)) * 6.0 - 3.0);
    return c.z * mix(vec3(1.0), clamp(p - 1.0, 0.0, 1.0), c.y);
}

vec4 tex(vec2 uv)
{
    return flixel_texture2D(bitmap, fract(uv));
}

void main()
{
    float fry = 1.0 - exp(-meltPresence * 6.0);

    vec2 uv = openfl_TextureCoordv.xy;
    vec2 size = openfl_TextureSize.xy;

    vec3 hsv = rgb2hsv(tex(uv).rgb);

    float angle = meltPresence;
    mat2 RotationMatrix = mat2(0, -angle, 0, angle);
    vec2 suv = uv + RotationMatrix * vec2(log(meltPresence * 0.2 + 1.0), 0.0) * hsv.y;

    vec4 base = tex(suv);

    vec2 px = 1.0 / size;
    vec3 blur = (tex(suv + vec2(px.x, 0.0)).rgb
               + tex(suv - vec2(px.x, 0.0)).rgb
               + tex(suv + vec2(0.0, px.y)).rgb
               + tex(suv - vec2(0.0, px.y)).rgb) * 0.25;

    vec3 col = base.rgb + (base.rgb - blur) * fry * 4.0;

    vec3 h = rgb2hsv(clamp(col, 0.0, 1.0));
    h.y = clamp(h.y * (1.0 + fry * 1.5), 0.0, 1.0);
    col = hsv2rgb(h);

    col *= mix(vec3(1.0), vec3(1.15, 0.95, 0.7), fry);

    col = (col - 0.5) * (1.0 + fry * 2.5) + 0.5;
    col *= 1.0 + fry * 0.35;

    float grain = hash(uv * size + meltPresence * 100.0) - 0.5;
    col += grain * fry * 0.2;

    gl_FragColor = vec4(clamp(col, 0.0, 1.0), base.a);
}