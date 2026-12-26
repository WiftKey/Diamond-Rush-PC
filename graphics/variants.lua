return function(P)
local h,i=P.h,P.i

-- i.java  2056   u()V
function i.mu_V(v0)
  local r0
  r0 = i.mb_I(v0)
  if r0 == 0 then goto L36 end
  if r0 == 1 then goto L79 end
  if r0 == 2 then goto L149 end
  if r0 == 3 then goto L238 end
  goto L244
  ::L36::
  h.me_V(v0.a_Lh)
  v0.worldId = 0
  v0.j_Z = 0
  i.state = 15
  r0 = i.mb_I_I(v0,v0.worldId)
  i.eb_I = r0
  v0.G_Z = 1
  i.mct_V(v0)
  do return end
  ::L79::
  h.me_V(v0.a_Lh)
  v0.worldId = 1
  v0.levelId = 0
  i.state = 15
  r0 = i.mb_I_I(v0,v0.worldId)
  i.eb_I = r0
  v0.G_Z = 1
  i.mct_V(v0)
  v0.n_Z = 1
  v0.j_Z = 0
  if i.i_AB[9] >= 1 then goto L261 end
  i.i_AB[9] = P.byte(1)
  do return end
  ::L149::
  h.me_V(v0.a_Lh)
  v0.worldId = 2
  v0.levelId = 0
  v0.j_Z = 0
  i.state = 15
  r0 = i.mb_I_I(v0,v0.worldId)
  i.eb_I = r0
  v0.G_Z = 1
  i.mct_V(v0)
  v0.n_Z = 1
  if i.i_AB[9] >= 2 then goto L218 end
  i.i_AB[9] = P.byte(2)
  ::L218::
  if i.i_AB[8] >= 8 then goto L261 end
  i.i_AB[8] = P.byte(8)
  do return end
  ::L238::
  i.ma_V_I(v0,4)
  do return end
  ::L244::
  i.state = 3
  h.md_V(v0.a_Lh)
  P.exit(i.a_LGloftDIRU)
  ::L261::
  do return end
end

-- i.java  2111   v()V
function i.mv_V(v0)
  local v1,r0
  v1 = 0
  r0 = i.mb_I(v0)
  if r0 == 0 then goto L32 end
  if r0 == 1 then goto L41 end
  goto L48
  ::L32::
  h.a_Z = 1
  r0 = 32
  goto L47
  ::L41::
  h.a_Z = 0
  r0 = 33
  ::L47::
  v1 = r0
  ::L48::
  v0.aM_I = 0
  i.ma_V_I_I_S(5,0,v1)
  do return end
end

-- i.java  2136   w()V
function i.mw_V(v0)
  local r0
  r0 = i.mb_I(v0)
  if r0 == 0 then goto L97 end
  if r0 == 1 then goto L48 end
  if r0 == 2 then goto L149 end
  if r0 == 3 then goto L180 end
  if r0 == 4 then goto L162 end
  if r0 == 5 then goto L131 end
  if r0 == 6 then goto L143 end
  goto L198
  ::L48::
  h.me_V(v0.a_Lh)
  i.readProfile(v0)
  if i.i_AB == nil then goto L97 end
  r0 = i.ma_Z()
  if r0 == 0 then goto L97 end
  v0.V_I = 0
  v0.L_Z = 1
  v0.n_Z = 1
  v0.bs_I = 0
  i.state = 28
  do return end
  ::L97::
  h.me_V(v0.a_Lh)
  r0 = i.ma_Z()
  if r0 ~= 0 then goto L115 end
  i.maR_V(v0)
  do return end
  ::L115::
  v0.P_Z = 1
  v0.B_Z = 0
  i.state = 31
  do return end
  ::L131::
  i.ma_V_I(v0,7)
  v0.aM_I = 5
  do return end
  ::L143::
  i.state = 10
  do return end
  ::L149::
  i.ma_V_I(v0,5)
  h.preview("music")
  do return end
  ::L162::
  -- The desktop About page is independent of the ending credits (state 22).
  P.about={}
  v0.x_Z=0
  do return end
  ::L180::
  i.state = 33
  h.me_V(v0.a_Lh)
  v0.aw_Z = 1
  do return end
  ::L198::
  v0.x_Z = 0
  do return end
end
end
