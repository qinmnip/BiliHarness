// [BiliHarness-optimized] heavy CNN pass replaced by this pass-through to cut GPU cost.
// To restore the original model, take this file from upstream PiliPlus (assets/shaders/).
//!DESC BiliHarness-lite: duplicate Upscale CNN disabled (pass-through)
//!HOOK MAIN
//!BIND HOOKED
//!WIDTH HOOKED.w
//!HEIGHT HOOKED.h
//!COMPONENTS 4
vec4 hook() {
    return HOOKED_tex(HOOKED_pos);
}
