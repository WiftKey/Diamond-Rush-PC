return function(P)
local b,e,h,i=P.b,P.e,P.h,P.i

-- i.java  1032   i()V
function i.mi_V(v0)
  local r0,r1
  if v0.O_I < v0.d_B then goto L16 end
  r0,r1 = v0,-1
  goto L30
  ::L16::
  if v0.O_I > P.neg(v0.d_B) then goto L33 end
  r0,r1 = v0,1
  ::L30::
  r0.b_B = r1
  ::L33::
  r0 = v0
  r1 = r0
  r0.O_I = bit.tobit(r1.O_I + bit.tobit(v0.b_B * v0.f_B))
  if v0.N_I < v0.e_B then goto L67 end
  r0,r1 = v0,-1
  goto L81
  ::L67::
  if v0.O_I > P.neg(v0.e_B) then goto L84 end
  r0,r1 = v0,1
  ::L81::
  r0.c_B = r1
  ::L84::
  r0 = v0
  r1 = r0
  r0.N_I = bit.tobit(r1.N_I + bit.tobit(v0.c_B * v0.g_B))
  do return end
end

-- i.java  1073   j()V
function i.mj_V(v0)
  local r0,r1
  r0 = v0.L_I
  if r0 == 0 then goto L64 end
  if r0 == 1 then goto L94 end
  if r0 == 2 then goto L161 end
  if r0 == 3 then goto L205 end
  if r0 == 4 then goto L231 end
  if r0 == 5 then goto L257 end
  if r0 == 6 then goto L283 end
  if r0 == 7 then goto L313 end
  if r0 == 8 then goto L367 end
  if r0 == 9 then goto L406 end
  if r0 == 10 then goto L445 end
  goto L471
  ::L64::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),3000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  i.resetClock(v0)
  do return end
  ::L94::
  if math.fmod(i.tick,6) < 3 then goto L121 end
  r0 = v0
  r1 = r0
  r0.M_I = bit.tobit(r1.M_I + 1677721)
  r0,r1 = v0,0
  goto L123
  ::L121::
  r0,r1 = v0,1
  ::L123::
  r0.aw_Z = r1
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),5000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  v0.aw_Z = 1
  i.resetClock(v0)
  do return end
  ::L161::
  i.mi_V(v0)
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),10000) < 0 then goto L471 end
  v0.N_I = 0
  v0.O_I = 0
  i.resetClock(v0)
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  do return end
  ::L205::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),1000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  do return end
  ::L231::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),1000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  do return end
  ::L257::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),1000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  do return end
  ::L283::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),1000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  i.resetClock(v0)
  do return end
  ::L313::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),1000) < 0 then goto L471 end
  b.a_AAB = P.array(0,12,13)
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  b.mb_V_I(3)
  h.mb_V_I(v0.a_Lh,19)
  i.resetClock(v0)
  do return end
  ::L367::
  b.ma_V_I(3)
  v0.aw_Z = 1
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),15000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  i.resetClock(v0)
  do return end
  ::L406::
  v0.aw_Z = 1
  b.ma_V_I(3)
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.a_J),12000) < 0 then goto L471 end
  r0 = v0
  r1 = r0
  r0.L_I = bit.tobit(r1.L_I + 1)
  i.resetClock(v0)
  do return end
  ::L445::
  i.releaseAssets(v0)
  i.ma_V_I(v0,0)
  i.state = 22
  v0.aM_I = 0
  h.me_V(v0.a_Lh)
  ::L471::
  do return end
end

-- i.java  1174   k()V
function i.mk_V(v0)
  local v1,v2
  v0.F_Z = 0
  i.ma_V_La_Z(i.a_ALa[17],1)
  i.a_ALa[17] = nil
  v1 = e.a_AImage.n
  v2 = 0
  ::L29::
  if v2 >= v1 then goto L46 end
  e.a_AImage[v2] = nil
  v2 = v2 + 1
  goto L29
  ::L46::
  e.a_AImage = nil
  i.ma_V_La_Z(i.a_ALa[10],1)
  i.a_ALa[10] = nil
  i.ma_V_La_Z(i.a_ALa[46],1)
  i.a_ALa[46] = nil
  i.ma_V_La_Z(i.a_ALa[55],1)
  i.a_ALa[55] = nil
  i.a_AAImage[8] = nil
  i.ma_V_La_Z(i.a_ALa[59],1)
  i.a_AAImage[3] = nil
  i.ma_V_La_Z(i.a_ALa[17],1)
  i.a_ALa[17] = nil
  do return end
end
end
