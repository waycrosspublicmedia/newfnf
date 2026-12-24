#pragma header




//https://github.com/jamieowen/glsl-blend !!!!

float blendOverlay(float base, float blend) {
	return base<0.5?(2.0*base*blend):(1.0-2.0*(1.0-base)*(1.0-blend));
}

vec3 blendOverlay(vec3 base, vec3 blend) {
	return vec3(blendOverlay(base.r,blend.r),blendOverlay(base.g,blend.g),blendOverlay(base.b,blend.b));
}

vec3 blendOverlay(vec3 base, vec3 blend, float opacity) {
	return (blendOverlay(base, blend) * opacity + base * (1.0 - opacity));
}

float blendColorDodge(float base, float blend) {
	return (blend==1.0)?blend:min(base/(1.0-blend),1.0);
}

vec3 blendColorDodge(vec3 base, vec3 blend) {
	return vec3(blendColorDodge(base.r,blend.r),blendColorDodge(base.g,blend.g),blendColorDodge(base.b,blend.b));
}

vec3 blendColorDodge(vec3 base, vec3 blend, float opacity) {
	return (blendColorDodge(base, blend) * opacity + base * (1.0 - opacity));
}

float blendLighten(float base, float blend) {
	return max(blend,base);
}
vec3 blendLighten(vec3 base, vec3 blend) {
	return vec3(blendLighten(base.r,blend.r),blendLighten(base.g,blend.g),blendLighten(base.b,blend.b));
}
vec3 blendLighten(vec3 base, vec3 blend, float opacity) {
	return (blendLighten(base, blend) * opacity + base * (1.0 - opacity));
}

vec3 blendMultiply(vec3 base, vec3 blend) {
	return base*blend;
}
vec3 blendMultiply(vec3 base, vec3 blend, float opacity) {
	return (blendMultiply(base, blend) * opacity + base * (1.0 - opacity));
}

float inv(float val)
{
    return (0.0 - val) + 1.0;
}


//Shader by TheZoroForce240

uniform vec4 overlayColor;
uniform vec4 satinColor; //not proper satin but yea still works
uniform vec4 innerShadowColor;
uniform float innerShadowAngle;
uniform float innerShadowDistance;
uniform float layernumbers;
uniform float layerseparation;

#define SAMPLEDIST layernumbers // Web port: WebGL needs constant global initialisers and matching number types
		
void main()
{	
    vec2 uv = openfl_TextureCoordv.xy;
    vec4 spritecolor = flixel_texture2D(bitmap, uv);    
    // Web port: transparent pixels end as vec4(0); skip the rim sampling.
    if (spritecolor.a <= 0.0) { gl_FragColor = vec4(0.0); return; }
    vec2 resFactor = layerseparation / openfl_TextureSize.xy;

    
    spritecolor.rgb = blendMultiply(spritecolor.rgb, satinColor.rgb, satinColor.a); //apply satin (but no blur)

    //inner shadow
    float offsetX = cos(innerShadowAngle);
    float offsetY = sin(innerShadowAngle);
    vec2 distMult = (innerShadowDistance*resFactor) / SAMPLEDIST;
    for (int webI = 0; webI < 32; webI++) // nearby transparent pixels brighten the edge
    {
        float i = float(webI) * 2.0; // Web port: one read serves two steps
        if (i >= SAMPLEDIST) break;
        float shade = innerShadowColor.a * inv(texture2D(bitmap, uv + vec2(offsetX, offsetY) * distMult * i).a);
        spritecolor.rgb = blendColorDodge(spritecolor.rgb, innerShadowColor.rgb, shade);
        spritecolor.rgb = blendColorDodge(spritecolor.rgb, innerShadowColor.rgb, shade);
    }

    spritecolor.rgb = blendLighten(spritecolor.rgb, overlayColor.rgb, overlayColor.a); //apply overlay

    
    gl_FragColor = spritecolor * spritecolor.a;
}