return function(P)
local i=P.i

-- i.java  13058   bJ()V
function i.mbJ_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  v3 = bit.band(i.params[v1][v2],31)
  v4 = bit.arshift(bit.band(i.params[v1][v2],8160),5)
  r0 = i.ma_I_La_I(i.a_ALa[29],v3)
  v5 = r0
  if bit.band(i.layer[v1][v2],255) ~= 35 then goto L68 end
  r0 = 1
  goto L69
  ::L68::
  r0 = 0
  ::L69::
  r1 = r0
  v6 = r1
  if r0 == 0 then goto L102 end
  v4 = v4 + 1
  if v4 <= v5 then goto L88 end
  v4 = 0
  ::L88::
  i.params[v1][v2] = bit.bor(0,bit.lshift(v4,5))
  do return end
  ::L102::
  if i.tiles[v1][bit.tobit(v2 + 1)] >= 0 then goto L222 end
  if v3 == 8 then goto L222 end
  if v3 == 9 then goto L222 end
  r0 = v3
  if r0 == 0 then goto L168 end
  if r0 == 2 then goto L168 end
  if r0 == 4 then goto L168 end
  if r0 == 6 then goto L168 end
  goto L173
  ::L168::
  r0 = 8
  goto L175
  ::L173::
  r0 = 9
  ::L175::
  v3 = r0
  i.offsets[v1][bit.tobit(v2 + 1)] = P.byte(18)
  i.tiles[v1][bit.tobit(v2 + 1)] = P.byte(46)
  i.tiles[v1][v2] = P.byte(-1)
  i.params[v1][bit.tobit(v2 + 1)] = v3
  i.mq_V_I_I(v1,v2)
  do return end
  ::L222::
  if v3 == 8 then goto L234 end
  if v3 ~= 9 then goto L399 end
  ::L234::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 6)))
  if i.offsets[v1][v2] >= 0 then goto L346 end
  if i.tiles[v1][bit.tobit(v2 + 1)] >= 0 then goto L315 end
  i.offsets[v1][bit.tobit(v2 + 1)] = P.byte(18)
  i.tiles[v1][bit.tobit(v2 + 1)] = P.byte(46)
  i.tiles[v1][v2] = P.byte(-1)
  i.params[v1][bit.tobit(v2 + 1)] = v3
  i.mq_V_I_I(v1,v2)
  do return end
  ::L315::
  if v3 ~= 8 then goto L326 end
  r0 = 10
  goto L328
  ::L326::
  r0 = 11
  ::L328::
  v3 = r0
  i.params[v1][v2] = v3
  i.offsets[v1][v2] = P.byte(0)
  do return end
  ::L346::
  r0 = i.movingOverlap(v1,v2,3,i.offsets[v1][v2],v0.playerX,v0.playerY,bit.band(v0.playerFlags,7),v0.moveLeft)
  if r0 == 0 then goto L1244 end
  i.hurt(v0,1,48,bit.band(i.params[v1][v2],7))
  do return end
  ::L399::
  r0 = i.mi_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L428 end
  i.tiles[v1][v2] = P.byte(-1)
  i.mp_V_I_I(v0,v1,v2)
  i.mq_V_I_I(v1,v2)
  do return end
  ::L428::
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 - 1),v2)
  if r0 ~= 0 then goto L461 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + 1),v2)
  if r0 ~= 0 then goto L461 end
  r0 = i.md_Z_I_I(v0,v1,bit.tobit(v2 - 1))
  if r0 == 0 then goto L510 end
  ::L461::
  if v0.playerY ~= bit.tobit(v2 - 1) then goto L476 end
  r0 = 17
  goto L503
  ::L476::
  if v0.playerX ~= bit.tobit(v1 - 1) then goto L491 end
  r0 = 16
  goto L503
  ::L491::
  if v0.playerX ~= bit.tobit(v1 + 1) then goto L504 end
  r0 = 15
  ::L503::
  v3 = r0
  ::L504::
  v4 = 0
  goto L1219
  ::L510::
  v7 = bit.band(v0.playerFlags,7)
  if v0.playerX ~= v1 then goto L630 end
  if v0.moveLeft ~= 6 then goto L630 end
  if v7 == 4 then goto L548 end
  if v7 ~= 2 then goto L630 end
  ::L548::
  if v0.playerY >= v2 then goto L630 end
  if i.tiles[v1][bit.tobit(v2 - 1)] >= 0 then goto L630 end
  if bit.tobit(v2 * 24) > bit.tobit(bit.tobit(v0.cameraY + 320) - 80) then goto L630 end
  r0 = v3
  if r0 == 0 then goto L616 end
  if r0 == 1 then goto L621 end
  if r0 == 2 then goto L616 end
  if r0 == 3 then goto L621 end
  goto L627
  ::L616::
  r0 = 6
  goto L623
  ::L621::
  r0 = 7
  ::L623::
  v3 = r0
  v4 = 0
  ::L627::
  goto L1219
  ::L630::
  if v0.playerY ~= v2 then goto L756 end
  if v0.moveLeft ~= 6 then goto L756 end
  if v7 == 1 then goto L659 end
  if v7 ~= 3 then goto L756 end
  ::L659::
  if v3 < 0 then goto L756 end
  if v3 > 3 then goto L756 end
  if v0.playerX >= v1 then goto L703 end
  if i.tiles[bit.tobit(v1 - 1)][v2] >= 0 then goto L703 end
  if bit.tobit(v1 * 24) < bit.tobit(v0.cameraX + 240) then goto L736 end
  ::L703::
  if v0.playerX <= v1 then goto L756 end
  if i.tiles[bit.tobit(v1 + 1)][v2] >= 0 then goto L756 end
  if bit.tobit(bit.tobit(v1 + 1) * 24) <= v0.cameraX then goto L756 end
  ::L736::
  if v0.playerX >= v1 then goto L748 end
  r0 = 4
  goto L749
  ::L748::
  r0 = 5
  ::L749::
  v3 = r0
  v4 = 0
  goto L1219
  ::L756::
  v4 = v4 + 1
  r0 = v3
  if r0 == 4 then goto L792 end
  if r0 == 5 then goto L863 end
  if r0 == 6 then goto L934 end
  if r0 == 7 then goto L934 end
  goto L1005
  ::L792::
  v8 = bit.tobit(v1 - 1)
  if i.tiles[v8][v2] >= 0 then goto L1005 end
  r0,r1,r2,r3 = v4,i.a_ALa[29],4,1
  r1 = i.mb_I_La_I_I(r1,r2,r3)
  if r0 ~= r1 then goto L1005 end
  i.tiles[v8][v2] = P.byte(21)
  i.params[v8][v2] = 4
  i.offsets[v8][v2] = P.byte(18)
  r0,r1 = i.dirty[v8],v2
  goto L1002
  ::L863::
  v9 = bit.tobit(v1 + 1)
  if i.tiles[v9][v2] >= 0 then goto L1005 end
  r0,r1,r2,r3 = v4,i.a_ALa[29],5,1
  r1 = i.mb_I_La_I_I(r1,r2,r3)
  if r0 ~= r1 then goto L1005 end
  i.tiles[v9][v2] = P.byte(21)
  i.params[v9][v2] = 2
  i.offsets[v9][v2] = P.byte(18)
  r0,r1 = i.dirty[v9],v2
  goto L1002
  ::L934::
  v10 = bit.tobit(v2 - 1)
  if i.tiles[v1][v10] >= 0 then goto L1005 end
  r0,r1,r2,r3 = v4,i.a_ALa[29],v3,1
  r1 = i.mb_I_La_I_I(r1,r2,r3)
  if r0 ~= r1 then goto L1005 end
  i.tiles[v1][v10] = P.byte(21)
  i.params[v1][v10] = 1
  i.offsets[v1][v10] = P.byte(18)
  r0,r1 = i.dirty[v1],v10
  ::L1002::
  r0[r1] = P.byte(24)
  ::L1005::
  if v4 <= v5 then goto L1219 end
  v4 = 0
  r0 = i.ma_I_I_I_I_I_Z(v0,v1,v2,v0.playerX,v0.playerY,0)
  r1 = r0
  v8 = r1
  if r0 == 1 then goto L1134 end
  if r0 == 2 then goto L1100 end
  if r0 == 4 then goto L1064 end
  goto L1205
  ::L1064::
  if v0.playerY ~= v2 then goto L1096 end
  if v3 == 4 then goto L1096 end
  if bit.tobit(v1 * 24) >= bit.tobit(v0.cameraX + 240) then goto L1096 end
  r0 = 4
  goto L1218
  ::L1096::
  r0 = 0
  goto L1218
  ::L1100::
  if v0.playerY ~= v2 then goto L1130 end
  if v3 == 5 then goto L1130 end
  if bit.tobit(bit.tobit(v1 + 1) * 24) <= v0.cameraX then goto L1130 end
  r0 = 5
  goto L1218
  ::L1130::
  r0 = 1
  goto L1218
  ::L1134::
  if v0.playerX ~= v1 then goto L1188 end
  if v3 == 6 then goto L1188 end
  if v3 == 7 then goto L1188 end
  if bit.tobit(v2 * 24) > bit.tobit(bit.tobit(v0.cameraY + 320) - 80) then goto L1188 end
  if v3 ~= 2 then goto L1182 end
  r0 = 6
  goto L1184
  ::L1182::
  r0 = 7
  ::L1184::
  v3 = r0
  goto L1219
  ::L1188::
  if v0.playerX >= v1 then goto L1200 end
  r0 = 2
  goto L1201
  ::L1200::
  r0 = 3
  ::L1201::
  v3 = r0
  goto L1219
  ::L1205::
  if v0.playerX >= v1 then goto L1217 end
  r0 = 0
  goto L1218
  ::L1217::
  r0 = 1
  ::L1218::
  v3 = r0
  ::L1219::
  i.dirty[v1][v2] = P.byte(24)
  i.params[v1][v2] = bit.bor(bit.band(v3,31),bit.lshift(v4,5))
  ::L1244::
  do return end
end
end
