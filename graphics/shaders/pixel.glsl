// Keep texel centers stable with fractional window sizes.
extern vec2 textureSizePx;
vec4 effect(vec4 tint, Image tex, vec2 uv, vec2 screen) {
    vec2 p = (floor(uv * textureSizePx) + 0.5) / textureSizePx;
    return tint * Texel(tex, p);
}