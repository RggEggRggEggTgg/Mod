#version 150
#moj_import <fog.glsl>
uniform sampler2D Sampler0;
uniform vec4 ColorModulator;
uniform float FogStart;
uniform float FogEnd;
uniform vec4 FogColor;
in float vertexDistance;
in vec4 vertexColor;
in vec2 texCoord0;
in float sunFacing;
in float blockLightLevel;
in float skyLightLevel;
out vec4 fragColor;
void main() {
    vec4 color = texture(Sampler0, texCoord0) * vertexColor * ColorModulator;

    // Vanilla exposes block-light and sky-light levels, but not the identity
    // of the block/entity that emitted the light. Tint the two channels
    // separately without pretending this is per-block colored light.
    float localGlow = smoothstep(0.02, 0.95, blockLightLevel);
    float skyAmount = smoothstep(0.05, 0.90, skyLightLevel);
    vec3 warmBlockTint = vec3(1.00, 0.72, 0.43);
    vec3 coolSkyTint = vec3(0.78, 0.88, 1.00);
    vec3 lightTint = mix(vec3(1.0), warmBlockTint, localGlow * 0.42);
    lightTint = mix(lightTint, coolSkyTint, skyAmount * 0.12);
    color.rgb *= lightTint;

    float lightLevel = max(max(vertexColor.r, vertexColor.g), vertexColor.b);
    float shade = mix(0.82, 1.0, smoothstep(0.15, 0.8, lightLevel));
    float highlight = sunFacing * smoothstep(0.45, 0.95, lightLevel) * (1.0 - localGlow * 0.35);
    color.rgb *= shade;
    color.rgb += color.rgb * vec3(0.12, 0.085, 0.035) * highlight;
    fragColor = linear_fog(color, vertexDistance, FogStart, FogEnd, FogColor);
}
