#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
#define round(a) floor(a+.5)

const float density = 7. * 7.;
const float boundary_size = 2.0;
const float antialiasing_intensity = 1.;

uniform float coverage;

const float PI = 3.1415926535897932385;
const float cell_radius = 1.5 / density;

float modulus(float a, float b) {
    return a - b * floor(a / b);
}

vec2 axial_round(vec2 fractional_axial)
{
    float fractional_q = fractional_axial.x;
    float fractional_r = fractional_axial.y;
    float fractional_s = 0. - fractional_q - fractional_r;

    float whole_q = round(fractional_q);
    float whole_r = round(fractional_r);
    float whole_s = round(fractional_s);

    float q_diff = abs(fractional_q - whole_q);
    float r_diff = abs(fractional_r - whole_r);
    float s_diff = abs(fractional_s - whole_s);

    float q = mix(
        whole_q,
        -whole_r - whole_s,
        step(r_diff, q_diff) * step(s_diff, q_diff)
    );

    float r = mix(
        whole_r,
        -whole_q - whole_s,
        step(q_diff, r_diff) * step(s_diff, r_diff)
    );

    return vec2(q, r);
}

vec2 axial_to_cartesian(vec2 axial, float grid_scale)
{
    float x = (
        sqrt(3.0) * axial.x +
        sqrt(3.0) / 2.0 * axial.y
    ) / grid_scale;

    float y = (
        3.0 / 2.0 * axial.y
    ) / grid_scale;

    return vec2(x, y);
}

vec2 cartesian_to_fractional_axial(vec2 cartesian, float grid_scale)
{
    float q = (
        (cartesian.x / sqrt(3.0)) -
        (cartesian.y / 3.0)
    ) * grid_scale;

    float r = (
        2.0 * cartesian.y / 3.0
    ) * grid_scale;

    return vec2(q, r);
}

vec2 cartesian_to_whole_axial(vec2 cartesian, float grid_scale)
{
    return axial_round(
        cartesian_to_fractional_axial(cartesian, grid_scale)
    );
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.x;

    vec2 cell_center_axial =
        cartesian_to_whole_axial(uv, density);

    vec2 cell_center =
        axial_to_cartesian(cell_center_axial, density);

    float dist_from_cell_center =
        distance(cell_center, uv);

    float diagonal =
        uv.x + (1.0 + uv.y);

    float position =
        coverage * 2.0;

    float wave =
        cos(position + diagonal);

    float circleRadius =
        cell_radius * max(wave, 0.0);

    float circleMask =
        1.0 - smoothstep(
            circleRadius - (1.0 / iResolution.x),
            circleRadius + (1.0 / iResolution.x),
            dist_from_cell_center
        );

    vec4 textureColor =
        flixel_texture2D(bitmap, fragCoord / iResolution.xy);

    vec4 black =
        vec4(0.0, 0.0, 0.0, 1.0);

    fragColor =
        mix(textureColor, black, circleMask);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}