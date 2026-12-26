extern vec2 centerPx;
extern float heightPx;
extern float clock;
extern float brightness;
vec4 effect(vec4 tint,Image image,vec2 uv,vec2 xy) {
    vec2 p=(floor(xy*360./heightPx)+.5)/360.-centerPx/heightPx;
    float a=atan(p.y,p.x)+clock*0.042;
    float r=length(p);
    float beam=step(0.,cos(a*16.));
    vec3 base=mix(vec3(1.,.51,.02),vec3(1.,.74,.07),clamp(xy.y/heightPx,0.,1.));
    vec3 col=mix(base,vec3(1.,.925,.483),beam);
    col=mix(col,vec3(1.,.97,.78),.44*max(0.,1.-r*2.15));
    col*=1.-.25*smoothstep(.57,1.15,r);
    return vec4(col*brightness,1.);
}