// Neon Arcade CRT — a subtle CRT shader for Ghostty 1.4+ (Shadertoy-style).
// Phosphor scanlines, RGB aperture grille, soft bloom, a whisper of edge
// chromatic aberration, vignette, and a barely-there flicker while focused.
// No geometric warping, so terminal text stays crisp.
//
// Install:
//   mkdir -p ~/.config/ghostty/shaders
//   cp themes/ghostty/shaders/neon-arcade-crt.glsl ~/.config/ghostty/shaders/
//   echo 'custom-shader = ~/.config/ghostty/shaders/neon-arcade-crt.glsl' >> ~/.config/ghostty/config
//
// Disable: remove or comment out the `custom-shader` line in the Ghostty
// config and reload (cmd+shift+, on macOS). If a bad edit ever renders the
// window black, comment the line out and reload.

const float SCANLINE_STRENGTH = 0.09;
const float MASK_STRENGTH     = 0.035;
const float GLOW_STRENGTH     = 0.16;
const float VIGNETTE_STRENGTH = 0.30;
const float FLICKER_STRENGTH  = 0.012;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 res = iResolution.xy;
    vec2 uv  = fragCoord / res;
    vec3 texel = vec3(1.0) / vec3(res, 1.0);

    // 1. Picture: chromatic aberration grows gently toward the edges.
    vec2 d = uv - vec2(0.5);
    vec2 fringe = d * dot(d, d) * 0.0035;
    vec4 src = texture(iChannel0, uv);
    vec3 col = vec3(
        texture(iChannel0, uv + fringe).r,
        src.g,
        texture(iChannel0, uv - fringe).b
    );

    // 2. Bloom: average a small neighbourhood, add the bright part back.
    vec3 glow = vec3(0.0);
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            glow += texture(iChannel0, uv + vec2(float(x), float(y)) * texel.xy * 2.0).rgb;
        }
    }
    glow /= 9.0;
    col += max(glow - vec3(0.05), vec3(0.0)) * GLOW_STRENGTH;

    // 3. Phosphor scanlines: one dim line every three device pixels.
    float scan = 0.5 + 0.5 * cos(fragCoord.y * 2.0943951);
    col *= 1.0 - SCANLINE_STRENGTH * scan;

    // 4. RGB aperture grille: three device pixels, one colour lifted each.
    float phase = mod(floor(fragCoord.x), 3.0);
    vec3 mask = vec3(1.0 - MASK_STRENGTH);
    if (phase < 1.0)      mask.r = 1.0 + MASK_STRENGTH;
    else if (phase < 2.0) mask.g = 1.0 + MASK_STRENGTH;
    else                  mask.b = 1.0 + MASK_STRENGTH;
    col *= mask;

    // 5. Vignette: 1.0 in the middle, falling off smoothly to the corners.
    float vig = pow(clamp(16.0 * uv.x * uv.y * (1.0 - uv.x) * (1.0 - uv.y), 0.0, 1.0), 0.22);
    col *= mix(1.0, vig, VIGNETTE_STRENGTH);

    // 6. Flicker: only while the surface is focused so idle panes stay calm.
    if (iFocus > 0) {
        float t = iTime - iTimeFocus;
        float f = 0.6 * sin(t * 31.0) + 0.4 * sin(t * 53.0 + 1.3);
        col *= 1.0 + f * FLICKER_STRENGTH;
    }

    fragColor = vec4(clamp(col, vec3(0.0), vec3(1.0)), src.a);
}
