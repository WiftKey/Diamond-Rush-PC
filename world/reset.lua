return function(P)
local h,i=P.h,P.i

-- i.java  11444   f()V
function i.resume(v0)
  local r0,r1
  v0.ae_Z = 0
  i.U_Z = 1
  i.V_Z = 1
  v0.b_Z = 1
  i.keyMask = 0
  v0.dd_I = -1
  if v0.bo_I ~= 7 then goto L41 end
  v0.bq_I = 0
  ::L41::
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.a_J = (r1 - v0.n_J)
  r0 = i.state
  if r0 == 0 then goto L208 end
  if r0 == 1 then goto L241 end
  if r0 == 2 then goto L382 end
  if r0 == 4 then goto L209 end
  if r0 == 5 then goto L311 end
  if r0 == 6 then goto L208 end
  if r0 == 7 then goto L226 end
  if r0 == 8 then goto L317 end
  if r0 == 9 then goto L318 end
  if r0 == 10 then goto L236 end
  if r0 == 11 then goto L319 end
  if r0 == 12 then goto L208 end
  if r0 == 15 then goto L232 end
  if r0 == 16 then goto L332 end
  if r0 == 17 then goto L358 end
  if r0 == 18 then goto L359 end
  if r0 == 19 then goto L363 end
  if r0 == 20 then goto L364 end
  if r0 == 21 then goto L365 end
  if r0 == 22 then goto L208 end
  if r0 == 23 then goto L370 end
  if r0 == 25 then goto L359 end
  if r0 == 26 then goto L359 end
  if r0 == 27 then goto L371 end
  if r0 == 28 then goto L318 end
  if r0 == 30 then goto L209 end
  if r0 == 31 then goto L326 end
  if r0 == 33 then goto L405 end
  goto L410
  ::L208::
  do return end
  ::L209::
  if v0.af_Z == 0 then goto L410 end
  h.mb_V_I(v0.a_Lh,19)
  do return end
  ::L226::
  v0.bq_I = 1
  do return end
  ::L232::
  r0 = v0
  goto L406
  ::L236::
  i.V_Z = 0
  do return end
  ::L241::
  i.mB_V(v0)
  if i.D_Z == 0 then goto L252 end
  do return end
  ::L252::
  if v0.a_Lc == nil then goto L260 end
  do return end
  ::L260::
  if v0.an_I == 0 then goto L268 end
  do return end
  ::L268::
  if v0.v_Z == 0 then goto L276 end
  do return end
  ::L276::
  if v0.health > 0 then goto L284 end
  do return end
  ::L284::
  if i.a_ALg[0].f_I ~= 19 then goto L298 end
  do return end
  ::L298::
  if v0.C_Z == 0 then goto L306 end
  do return end
  ::L306::
  i.openPause(v0)
  do return end
  ::L311::
  v0.Q_Z = 1
  do return end
  ::L317::
  do return end
  ::L318::
  do return end
  ::L319::
  v0.bs_I = 6
  do return end
  ::L326::
  v0.P_Z = 1
  do return end
  ::L332::
  v0.lives = 0
  v0.bb_I = 0
  v0.n_Z = 0
  v0.V_I = 0
  v0.B_Z = 1
  do return end
  ::L358::
  do return end
  ::L359::
  r0 = v0
  goto L406
  ::L363::
  do return end
  ::L364::
  do return end
  ::L365::
  i.mct_V(v0)
  do return end
  ::L370::
  do return end
  ::L371::
  v0.aw_Z = 1
  v0.e_Z = 1
  do return end
  ::L382::
  i.g_Image = nil
  v0.m_Z = 1
  if v0.bo_I ~= 1 then goto L410 end
  v0.bq_I = 0
  do return end
  ::L405::
  r0 = v0
  ::L406::
  r0.aw_Z = 1
  ::L410::
  do return end
end

-- i.java  11577   bC()V
function i.mbC_V(v0)
  local v1,v2,r0,r1
  if v0.j_Z ~= 0 then goto L8 end
  do return end
  ::L8::
  v1 = 0
  ::L10::
  if v1 >= v0.mapWidth then goto L80 end
  v2 = 0
  ::L20::
  if v2 >= v0.mapHeight then goto L74 end
  if i.tiles[v1][v2] ~= 38 then goto L68 end
  r0 = i.ma_B_B_B_B_B(v0,P.byte(i.params[v1][v2]),P.byte(v1),P.byte(v2),0)
  r0 = v0
  r1 = r0
  r0.dw_I = bit.tobit(r1.dw_I + 1)
  ::L68::
  v2 = v2 + 1
  goto L20
  ::L74::
  v1 = v1 + 1
  goto L10
  ::L80::
  do return end
end

-- i.java  11590   n(II)V
function i.mn_V_I_I(v0,v1,v2)
  local r0,r1,r2,r3
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),4194304))
  r0,r1 = i.layer[v1],v2
  r2,r3 = r0,r1
  r0[r1] = bit.band(r2[r3],-256)
  r0,r1 = i.layer[v1],v2
  r2,r3 = r0,r1
  r0[r1] = bit.bor(r2[r3],14)
  do return end
end

-- i.java  11596   e()Z
function i.me_Z(v0)
  if v0.i_B == 4 then goto L24 end
  if v0.i_B == 5 then goto L24 end
  if v0.i_B ~= 3 then goto L26 end
  ::L24::
  do return 1 end
  ::L26::
  do return 0 end
end
end
