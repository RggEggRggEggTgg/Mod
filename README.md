# LumaShade
Client-side Fabric 1.20.1 lightweight terrain shading experiment.

## Current lighting effects
- Warm amber tint on vanilla block-light contribution.
- Subtle cool tint on skylight.
- Directional warm surface highlights and darker low-light shading.
- Uses existing vanilla lightmap data; no shadow-map rendering.

## Important limitation
Vanilla terrain vertices expose block-light and sky-light levels, but not the identity of the block or entity that emitted the light. Therefore this version cannot yet assign separate colors to torches, soul fire, lava, glowstone, sea lanterns, redstone lamps, etc. The warm tint currently applies to block lighting generally. True per-source colored light propagation needs a colored-light engine or deeper renderer integration; it is not achieved by a simple shader tint.

No moving sun shadows, reflections, or screen-space effects. Vanilla terrain shader path only; Sodium and Iris may bypass it. Not a Luxium replica.

## Build and install
GitHub Actions > Build LumaShade > Run workflow. Download the artifact, extract the ZIP, and put the JAR in the instance mods folder. Requires Fabric Loader 0.15.11+ and Java 17. Enable smooth lighting. Use vanilla renderer first; shader packs and alternate renderers may conflict. Mobile GL wrappers may not support the shader path.
