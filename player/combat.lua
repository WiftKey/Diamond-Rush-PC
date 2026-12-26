local locks=require("mechanics.locks")
return function(P)
local g,i=P.g,P.i

-- i.java  9260   bm()V
function i.resolveAction(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2,r3,r4
  if bit.band(v0.playerFlags,16384) ~= 0 then goto L15 end
  r0 = 0
  goto L16
  ::L15::
  r0 = 3
  ::L16::
  v1 = r0
  v2 = i.a_ALg[v1]
  v3 = -1
  v4 = 1
  v5 = 0
  r0 = g.ma_Z(v2)
  r1 = r0
  v6 = r1
  if r0 == 0 then goto L53 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.band(r1.playerFlags,-8193)
  ::L53::
  if v1 ~= 3 then goto L82 end
  if v6 == 0 then goto L1270 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.band(r1.playerFlags,-18433)
  r0 = i.mf_I(v0)
  goto L1269
  ::L82::
  r0 = v2.f_I
  if r0 == 0 then goto L654 end
  if r0 == 1 then goto L335 end
  if r0 == 2 then goto L661 end
  if r0 == 3 then goto L335 end
  if r0 == 4 then goto L716 end
  if r0 == 5 then goto L730 end
  if r0 == 6 then goto L716 end
  if r0 == 7 then goto L742 end
  if r0 == 8 then goto L680 end
  if r0 == 9 then goto L668 end
  if r0 == 10 then goto L1199 end
  if r0 == 11 then goto L950 end
  if r0 == 12 then goto L1233 end
  if r0 == 13 then goto L807 end
  if r0 == 14 then goto L807 end
  if r0 == 15 then goto L807 end
  if r0 == 16 then goto L807 end
  if r0 == 17 then goto L1018 end
  if r0 == 18 then goto L1018 end
  if r0 == 19 then goto L792 end
  if r0 == 20 then goto L777 end
  if r0 == 21 then goto L777 end
  if r0 == 22 then goto L777 end
  if r0 == 23 then goto L777 end
  if r0 == 24 then goto L754 end
  if r0 == 25 then goto L765 end
  if r0 == 26 then goto L704 end
  if r0 == 27 then goto L692 end
  if r0 == 28 then goto L807 end
  if r0 == 29 then goto L807 end
  if r0 == 30 then goto L777 end
  if r0 == 31 then goto L777 end
  if r0 == 32 then goto L777 end
  if r0 == 33 then goto L777 end
  if r0 == 34 then goto L646 end
  if r0 == 35 then goto L638 end
  if r0 == 36 then goto L358 end
  if r0 == 37 then goto L358 end
  if r0 == 38 then goto L358 end
  if r0 == 39 then goto L358 end
  if r0 == 40 then goto L517 end
  if r0 == 41 then goto L296 end
  if r0 == 42 then goto L296 end
  if r0 == 43 then goto L296 end
  if r0 == 44 then goto L296 end
  if r0 == 45 then goto L296 end
  if r0 == 46 then goto L296 end
  if r0 == 47 then goto L367 end
  if r0 == 48 then goto L517 end
  goto L1257
  ::L296::
  if v6 == 0 then goto L1270 end
  v3 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.j_B = r3
  r0.k_B = r1
  v0.moveLeft = 0
  i.keyMask = 0
  goto L1270
  ::L335::
  if v6 == 0 then goto L352 end
  v3 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  ::L352::
  v5 = 1
  goto L1270
  ::L358::
  if v6 == 0 then goto L1270 end
  r0 = 4
  goto L1259
  ::L367::
  v0.moveLeft = 0
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.k_B = r3
  r0.j_B = r1
  if bit.band(i.tick,1) ~= 0 then goto L482 end
  v7 = bit.tobit(bit.tobit(v0.playerX - 2) + math.fmod(i.tick,5))
  v8 = bit.tobit(bit.tobit(v0.playerY - 2) + math.fmod(i.tick,3))
  if v7 ~= v0.playerX then goto L467 end
  if v8 == v0.playerY then goto L447 end
  if v8 ~= bit.tobit(v0.playerY - 1) then goto L467 end
  ::L447::
  r0 = v7
  if bit.band(bit.arshift(i.tick,1),1) ~= 0 then goto L463 end
  r1 = 1
  goto L464
  ::L463::
  r1 = -1
  ::L464::
  v7 = bit.tobit(r0 + r1)
  ::L467::
  i.md_V_I_I_I(v0,v7,v8,math.fmod(bit.tobit(i.tick * 3),5))
  ::L482::
  if v6 == 0 then goto L1270 end
  v3 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  r0,r1,r2,r3 = v0,v0,v0,-1
  r2,r3,r4 = r3,r2,r3
  r3.aC_I = r4
  r1,r2,r3 = r2,r1,r2
  r2.aB_I = r3
  r0.aA_I = r1
  goto L1270
  ::L517::
  v0.moveLeft = 0
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.k_B = r3
  r0.j_B = r1
  if v2.h_I ~= 0 then goto L594 end
  r0 = v2.g_I
  if v2.f_I ~= 40 then goto L557 end
  r1 = 12
  goto L559
  ::L557::
  r1 = 6
  ::L559::
  if r0 ~= r1 then goto L567 end
  i.playSound(v0,4)
  ::L567::
  r0 = v2.g_I
  if v2.f_I ~= 40 then goto L585 end
  r1 = 13
  goto L587
  ::L585::
  r1 = 6
  ::L587::
  if r0 ~= r1 then goto L594 end
  i.mbQ_V(v0)
  ::L594::
  r0 = g.ma_Z(v2)
  if r0 == 0 then goto L1270 end
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.k_J = r1
  v3 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  r0,r1,r2,r3 = v0,v0,v0,-1
  r2,r3,r4 = r3,r2,r3
  r3.aC_I = r4
  r1,r2,r3 = r2,r1,r2
  r2.aB_I = r3
  r0.aA_I = r1
  goto L1270
  ::L638::
  v5 = 1
  r0 = 35
  goto L1269
  ::L646::
  v5 = 1
  r0 = 34
  goto L1269
  ::L654::
  v5 = 1
  r0 = 0
  goto L1269
  ::L661::
  v5 = 1
  r0 = 2
  goto L1269
  ::L668::
  if v0.l_Z ~= 0 then goto L1270 end
  r0 = 27
  goto L1269
  ::L680::
  if v0.l_Z ~= 0 then goto L1270 end
  r0 = 26
  goto L1269
  ::L692::
  if v0.l_Z ~= 0 then goto L1270 end
  r0 = 9
  goto L1269
  ::L704::
  if v0.l_Z ~= 0 then goto L1270 end
  r0 = 8
  goto L1269
  ::L716::
  if v0.l_Z == 0 then goto L1270 end
  r0 = v2.f_I
  goto L1269
  ::L730::
  if v0.l_Z ~= 0 then goto L1270 end
  r0 = 24
  goto L1269
  ::L742::
  if v0.l_Z ~= 0 then goto L1270 end
  r0 = 25
  goto L1269
  ::L754::
  if v0.l_Z == 0 then goto L1270 end
  r0 = 5
  goto L1269
  ::L765::
  if v0.l_Z == 0 then goto L1270 end
  r0 = 7
  goto L1269
  ::L777::
  if v6 == 0 then goto L1270 end
  v4 = 0
  i.keyMask = 0
  goto L1270
  ::L792::
  if v6 == 0 then goto L1270 end
  v4 = 0
  i.respawn(v0)
  goto L1270
  ::L807::
  if v6 == 0 then goto L830 end
  i.keyMask = 0
  v0.k_B = 0
  v0.moveLeft = 0
  r0 = 0
  goto L1259
  ::L830::
  if bit.band(v0.playerFlags,8192) ~= 0 then goto L1270 end
  if v2.g_I ~= 2 then goto L1270 end
  if v2.h_I ~= 0 then goto L1270 end
  v7 = bit.tobit(v0.playerX - i.g_AB[bit.band(v0.playerFlags,7)])
  v8 = bit.tobit(v0.playerY - i.g_AB[bit.tobit(bit.band(v0.playerFlags,7) + 8)])
  if i.i_AB[9] < 8 then goto L930 end
  if v2.g_I ~= 2 then goto L930 end
  if v2.h_I ~= 0 then goto L930 end
  i.md_V_I_I_I(v0,v7,v8,-1)
  ::L930::
  i.mf_V_I_I(v0,v7,v8)
  v0.j_B = 0
  i.keyMask = 0
  goto L1270
  ::L950::
  if i.tiles[v0.playerX][bit.tobit(v0.playerY - 1)] ~= -1 then goto L973 end
  r0 = 0
  goto L1259
  ::L973::
  if v6 == 0 then goto L1270 end
  if i.tiles[v0.playerX][bit.tobit(v0.playerY - 1)] == -1 then goto L1270 end
  v0.b_J = 0
  i.hurt(v0,i.i_AB[8],32,0)
  goto L1270
  ::L1018::
  if v6 == 0 then goto L1043 end
  v3 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  v0.moveLeft = 0
  goto L1270
  ::L1043::
  if v2.g_I <= 0 then goto L1270 end
  if v0.aA_I == -1 then goto L1270 end
  locks.open(i,v0,v2.f_I)
  r0,r1,r2 = v0,v0,-1
  r1,r2,r3 = r2,r1,r2
  r2.aC_I = r3
  r0.aA_I = r1
  goto L1270
  ::L1199::
  if v6 == 0 then goto L1223 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.band(r1.playerFlags,-2049)
  r0 = i.mf_I(v0)
  goto L1269
  ::L1223::
  v0.b_J = 40
  goto L1270
  ::L1233::
  if v0.bl_I >= 160 then goto L1270 end
  r0 = v0
  r1 = r0
  r0.bl_I = bit.tobit(r1.bl_I + 12)
  goto L1270
  ::L1257::
  r0 = 36
  ::L1259::
  r0 = bit.tobit(bit.tobit(r0 + bit.band(v0.playerFlags,7)) - 1)
  ::L1269::
  v3 = r0
  ::L1270::
  if v5 == 0 then goto L1285 end
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.am_I - 1)
  goto L1288
  ::L1285::
  r0,r1 = v0,70
  ::L1288::
  r0.am_I = r1
  if v3 == -1 then goto L1301 end
  i.mn_V_I(v0,v3)
  ::L1301::
  if v4 == 0 then goto L1310 end
  g.mb_V(v2)
  ::L1310::
  r0 = v0
  if v0.b_I <= 0 then goto L1332 end
  r1 = v0
  r2 = r1
  r2 = bit.tobit(r2.b_I - 1)
  r1,r2,r3 = r2,r1,r2
  r2.b_I = r3
  goto L1333
  ::L1332::
  r1 = 0
  ::L1333::
  r0.b_I = r1
  do return end
end
end
