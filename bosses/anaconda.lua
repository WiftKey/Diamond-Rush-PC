return function(P)
local g,i=P.g,P.i

-- i.java  10205   bu()V
function i.updateAnaconda(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,r0,r1
  if v0.bossState ~= 5 then goto L21 end
  if v0.Y_Z == 0 then goto L16 end
  do return end
  ::L16::
  v0.Y_Z = 1
  ::L21::
  v1 = i.a_ALg[5]
  r0 = v0
  r1 = r0
  r0.bossTimer = bit.tobit(r1.bossTimer + 1)
  v2 = -1
  v3 = i.a_ALg[4]
  v4 = -1
  r0 = i.mg_I(v0)
  v5 = r0
  if i.tiles[v0.E_I][2] ~= -1 then goto L80 end
  i.tiles[v0.E_I][2] = P.byte(31)
  ::L80::
  if i.tiles[v0.F_I][2] ~= -1 then goto L106 end
  i.tiles[v0.F_I][2] = P.byte(31)
  ::L106::
  r0 = v0.bossState
  if r0 == 0 then goto L172 end
  if r0 == 1 then goto L219 end
  if r0 == 2 then goto L431 end
  if r0 == 3 then goto L344 end
  if r0 == 4 then goto L571 end
  if r0 == 5 then goto L643 end
  if r0 == 6 then goto L195 end
  if r0 == 7 then goto L284 end
  if r0 == 9 then goto L763 end
  if r0 == 10 then goto L871 end
  if r0 == 11 then goto L962 end
  goto L1028
  ::L172::
  if v0.playerX < 10 then goto L1028 end
  v0.bossState = 6
  v0.bossTimer = 0
  goto L1028
  ::L195::
  if v0.bossTimer <= 10 then goto L1028 end
  v0.bossState = 1
  v2 = 2
  v0.bossTimer = 0
  goto L1028
  ::L219::
  v7 = 0
  if v0.bossTimer <= 40 then goto L244 end
  v0.bossState = 2
  v0.bossTimer = 0
  goto L1028
  ::L244::
  if v0.bossTimer <= 20 then goto L1028 end
  r0 = i.mc_Z_I_I(v0,v5,8)
  i.mm_V_I_I(v5,8)
  v0.B_I = v5
  v0.C_I = 8
  goto L1028
  ::L284::
  i.ml_V_I_I(v0.B_I,v0.C_I)
  v0.B_I = -1
  v0.C_I = -1
  if v0.bossTimer <= 80 then goto L324 end
  v0.bossState = 8
  i.mbS_V(v0)
  ::L324::
  if bit.band(v0.bossTimer,111) ~= 1 then goto L1028 end
  i.playSound(v0,7)
  goto L1028
  ::L344::
  v7 = 0
  if v0.bossTimer <= 40 then goto L1028 end
  if v0.bossHits <= 0 then goto L417 end
  if v0.H_I ~= 10 then goto L386 end
  v0.bossState = 9
  v0.bossTimer = 0
  goto L1028
  ::L386::
  if v0.H_I == 2 then goto L402 end
  if v0.H_I ~= 1 then goto L1028 end
  ::L402::
  v0.bossState = 4
  v0.bossTimer = 0
  v2 = 2
  goto L1028
  ::L417::
  v0.bossState = 7
  v0.bossTimer = 0
  goto L1028
  ::L431::
  v7 = 0
  r0 = i.mc_Z_I_I(v0,v5,8)
  if r0 == 0 then goto L505 end
  r0 = v0
  r1 = r0
  r0.bossHits = bit.tobit(r1.bossHits - 1)
  v0.H_I = v0.bossState
  i.ml_V_I_I(v0.B_I,v0.C_I)
  v0.B_I = -1
  v0.C_I = -1
  v0.H_I = v0.bossState
  v0.bossState = 3
  v2 = 3
  i.playSound(v0,10)
  ::L505::
  if v0.bossTimer <= 15 then goto L526 end
  if v1.f_I == 6 then goto L526 end
  v2 = 6
  ::L526::
  if v0.bossTimer <= 30 then goto L1028 end
  v0.bossState = 4
  v0.bossTimer = 0
  v2 = 0
  i.ml_V_I_I(v0.B_I,v0.C_I)
  v0.B_I = -1
  v0.C_I = -1
  goto L1028
  ::L571::
  if v0.bossHits > 1 then goto L583 end
  r0 = 5
  goto L585
  ::L583::
  r0 = 10
  ::L585::
  v7 = r0
  if v0.bossTimer < v7 then goto L610 end
  v0.bossState = 5
  v0.bossTimer = 0
  r0 = 4
  goto L630
  ::L610::
  if v0.bossTimer <= bit.arshift(v7,1) then goto L631 end
  if v1.f_I == 1 then goto L631 end
  r0 = 1
  ::L630::
  v2 = r0
  ::L631::
  r0 = i.md_Z(v0)
  i.mbt_V(v0)
  goto L1028
  ::L643::
  v8 = bit.tobit(v1.b_I + -40)
  v9 = bit.tobit(bit.tobit(v1.a_La.b_AS[v1.f_I] + v1.g_I) * 5)
  v9 = P.div(bit.tobit(bit.lshift(v1.a_La.f_AB[bit.tobit(v9 + 3)],0) * 1),1)
  r0 = bit.tobit(v8 - v9)
  r1 = r0
  v8 = r1
  if r0 > bit.tobit(bit.tobit(72 - v0.cameraY) + 40) then goto L751 end
  v0.I_I = 0
  i.mbw_V(v0)
  v0.bossState = 10
  v0.B_I = v5
  v0.C_I = 4
  i.mm_V_I_I(v0.B_I,v0.C_I)
  ::L751::
  r0 = i.md_Z(v0)
  i.mbt_V(v0)
  goto L1028
  ::L763::
  r0 = v0
  r1 = r0
  r0.bossTimer = bit.tobit(r1.bossTimer - 2)
  i.mbt_V(v0)
  v10 = bit.tobit(v1.b_I + -40)
  v11 = bit.tobit(bit.tobit(v1.a_La.b_AS[v1.f_I] + v1.g_I) * 5)
  v11 = P.div(bit.tobit(bit.lshift(v1.a_La.f_AB[bit.tobit(v11 + 3)],0) * 1),1)
  r0 = bit.tobit(v10 - v11)
  r1 = r0
  v10 = r1
  if r0 < bit.tobit(bit.tobit(240 - v0.cameraY) + 40) then goto L1028 end
  v0.bossState = 6
  v0.bossTimer = 0
  r0,r1 = v0,v0
  r1 = i.mi_I(r1)
  r0.ag_I = r1
  goto L1028
  ::L871::
  r0 = v0
  r1 = r0
  r0.bossTimer = bit.tobit(r1.bossTimer - 1)
  i.mbt_V(v0)
  r0 = v0
  r1 = r0
  r0.A_I = bit.tobit(r1.A_I + 1)
  if v0.A_I ~= 28 then goto L907 end
  v2 = 7
  ::L907::
  if v0.A_I < 50 then goto L1028 end
  v0.A_I = 0
  v0.bossState = 11
  i.ml_V_I_I(v0.B_I,v0.C_I)
  v0.B_I = -1
  v0.C_I = -1
  v2 = 8
  v4 = 2
  v0.i_Z = 1
  goto L1028
  ::L962::
  r0 = v0
  r1 = r0
  r0.bossTimer = bit.tobit(r1.bossTimer - 1)
  r0 = v0
  r1 = r0
  r0.A_I = bit.tobit(r1.A_I + 1)
  if v0.A_I < 12 then goto L1017 end
  v0.A_I = 0
  v0.bossState = 9
  v2 = 4
  v0.h_Z = 0
  v0.i_Z = 0
  goto L1028
  ::L1017::
  if v0.h_Z ~= 0 then goto L1028 end
  i.mbv_V(v0)
  ::L1028::
  if v2 ~= -1 then goto L1040 end
  g.mb_V(v1)
  goto L1045
  ::L1040::
  g.ma_V_I(v1,v2)
  ::L1045::
  if v0.i_Z == 0 then goto L1069 end
  if v4 ~= -1 then goto L1063 end
  g.mb_V(v3)
  do return end
  ::L1063::
  g.ma_V_I(v3,v4)
  ::L1069::
  do return end
end

-- i.java  10413   bv()V
function i.mbv_V(v0)
  local v1,r0,r1,r2,r3
  r0 = i.mg_I(v0)
  v1 = r0
  if v0.playerY ~= 4 then goto L58 end
  if v0.playerX < bit.tobit(v1 - 3) then goto L58 end
  if v0.playerX > bit.tobit(v1 + 4) then goto L58 end
  r0,r1,r2 = v0,1,64
  if v0.playerX ~= v1 then goto L49 end
  r3 = 4
  goto L50
  ::L49::
  r3 = 2
  ::L50::
  i.hurt(r0,r1,r2,r3)
  v0.h_Z = 1
  ::L58::
  do return end
end

-- i.java  10421   bw()V
function i.mbw_V(v0)
  v0.bj_I = 30
  if i.tiles[v0.E_I][v0.G_I] ~= -1 then goto L48 end
  i.tiles[v0.E_I][v0.D_I] = P.byte(0)
  i.mq_V_I_I(v0.E_I,v0.D_I)
  ::L48::
  if i.tiles[v0.F_I][v0.G_I] ~= -1 then goto L90 end
  i.tiles[v0.F_I][v0.D_I] = P.byte(0)
  i.mq_V_I_I(v0.F_I,v0.D_I)
  ::L90::
  do return end
end
end
