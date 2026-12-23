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
out vec4 fragColor;
void main() {
    vec4 color = texture(Sampler0, texCoord0) * vertexColor * ColorModulator;
    // Preserve dark areas while gently emphasizing existing light and AO.
    float lightLevel = max(max(vertexColor.r, vertexColor.g), vertexColor.b);
    float shade = mix(0.82, 1.0, smoothstep(0.15, 0.8, lightLevel));
    float highlight = sunFacing * smoothstep(0.45, 0.95, lightLevel);
    color.rgb *= shade;
    color.rgb += color.rgb * vec3(0.12, 0.085, 0.035) * highlight;
    fragColor = linear_fog(color, vertexDistance, FogStart, FogEnd, FogColor);
}
