// The ornamental tile comes from ms.f. Keep the centre brighter than the edges.
extern vec2 viewport;
extern float unit;
vec4 effect(vec4 tint,Image image,vec2 uv,vec2 xy) {
    vec2 p=(xy-viewport*.5)/unit;
    vec2 tile=(floor(mod(p/1.48,24.))+.5)/24.;
    vec3 glyph=Texel(image,tile).rgb;
    float light=1.-smoothstep(20.,245.,length(p));
    vec3 color=mix(vec3(.015,.062,.083),glyph,.22+.38*light);
    return vec4(color,1.);
}