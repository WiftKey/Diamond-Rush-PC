return function(P)
local i=P.i

-- i.java  18009   cD()V
function i.mcD_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,r0,r1
  if v0.dX_I ~= v0.dZ_I then goto L724 end
  if v0.dY_I ~= v0.ea_I then goto L724 end
  v1 = -1
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L38 end
  v1 = 2
  goto L192
  ::L38::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L52 end
  v1 = 3
  goto L192
  ::L52::
  r0 = i.ma_Z_I(16388)
  if r0 == 0 then goto L66 end
  v1 = 4
  goto L192
  ::L66::
  r0 = i.ma_Z_I(65544)
  if r0 == 0 then goto L80 end
  v1 = 1
  goto L192
  ::L80::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L154 end
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.o_J),2000) >= 0 then goto L105 end
  do return end
  ::L105::
  r0 = i.a_AAJ[v0.dX_I][v0.dY_I]
  r1 = r0
  v2 = r1
  r0 = i.ma_I_J_B_B(r0,6,5)
  v4 = r0
  i.releaseAssets(v0)
  i.mcs_V(v0)
  v0.levelId = v4
  i.mt_V(v0)
  i.keyMask = 0
  do return end
  ::L154::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L192 end
  v0.I_Z = 1
  v0.G_Z = 1
  v0.K_Z = 1
  v0.bs_I = 0
  i.state = 28
  i.keyMask = 0
  do return end
  ::L192::
  i.keyMask = 0
  if v1 == -1 then goto L724 end
  v2 = v0.dX_I
  v3 = v0.dY_I
  r0 = i.a_AAJ[v2][v3]
  r1 = r0
  v4 = r1
  r0 = i.ma_I_J_B_B(r0,11,3)
  v6 = r0
  v7 = 14
  v8 = -1
  v9 = -1
  v10 = 0
  ::L242::
  if v10 >= v6 then goto L432 end
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v11 = r0
  v7 = v7 + 4
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v12 = r0
  r0 = i.a_AAJ[v11][v12]
  r1 = r0
  v13 = r1
  r0 = i.ma_I_J_B_B(r0,0,3)
  r1 = r0
  v15 = r1
  if r0 ~= 1 then goto L301 end
  goto L423
  ::L301::
  r0 = v1
  if r0 == 1 then goto L332 end
  if r0 == 2 then goto L378 end
  if r0 == 3 then goto L401 end
  if r0 == 4 then goto L355 end
  goto L423
  ::L332::
  if v11 <= v2 then goto L423 end
  if v8 < 0 then goto L350 end
  v9 = v10
  goto L423
  ::L350::
  r0 = v10
  goto L421
  ::L355::
  if v11 >= v2 then goto L423 end
  if v8 < 0 then goto L373 end
  v9 = v10
  goto L423
  ::L373::
  r0 = v10
  goto L421
  ::L378::
  if v12 >= v3 then goto L423 end
  if v8 < 0 then goto L396 end
  v9 = v10
  goto L423
  ::L396::
  r0 = v10
  goto L421
  ::L401::
  if v12 <= v3 then goto L423 end
  if v8 < 0 then goto L419 end
  v9 = v10
  goto L423
  ::L419::
  r0 = v10
  ::L421::
  v8 = r0
  ::L423::
  v10 = v10 + 1
  v7 = v7 + 4
  goto L242
  ::L432::
  if v8 == -1 then goto L724 end
  v10 = -1
  if v9 == -1 then goto L638 end
  v7 = bit.tobit(14 + bit.tobit(bit.tobit(v8 * 2) * 4))
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v11 = r0
  v7 = v7 + 4
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v12 = r0
  v7 = bit.tobit(14 + bit.tobit(bit.tobit(v9 * 2) * 4))
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v13 = r0
  v7 = v7 + 4
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v14 = r0
  r0 = v1
  if r0 == 1 then goto L552 end
  if r0 == 2 then goto L599 end
  if r0 == 3 then goto L599 end
  if r0 == 4 then goto L552 end
  goto L635
  ::L552::
  if v3 ~= v12 then goto L563 end
  r0 = v8
  goto L633
  ::L563::
  if v3 ~= v14 then goto L572 end
  goto L631
  ::L572::
  r0 = math.abs(bit.tobit(v2 - v11))
  r1 = bit.tobit(v2 - v13)
  r1 = math.abs(r1)
  if r0 <= r1 then goto L594 end
  r0 = v8
  goto L633
  ::L594::
  r0 = v9
  goto L633
  ::L599::
  if v2 ~= v11 then goto L610 end
  r0 = v8
  goto L633
  ::L610::
  if v2 ~= v13 then goto L619 end
  goto L631
  ::L619::
  if v11 <= v13 then goto L631 end
  r0 = v8
  goto L633
  ::L631::
  r0 = v9
  ::L633::
  v10 = r0
  ::L635::
  goto L642
  ::L638::
  v10 = v8
  ::L642::
  if v10 == -1 then goto L724 end
  v7 = bit.tobit(14 + bit.tobit(bit.tobit(v10 * 2) * 4))
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v11 = r0
  v7 = v7 + 4
  r0 = i.ma_I_J_B_B(v4,P.byte(v7),4)
  v12 = r0
  r0 = i.a_AAJ[v11][v12]
  r1 = r0
  v13 = r1
  r0 = i.ma_I_J_B_B(r0,0,3)
  r1 = r0
  v15 = r1
  if r0 ~= 0 then goto L724 end
  v0.dZ_I = v11
  v0.ea_I = v12
  v0.ax_Z = 1
  ::L724::
  do return end
end
end
