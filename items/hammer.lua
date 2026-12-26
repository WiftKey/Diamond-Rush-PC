return function(P)
local i=P.i

-- i.java  7973   f(II)V
function i.mf_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,r0,r1,r2,r3
  r0 = P.array(0,5)
  r1 = r0
  r2,r3 = 0,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 1,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 2,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 3,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 4,0
  r1[r2] = r3
  v3 = r0
  r0 = P.array(0,5)
  r1 = r0
  r2,r3 = 0,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 1,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 2,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 3,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 4,-1
  r1[r2] = r3
  v4 = r0
  v5 = 0
  if i.i_AB[9] < 8 then goto L67 end
  r0 = 1
  goto L68
  ::L67::
  r0 = 0
  ::L68::
  v6 = r0
  v7 = 0
  r0 = i.tiles[v1][v2]
  if r0 == 0 then goto L182 end
  if r0 == 9 then goto L140 end
  if r0 == 10 then goto L218 end
  if r0 == 16 then goto L256 end
  if r0 == 18 then goto L175 end
  if r0 == 30 then goto L188 end
  goto L265
  ::L140::
  if bit.band(v0.playerFlags,8192) ~= 0 then goto L317 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.bor(r1.playerFlags,8192)
  v5 = 1
  i.mg_V_I_I(v0,v1,v2)
  goto L317
  ::L175::
  r0 = i.mc_Z(v0)
  goto L315
  ::L182::
  v7 = 1
  goto L317
  ::L188::
  v5 = 1
  if i.params[v1][v2] ~= 0 then goto L317 end
  i.playSound(v0,11)
  i.params[v1][v2] = 1
  goto L317
  ::L218::
  if v0.x_B ~= 3 then goto L317 end
  if i.params[v1][v2] > 0 then goto L317 end
  v5 = 1
  i.params[v1][v2] = 1
  i.mb_V_I_I(v0,v1,v2)
  goto L317
  ::L256::
  v5 = 1
  v7 = 1
  goto L317
  ::L265::
  if bit.tobit(i.tiles[v1][v2] - 80) >= 0 then goto L311 end
  if bit.band(i.layer[v1][v2],255) ~= 7 then goto L317 end
  if bit.band(bit.arshift(i.layer[v1][v2],8),240) ~= 0 then goto L317 end
  ::L311::
  v7 = 1
  r0 = 1
  ::L315::
  v5 = r0
  ::L317::
  if v7 == 0 then goto L350 end
  i.mt_V_I(200)
  i.playSound(v0,6)
  i.mn_V_I(v0,bit.tobit(bit.tobit(41 + bit.band(v0.playerFlags,7)) - 1))
  ::L350::
  if v5 ~= 0 then goto L828 end
  v9 = 0
  ::L358::
  if v9 >= 5 then goto L828 end
  v10 = bit.tobit(v1 + v3[v9])
  v11 = bit.tobit(v2 + v4[v9])
  if v10 < 0 then goto L822 end
  if v10 >= v0.mapWidth then goto L822 end
  if v11 < 0 then goto L822 end
  if v11 < v0.mapHeight then goto L412 end
  goto L822
  ::L412::
  v8 = i.tiles[v10][v11]
  v12 = 0
  v13 = 0
  r0 = v8
  if r0 == 1 then goto L488 end
  if r0 == 19 then goto L539 end
  if r0 == 43 then goto L539 end
  if r0 == 45 then goto L539 end
  if r0 == 46 then goto L539 end
  if r0 == 49 then goto L539 end
  goto L629
  ::L488::
  if v10 ~= bit.tobit(v0.playerX - i.g_AB[bit.band(v0.playerFlags,7)]) then goto L629 end
  if v11 ~= bit.tobit(v0.playerY - i.g_AB[bit.tobit(bit.band(v0.playerFlags,7) + 8)]) then goto L629 end
  v13 = 1
  goto L629
  ::L539::
  r0 = bit.band(i.params[v10][v11],7)
  r1 = r0
  v14 = r1
  if r0 ~= 0 then goto L561 end
  r0 = 0
  goto L570
  ::L561::
  r0 = i.offsets[v10][v11]
  ::L570::
  v15 = r0
  if v8 == 49 then goto L590 end
  if v8 == 46 then goto L590 end
  r0 = 1
  goto L591
  ::L590::
  r0 = 0
  ::L591::
  v16 = r0
  r0 = i.movingOverlap(v1,v2,0,0,v10,v11,v14,v15)
  if r0 == 0 then goto L618 end
  v13 = 1
  v12 = v16
  ::L618::
  if v13 == 0 then goto L629 end
  i.playSound(v0,10)
  ::L629::
  if v6 == 0 then goto L686 end
  if v13 == 0 then goto L686 end
  if v10 ~= v0.playerX then goto L657 end
  if v11 == v0.playerY then goto L686 end
  ::L657::
  r0 = i.mb_Z_I_I(v0,v10,v11)
  r1 = r0
  v14 = r1
  if r0 == 0 then goto L822 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.bor(r1.playerFlags,8192)
  goto L822
  ::L686::
  if v12 == 0 then goto L822 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.bor(r1.playerFlags,8192)
  if v8 ~= 45 then goto L812 end
  r0 = bit.arshift(bit.band(i.params[v10][v11],7168),10)
  r1 = r0
  v14 = r1
  if r0 ~= 3 then goto L754 end
  i.tiles[v10][v11] = P.byte(-1)
  i.mp_V_I_I(v0,v10,v11)
  goto L822
  ::L754::
  v14 = v14 + 1
  i.params[v10][v11] = bit.bor(10,bit.lshift(v14,10))
  i.params[v10][v11] = bit.bor(bit.band(i.params[v10][v11],-249),120)
  i.offsets[v10][v11] = P.byte(0)
  goto L822
  ::L812::
  i.mc_V_I_I_I(v0,v8,v10,v11)
  ::L822::
  v9 = v9 + 1
  goto L358
  ::L828::
  do return end
end
end
