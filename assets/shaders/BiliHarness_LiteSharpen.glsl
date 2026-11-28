// BiliHarness ultra-lite enhancement shader.
// A single-pass 5-tap unsharp mask: no CNN, no extra render targets,
// roughly 1/20 the GPU cost of Anime4K_Upscale_CNN_x2_S on mobile GPUs.
// Used by the "efficiency" (效率) super-resolution preset.
//!DESC BiliHarness-lite: unsharp mask (no CNN)
//!HOOK MAIN
//!BIND HOOKED
//!WIDTH HOOKED.w
//!HEIGHT HOOKED.h
//!COMPONENTS 4
vec4 hook() {
    vec4 c = HOOKED_tex(HOOKED_pos);
    vec4 n = HOOKED_texOff(vec2(0.0, -1.0));
    vec4 s = HOOKED_texOff(vec2(0.0, 1.0));
    vec4 w = HOOKED_texOff(vec2(-1.0, 0.0));
    vec4 e = HOOKED_texOff(vec2(1.0, 0.0));
    vec4 blur = (n + s + w + e + c * 2.0) / 6.0;
    vec3 sharp = clamp(c.rgb + (c.rgb - blur.rgb) * 0.6, 0.0, 1.0);
    return vec4(sharp, c.a);
}
