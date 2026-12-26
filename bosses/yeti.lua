return function(P)
local d,g,h,i=P.d,P.g,P.h,P.i

-- i.java  10439   by()V
function i.updateYeti(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,r0,r1,r2,r3
  v1 = i.a_ALg[5]
  v2 = v0.cellX
  v3 = v0.cellY
  v4 = bit.tobit(v0.playerX - 8)
  v5 = bit.tobit(v0.playerX + 8)
  v6 = bit.tobit(v0.playerY + 8)
  v7 = bit.tobit(v0.playerY - 8)
  v8 = 15
  ::L56::
  if v8 > 22 then goto L150 end
  v9 = 14
  ::L67::
  if v9 > 21 then goto L144 end
  if v9 <= v4 then goto L105 end
  if v9 >= v5 then goto L105 end
  if v8 <= v6 then goto L105 end
  if v8 >= v7 then goto L105 end
  goto L138
  ::L105::
  if i.tiles[v9][v8] == 44 then goto L122 end
  goto L138
  ::L122::
  v0.cellX = v9
  v0.cellY = v8
  i.updateIcicle(v0)
  ::L138::
  v9 = v9 + 1
  goto L67
  ::L144::
  v8 = v8 + 1
  goto L56
  ::L150::
  v0.cellX = v2
  v0.cellY = v3
  if v0.health ~= 0 then goto L171 end
  i.mbx_V(v0)
  ::L171::
  if v0.bossState ~= 12 then goto L226 end
  r0 = v0
  r1 = r0
  r1 = r1.bossTimer
  r0,r1,r2 = r1,r0,r1
  r2 = bit.tobit(r2 + 1)
  r1.bossTimer = r2
  if r0 <= 100 then goto L213 end
  v0.bossState = 15
  i.mp_V_I_I(v0,11,11)
  goto L222
  ::L213::
  h.mb_V_I(v0.a_Lh,7)
  ::L222::
  r0 = v1
  goto L1775
  ::L226::
  if v0.bossState ~= -1 then goto L258 end
  if bit.tobit(v0.playerX * 24) < 336 then goto L1778 end
  v0.bossState = 0
  g.ma_V_I(v1,0)
  do return end
  ::L258::
  if v0.bossState == 15 then goto L1778 end
  if v0.bossState == -1 then goto L1778 end
  v8 = -1
  v9 = bit.tobit(bit.tobit(v0.playerX * 24) + 12)
  v10 = bit.tobit(v0.playerY * 24)
  v11 = bit.tobit(v0.ah_I + 24)
  if P.compare(v0.l_J,0) ~= 0 then goto L342 end
  if v0.health == 0 then goto L342 end
  r0,r1,r2,r3 = v0,i.tick,340,441
  r2 = d.ma_I_I_I(r2,r3)
  r0.l_J = bit.tobit(r1 + r2)
  ::L342::
  if v0.bossHits > 0 then goto L352 end
  goto L367
  ::L352::
  if math.fmod(i.tick,v0.bossHits) ~= 0 then goto L367 end
  r0 = 2
  goto L368
  ::L367::
  r0 = 1
  ::L368::
  v12 = r0
  if v0.bossState == 10 then goto L388 end
  if v0.bossState ~= 11 then goto L405 end
  ::L388::
  if bit.band(i.tick,11) ~= 0 then goto L401 end
  r0 = 2
  goto L403
  ::L401::
  r0 = v12
  ::L403::
  v12 = r0
  ::L405::
  r0 = v12
  r1 = r0
  r1 = bit.tobit(r1 - 1)
  v12 = r1
  if r0 <= 0 then goto L1338 end
  r0 = v0.bossState
  if r0 == 0 then goto L576 end
  if r0 == 1 then goto L606 end
  if r0 == 2 then goto L492 end
  if r0 == 3 then goto L534 end
  if r0 == 4 then goto L836 end
  if r0 == 5 then goto L934 end
  if r0 == 6 then goto L1032 end
  if r0 == 7 then goto L1032 end
  if r0 == 10 then goto L636 end
  if r0 == 11 then goto L736 end
  if r0 == 13 then goto L1032 end
  if r0 == 14 then goto L1032 end
  goto L1273
  ::L492::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L1273 end
  if P.compare(i.tick,v0.l_J) <= 0 then goto L523 end
  r0,r1 = v0,13
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L523::
  r0,r1 = v0,4
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L534::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L1273 end
  if P.compare(i.tick,v0.l_J) <= 0 then goto L565 end
  r0,r1 = v0,14
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L565::
  r0,r1 = v0,5
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L576::
  if v11 <= 360 then goto L595 end
  r0,r1 = v0,4
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L595::
  r0,r1 = v0,5
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L606::
  if v11 >= 504 then goto L625 end
  r0,r1 = v0,5
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L625::
  r0,r1 = v0,4
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L636::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L723 end
  v0.bj_I = 10
  v11 = bit.tobit(v0.ah_I + 24)
  if P.compare(i.tick,v0.l_J) <= 0 then goto L682 end
  r0,r1 = v0,13
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L682::
  if v10 < 504 then goto L712 end
  if v9 < bit.tobit(v11 - 48) then goto L1273 end
  r0,r1 = v0,6
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L712::
  r0,r1 = v0,4
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L723::
  r0 = v0
  r1 = r0
  r0.ah_I = bit.tobit(r1.ah_I - 2)
  goto L1273
  ::L736::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L823 end
  v0.bj_I = 10
  v11 = bit.tobit(v0.ah_I + 24)
  if P.compare(i.tick,v0.l_J) <= 0 then goto L782 end
  r0,r1 = v0,14
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L782::
  if v10 < 504 then goto L812 end
  if v9 > bit.tobit(v11 + 48) then goto L1273 end
  r0,r1 = v0,7
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L812::
  r0,r1 = v0,5
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L823::
  r0 = v0
  r1 = r0
  r0.ah_I = bit.tobit(r1.ah_I + 2)
  goto L1273
  ::L836::
  if P.compare(i.tick,v0.l_J) <= 0 then goto L860 end
  r0,r1 = v0,13
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L860::
  if v10 < 504 then goto L897 end
  if v9 >= v11 then goto L897 end
  if bit.tobit(v0.ah_I - 48) < 360 then goto L897 end
  r0,r1 = v0,10
  r2 = r1
  v8 = r2
  r0.bossState = r1
  ::L897::
  if v11 > 360 then goto L913 end
  r0,r1 = v0,5
  r2 = r1
  v8 = r2
  r0.bossState = r1
  ::L913::
  if v0.bossState ~= 4 then goto L1273 end
  r0 = v0
  r1 = r0
  r0.ah_I = bit.tobit(r1.ah_I - 1)
  goto L1273
  ::L934::
  if P.compare(i.tick,v0.l_J) <= 0 then goto L958 end
  r0,r1 = v0,14
  r2 = r1
  v8 = r2
  r0.bossState = r1
  goto L1273
  ::L958::
  if v10 < 504 then goto L995 end
  if v9 <= v11 then goto L995 end
  if bit.tobit(v0.ah_I + 48) > 504 then goto L995 end
  r0,r1 = v0,11
  r2 = r1
  v8 = r2
  r0.bossState = r1
  ::L995::
  if v11 < 504 then goto L1011 end
  r0,r1 = v0,4
  r2 = r1
  v8 = r2
  r0.bossState = r1
  ::L1011::
  if v0.bossState ~= 5 then goto L1273 end
  r0 = v0
  r1 = r0
  r0.ah_I = bit.tobit(r1.ah_I + 1)
  goto L1273
  ::L1032::
  v14 = 0
  v15 = 0
  v16 = 0
  r0 = v0.bossState
  if r0 == 6 then goto L1096 end
  if r0 == 7 then goto L1106 end
  if r0 == 13 then goto L1096 end
  if r0 == 14 then goto L1106 end
  goto L1115
  ::L1096::
  v14 = 4
  v15 = 2
  r0 = 1
  goto L1113
  ::L1106::
  v14 = 5
  v15 = 1
  r0 = 2
  ::L1113::
  v16 = r0
  ::L1115::
  if v1.g_I ~= 5 then goto L1160 end
  if v1.h_I ~= 0 then goto L1160 end
  if v0.bossState == 13 then goto L1148 end
  if v0.bossState ~= 14 then goto L1154 end
  ::L1148::
  r0,r1 = v0,80
  goto L1157
  ::L1154::
  r0,r1 = v0,10
  ::L1157::
  r0.bj_I = r1
  ::L1160::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L1223 end
  if v0.bossState == 13 then goto L1185 end
  if v0.bossState ~= 14 then goto L1214 end
  ::L1185::
  v0.m_J = bit.tobit(i.tick + 40)
  r0,r1,r2,r3 = v0,i.tick,340,441
  r2 = d.ma_I_I_I(r2,r3)
  r0.l_J = bit.tobit(r1 + r2)
  ::L1214::
  r0,r1 = v0,v14
  r2 = r1
  v8 = r2
  r0.bossState = r1
  ::L1223::
  if v1.g_I < 5 then goto L1273 end
  if v10 < 504 then goto L1273 end
  if v9 < bit.tobit(v11 - bit.tobit(v15 * 24)) then goto L1273 end
  if v9 > bit.tobit(v11 + bit.tobit(v16 * 24)) then goto L1273 end
  i.hurt(v0,1,48,4)
  ::L1273::
  if v10 < 504 then goto L1319 end
  if v9 < bit.tobit(v11 - 24) then goto L1319 end
  if v9 > bit.tobit(v11 + 24) then goto L1319 end
  i.hurt(v0,1,48,i.h_AB[bit.band(v0.playerFlags,7)])
  ::L1319::
  if v0.bossHits > 0 then goto L405 end
  v0.bossState = 12
  v0.bossTimer = 0
  do return end
  ::L1338::
  if v0.ce_I ~= 5 then goto L1538 end
  if v0.cf_I > 0 then goto L1446 end
  if v0.bossHits > 2 then goto L1403 end
  i.tiles[10][16] = P.byte(45)
  i.dirty[10][16] = P.byte(24)
  i.offsets[10][16] = P.byte(0)
  i.params[10][16] = 0
  ::L1403::
  i.tiles[26][19] = P.byte(45)
  i.dirty[26][19] = P.byte(24)
  i.offsets[26][19] = P.byte(0)
  r0,r1 = i.params[26],19
  goto L1536
  ::L1446::
  i.tiles[10][19] = P.byte(45)
  i.dirty[10][19] = P.byte(24)
  i.offsets[10][19] = P.byte(0)
  i.params[10][19] = 0
  if v0.bossHits > 2 then goto L1538 end
  i.tiles[26][16] = P.byte(45)
  i.dirty[26][16] = P.byte(24)
  i.offsets[26][16] = P.byte(0)
  r0,r1 = i.params[26],16
  ::L1536::
  r0[r1] = 0
  ::L1538::
  if v0.bossState == 10 then goto L1761 end
  if v0.bossState == 11 then goto L1761 end
  v13 = 21
  ::L1560::
  if v13 >= 23 then goto L1761 end
  v14 = bit.tobit(P.div(v11,24) - 1)
  ::L1576::
  if v14 >= bit.tobit(bit.tobit(P.div(v11,24) - 2) + 4) then goto L1755 end
  if i.tiles[v14][v13] ~= 9 then goto L1749 end
  if bit.band(i.params[v14][v13],7) ~= 3 then goto L1693 end
  r0 = v0
  r1 = r0
  r0.bossHits = bit.tobit(r1.bossHits - 1)
  r0 = v0.bossState
  if r0 == 0 then goto L1680 end
  if r0 == 1 then goto L1685 end
  if r0 == 2 then goto L1680 end
  if r0 == 3 then goto L1685 end
  if r0 == 4 then goto L1680 end
  if r0 == 5 then goto L1685 end
  if r0 == 6 then goto L1680 end
  if r0 == 7 then goto L1685 end
  goto L1693
  ::L1680::
  r0,r1 = v0,2
  goto L1687
  ::L1685::
  r0,r1 = v0,3
  ::L1687::
  r2 = r1
  v8 = r2
  r0.bossState = r1
  ::L1693::
  i.tiles[v14][v13] = P.byte(-1)
  i.mb_V_I_I(v0,v14,v13)
  i.tiles[v14][v13] = P.byte(30)
  i.dirty[v14][v13] = P.byte(24)
  i.params[v14][v13] = 4
  i.playSound(v0,14)
  ::L1749::
  v14 = v14 + 1
  goto L1576
  ::L1755::
  v13 = v13 + 1
  goto L1560
  ::L1761::
  if v8 == -1 then goto L1774 end
  g.ma_V_I(v1,v8)
  do return end
  ::L1774::
  r0 = v1
  ::L1775::
  g.mb_V(r0)
  ::L1778::
  do return end
end
end
