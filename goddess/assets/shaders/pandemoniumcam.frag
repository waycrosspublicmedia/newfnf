#pragma header
// warp + radial + two snow layers + darkenbutlights in one pass (they used to be five passes on one camera)
uniform float distortion;
uniform float blur;
uniform float snowy;
uniform float time;
uniform vec2 res;
uniform float cameraZoom;
uniform vec2 cameraPosition;
uniform float snowOpacity;
uniform float strength;

const float threshold = 0.105;
const vec4 tint = vec4(0.042, 0.032, 0.15, 0.9);
const vec4 melt = vec4(-700.0, 800.0, 1500.0, 100.0);
const vec3 luma = vec3(0.2126, 0.7152, 0.0722);
const mat3 p = mat3(13.323122,23.5112,21.71123,21.1212,28.7312,11.9312,21.8112,14.7212,61.3934);

vec4 warped(vec2 uv) {
	vec2 st = uv - 0.5;
	return flixel_texture2D(bitmap, 0.5 + st * (1.0 - 0.3 * distortion * dot(st, st)));
}

float ns;
float sFract(float x) {
	vec2 u = vec2(fract(x), fwidth(x));
	u += (1. - 2.*u)*step(u.y, u.x);
	return clamp(1. - u.x/u.y, 0., 1.);
}
vec3 hash33(vec3 v) {
	float n = sin(dot(v, vec3(7.0, 157.0, 113.0)));
	return fract(vec3(2097152.0, 262144.0, 32768.0)*n)*2. - 1.;
}
float tetraNoise(vec3 p) {
	vec3 i = floor(p + dot(p, vec3(1./3.)) );  p -= i - dot(i, vec3(1./6.));
	vec3 i1 = step(p.yzx, p), i2 = max(i1, 1. - i1.zxy); i1 = min(i1, 1. - i1.zxy);
	vec3 p1 = p - i1 + 1./6., p2 = p - i2 + 1./3., p3 = p - .5;
	vec4 v = max(.5 - vec4(dot(p, p), dot(p1, p1), dot(p2, p2), dot(p3, p3)), 0.);
	vec4 d = vec4(dot(p, hash33(i)), dot(p1, hash33(i + i1)), dot(p2, hash33(i + i2)), dot(p3, hash33(i + 1.)));
	return clamp(dot(d, v*v*v*8.)*1.732 + .5, 0., 2.);
}
float coolNoise() {
	vec2 u = (gl_FragCoord.xy - openfl_TextureSize.xy*.4)/openfl_TextureSize.y;
	float n = tetraNoise(vec3(u*4., 0.) - vec3(0., .25, .5)*time);
	float taper = dot(u, u*vec2(.35, 1.));
	n = max(n - taper, 0.)/max(1. - taper, .0001);
	float x = n*99.999;
	return (n*.25 + clamp((x - sFract(x))/99., 0., 1.)*.75)*.4 + n*.6;
}

float flakes(vec2 uv, float depth, float speed, float dof) {
	float acc = 0.0;
	for (int i = 1; i < 4; i++) {
		float fi = float(i);
		vec2 q = uv*(1.+fi*depth);
		q += vec2(q.y*(.13*mod(fi*7.238917,1.)-.065) + speed*((4.-fi)*.2)*(time*.4), speed*time/(1.+fi*depth*.03));
		vec3 n = vec3(floor(q),31.189+fi);
		vec3 m = floor(n)*.00001 + fract(n);
		vec3 r = fract((31415.9+m)/fract(p*m));
		vec2 f = fract(q);
		vec2 s = abs(f-.5+.9*r.xy-.45);
		s += .01*abs(2.*fract(10.*q.yx)-1.);
		float d = .6*max(s.x-s.y,s.x+s.y)+max(s.x,s.y)-.01;
		float edge = .005+.05*min(.5*abs(fi-5.-dof),1.);
		acc += smoothstep(edge,-edge,d)*(r.x/(1.+.02*fi*depth));
	}
	return acc;
}

void main() {
	vec2 uv = openfl_TextureCoordv;
	vec4 col;
	if (blur > 0.0) {
		// eight neighbouring samples, read as four pairs through the texture's own smoothing
		vec2 c = uv - 0.5;
		float b = blur / 7.0;
		col = (warped(c*(1.0 + 0.5*b) + 0.5) + warped(c*(1.0 + 2.5*b) + 0.5) + warped(c*(1.0 + 4.5*b) + 0.5) + warped(c*(1.0 + 6.5*b) + 0.5)) * 0.25;
	} else col = warped(uv);

	if (snowy > 0.0 && snowOpacity > 0.0) {
		vec2 pixel = (gl_FragCoord.xy * (res / openfl_TextureSize) - res * 0.5) / (cameraZoom + 1.) + res * 0.5 + cameraPosition;
		vec2 suv = 2.0 * pixel / res.y;
		float dof = 5.*sin(time*.1);
		float a1 = flakes(suv, 1.2, .6, dof), a2 = flakes(suv, 1.5, .3, dof);
		if (a1 + a2 > 0.0) {
			vec4 rect = melt / openfl_TextureSize.xyxy * res.xyxy;
			rect.xy += openfl_TextureSize.xy - res;
			float k = clamp(snowOpacity, 0.0, 1.0)*.8*(.6+(coolNoise()*.4));
			if (pixel.x >= rect.x && pixel.x < rect.x + rect.z && pixel.y >= rect.y)
				k *= pixel.y >= melt.y + melt.w ? 0.0 : abs(1.-((pixel.y-melt.y)/melt.w));
			a1 *= k; a2 *= k;
			col.rgb += a1*1.1;
			if (col.a == 0.0) col.a = a1;
			col.rgb += a2*1.5;
			if (col.a == 0.0) col.a = a2;
		}
	}

	if (col.a == 0.0) discard;
	float amount = strength * min(max((uv.y - 0.5) / 0.125, 0.0), 1.0);
	if (amount > 0.0) {
		float shadow = dot(tint.rgb, luma);
		float brightness = (dot(col.rgb, luma) * (1.0 + shadow)) + threshold - shadow;
		vec3 color = mix(mix(col.rgb, min(tint.rgb, col.rgb), tint.a), col.rgb, min(pow(max(brightness, 0.0), 1.0 + strength) - threshold, 1.0));
		col.rgb = mix(col.rgb, color, min(amount, 1.0));
	}
	gl_FragColor = col;
}
