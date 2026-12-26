local cfg=require("core.config")
return function(P)
local i=P.i

-- i.java  15098   ch()V
function i.updateGravity(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,r0,r1
  v1 = v0.cellX
  v2 = v0.cellY
  v3 = i.offsets[v1][v2]
  v4 = i.params[v1][v2]
  v5 = i.tiles[v1][v2]
  if i.water == nil then goto L56 end
  if i.water[v1][v2] == 0 then goto L56 end
  r0 = 1
  goto L57
  ::L56::
  r0 = 0
  ::L57::
  v10 = r0
  v11 = bit.band(v4,7)
  if v10 == 0 then goto L94 end
  if i.water[v1][v2] == 3 then goto L94 end
  v6 = -1
  v7 = 1
  r0 = bit.tobit(v2 - 1)
  goto L103
  ::L94::
  v6 = 1
  v7 = 3
  r0 = bit.tobit(v2 + 1)
  ::L103::
  v8 = r0
  if bit.band(v0.playerFlags,4096) ~= 0 then goto L123 end
  r0 = v0.k_B
  goto L124
  ::L123::
  r0 = 0
  ::L124::
  v12 = r0
  r0 = i.movingOverlap(v1,v2,v11,v3,v0.playerX,v0.playerY,v12,v0.moveLeft)
  v13 = r0
  if v5 ~= 1 then goto L168 end
  if v13 == 0 then goto L168 end
  i.takeGem(v0,v1,v2)
  do return end
  ::L168::
  if bit.band(i.layer[v1][v2],255) ~= 35 then goto L188 end
  r0 = 1
  goto L189
  ::L188::
  r0 = 0
  ::L189::
  v14 = r0
  r0 = i.tiles[v1][v8]
  r1 = r0
  v15 = r1
  if r0 ~= 9 then goto L410 end
  if v3 > 0 then goto L410 end
  v16 = P.byte(bit.band(i.layer[v1][v8],255))
  r0 = bit.arshift(bit.band(i.params[v1][v8],264241152),22)
  r1 = r0
  v17 = r1
  if r0 ~= 34 then goto L252 end
  goto L410
  ::L252::
  if v17 ~= 33 then goto L316 end
  if v16 ~= -1 then goto L275 end
  i.layer[v1][v8] = 32
  ::L275::
  v0.playerX = v1
  v0.playerY = v8
  i.tiles[v1][v8] = P.byte(-1)
  v0.moveLeft = 0
  v0.freezeTicks = 0
  i.hurt(v0,cfg.crushDamage,48,0)
  goto L410
  ::L316::
  if i.tiles[v1][v8] == 19 then goto L394 end
  if i.tiles[v1][v8] == 43 then goto L394 end
  if i.tiles[v1][v8] == 45 then goto L394 end
  if i.tiles[v1][v8] == 46 then goto L394 end
  if i.tiles[v1][v8] == 49 then goto L394 end
  if i.tiles[v1][v8] ~= 11 then goto L410 end
  ::L394::
  i.tiles[v1][v8] = P.byte(-1)
  i.mp_V_I_I(v0,v1,v8)
  ::L410::
  if v3 > 0 then goto L1285 end
  if v14 ~= 0 then goto L1285 end
  if v11 ~= v7 then goto L562 end
  r0 = i.md_Z_I_I(v0,v1,v8)
  if r0 == 0 then goto L562 end
  r0 = i.mf_Z_I_I(v1,v8)
  if r0 == 0 then goto L562 end
  if v5 == 0 then goto L457 end
  if v5 ~= 9 then goto L473 end
  ::L457::
  if v6 <= 0 then goto L473 end
  i.hurt(v0,cfg.crushDamage,48,0)
  goto L545
  ::L473::
  if v5 ~= 1 then goto L530 end
  i.params[v1][v8] = bit.bor(bit.band(v4,-8),3)
  i.offsets[v1][v8] = P.byte(18)
  i.tiles[v1][v8] = P.byte(1)
  i.tiles[v1][v2] = P.byte(-1)
  i.mb_V_I_I(v0,v1,v2)
  goto L545
  ::L530::
  if v5 ~= 8 then goto L545 end
  v4 = bit.band(v4,-4063233)
  ::L545::
  i.params[v1][v2] = bit.bor(bit.band(v4,-8),0)
  goto L2026
  ::L562::
  r0 = i.mf_Z_I_I(v1,v8)
  if r0 ~= 0 then goto L584 end
  if i.tiles[v1][v8] ~= 21 then goto L796 end
  ::L584::
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L600 end
  if v0.freezeTicks <= 0 then goto L796 end
  ::L600::
  r0 = i.md_Z_I_I(v0,v1,v8)
  if r0 ~= 0 then goto L630 end
  r0 = i.overlap(i.do_I,i.dp_I,i.dq_I,bit.tobit(i.dr_I - 1))
  if r0 == 0 then goto L656 end
  ::L630::
  if v0.freezeTicks > 0 then goto L656 end
  if v0.aW_I ~= 0 then goto L656 end
  if v5 == 0 then goto L796 end
  if v11 ~= v7 then goto L796 end
  ::L656::
  if v6 > 0 then goto L678 end
  if i.water == nil then goto L765 end
  if i.water[v1][v8] == 0 then goto L765 end
  ::L678::
  r0 = bit.tobit(v4 + 131072)
  r1 = r0
  v4 = r1
  v4 = bit.bor(bit.band(r0,-8),v7)
  i.params[v1][v8] = bit.bor(v4,-2147483648)
  i.offsets[v1][v8] = P.byte(18)
  i.tiles[v1][v8] = P.byte(v5)
  i.tiles[v1][v2] = P.byte(-1)
  i.mq_V_I_I(v1,v2)
  i.dirty[v1][bit.tobit(v2 + bit.tobit(2 * v6))] = P.byte(24)
  i.mb_V_I_I(v0,v1,v2)
  goto L2026
  ::L765::
  v4 = bit.bor(bit.band(v4,-4063240),0)
  i.params[v1][v2] = v4
  i.offsets[v1][v8] = P.byte(0)
  goto L2026
  ::L796::
  r0 = i.mj_Z_I_I(v1,v8)
  if r0 == 0 then goto L1193 end
  if v6 >= 0 then goto L910 end
  if i.water == nil then goto L827 end
  if i.water[v1][v8] ~= 0 then goto L910 end
  ::L827::
  if i.tiles[v1][bit.tobit(v2 + 1)] >= 0 then goto L910 end
  i.params[v1][bit.tobit(v2 + 1)] = bit.bor(bit.band(v4,-8),3)
  i.params[v1][bit.tobit(v2 + 1)] = bit.bor(i.params[v1][bit.tobit(v2 + 1)],-2147483648)
  i.tiles[v1][bit.tobit(v2 + 1)] = P.byte(v5)
  i.offsets[v1][bit.tobit(v2 + 1)] = P.byte(18)
  i.tiles[v1][v2] = P.byte(-1)
  goto L2026
  ::L910::
  if i.offsets[v1][v8] > 0 then goto L2026 end
  r0 = bit.arshift(bit.band(v4,4063232),17)
  r1 = r0
  v16 = r1
  if r0 < 2 then goto L1006 end
  if v5 ~= 8 then goto L967 end
  i.tiles[v1][v2] = P.byte(54)
  i.params[v1][v2] = 0
  i.mq_V_I_I(v1,v2)
  do return end
  ::L967::
  if i.tiles[v1][v8] ~= 8 then goto L1006 end
  i.tiles[v1][v8] = P.byte(54)
  i.params[v1][v8] = 0
  i.mq_V_I_I(v1,v8)
  do return end
  ::L1006::
  v4 = bit.band(v4,-4063233)
  r0 = i.mf_Z_I_I(bit.tobit(v1 - 1),v2)
  if r0 == 0 then goto L1094 end
  r0 = i.mf_Z_I_I(bit.tobit(v1 - 1),v8)
  if r0 == 0 then goto L1094 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 - 1),v2)
  if r0 ~= 0 then goto L1094 end
  i.offsets[v1][v2] = P.byte(P.byte(bit.tobit(bit.arshift(bit.band(v4,28672),12) + 1)))
  i.dirty[v1][v2] = P.byte(24)
  r0 = bit.bor(bit.band(v4,-8),4)
  r1 = r0
  v4 = r1
  r0,r1 = bit.band(r0,-3073),2048
  goto L1171
  ::L1094::
  r0 = i.mf_Z_I_I(bit.tobit(v1 + 1),v2)
  if r0 == 0 then goto L1181 end
  r0 = i.mf_Z_I_I(bit.tobit(v1 + 1),v8)
  if r0 == 0 then goto L1181 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + 1),v2)
  if r0 ~= 0 then goto L1181 end
  i.offsets[v1][v2] = P.byte(P.byte(bit.tobit(bit.arshift(bit.band(v4,28672),12) + 1)))
  i.dirty[v1][v2] = P.byte(24)
  r0 = bit.bor(bit.band(v4,-8),2)
  r1 = r0
  v4 = r1
  r0,r1 = bit.band(r0,-3073),1024
  ::L1171::
  r0 = bit.bor(r0,r1)
  r1 = r0
  v4 = r1
  v4 = bit.bor(r0,512)
  ::L1181::
  i.params[v1][v2] = v4
  goto L2026
  ::L1193::
  if v5 ~= 8 then goto L1250 end
  r0 = bit.arshift(bit.band(v4,4063232),17)
  r1 = r0
  v16 = r1
  if r0 < 2 then goto L1239 end
  i.tiles[v1][v2] = P.byte(54)
  i.params[v1][v2] = 0
  i.mq_V_I_I(v1,v2)
  do return end
  ::L1239::
  v4 = bit.band(v4,-4063233)
  goto L2026
  ::L1250::
  r0 = bit.bor(bit.band(v4,-3073),0)
  r1 = r0
  v4 = r1
  r0 = bit.band(r0,-4063233)
  r1 = r0
  v4 = r1
  v4 = bit.band(r0,-8)
  i.params[v1][v2] = v4
  goto L2026
  ::L1285::
  if v14 ~= 0 then goto L2026 end
  if bit.band(v4,512) ~= 0 then goto L1611 end
  if v11 ~= 3 then goto L1327 end
  if bit.band(i.layer[v1][v2],255) ~= 6 then goto L1327 end
  if v3 <= 12 then goto L1336 end
  ::L1327::
  v3 = P.byte(bit.tobit(v3 - cfg.step))
  goto L1354
  ::L1336::
  v3 = P.byte(bit.tobit(v3 - bit.band(i.tick,1)))
  i.dirty[v1][v2] = P.byte(24)
  ::L1354::
  if v3 == 0 then goto L1364 end
  if v3 ~= 12 then goto L1591 end
  ::L1364::
  r0 = bit.band(v4,3072)
  if r0 == 1024 then goto L1409 end
  if r0 == 2048 then goto L1396 end
  goto L1425
  ::L1396::
  r0,r1 = bit.band(v4,-57),bit.tobit(v4 - 8)
  goto L1419
  ::L1409::
  r0,r1 = bit.band(v4,-57),bit.tobit(v4 + 8)
  ::L1419::
  v4 = bit.bor(r0,bit.band(r1,56))
  ::L1425::
  if v3 ~= 0 then goto L1591 end
  if bit.band(i.layer[v1][v2],255) ~= 6 then goto L1453 end
  v4 = bit.band(v4,-449)
  ::L1453::
  if v11 ~= v7 then goto L1591 end
  if v5 == 0 then goto L1472 end
  if v5 ~= 9 then goto L1563 end
  ::L1472::
  if v6 <= 0 then goto L1563 end
  r0 = i.mf_Z_I_I(v1,bit.tobit(v2 + 1))
  if r0 ~= 0 then goto L1563 end
  i.mt_V_I(200)
  i.playSound(v0,14)
  v0.bj_I = 10
  if v5 ~= 9 then goto L1539 end
  if v0.freezeTicks <= 0 then goto L1539 end
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L1539 end
  i.hurt(v0,1,0,0)
  i.mB_V(v0)
  ::L1539::
  r0 = i.mj_Z_I_I(v1,bit.tobit(v2 + 1))
  r1 = r0
  v16 = r1
  if r0 ~= 0 then goto L1563 end
  v4 = bit.bor(bit.band(v4,-449),64)
  ::L1563::
  i.dirty[v1][v2] = P.byte(30)
  r0 = i.md_Z_I_I(v0,v1,v8)
  if r0 ~= 0 then goto L1591 end
  v4 = bit.bor(bit.band(v4,-8),0)
  ::L1591::
  i.offsets[v1][v2] = P.byte(v3)
  i.params[v1][v2] = v4
  goto L2026
  ::L1611::
  v16 = 0
  v17 = 0
  if v11 ~= 4 then goto L1627 end
  r0 = -1
  goto L1634
  ::L1627::
  if v11 ~= 2 then goto L1636 end
  r0 = 1
  ::L1634::
  v16 = r0
  ::L1636::
  r0 = i.mf_Z_I_I(v1,v8)
  if r0 == 0 then goto L1712 end
  r0 = i.md_Z_I_I(v0,v1,v8)
  if r0 ~= 0 then goto L1712 end
  r0 = P.byte(bit.tobit(v3 - cfg.step))
  r1 = r0
  v3 = r1
  if r0 > 0 then goto L1683 end
  v3 = 0
  r0 = bit.band(v4,-513)
  r1 = r0
  v4 = r1
  v4 = bit.bor(bit.band(r0,-8),0)
  ::L1683::
  i.offsets[v1][v2] = P.byte(v3)
  i.params[v1][v2] = v4
  i.dirty[v1][v2] = P.byte(24)
  goto L2026
  ::L1712::
  r0 = i.mf_Z_I_I(bit.tobit(v1 + v16),v2)
  if r0 == 0 then goto L1966 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + v16),v2)
  if r0 ~= 0 then goto L1966 end
  r0 = i.mf_Z_I_I(bit.tobit(v1 + v16),v8)
  if r0 == 0 then goto L1966 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + v16),v8)
  if r0 ~= 0 then goto L1966 end
  if bit.band(i.params[v1][v8],512) ~= 0 then goto L1966 end
  if v3 >= 6 then goto L1789 end
  if bit.band(i.tick,3) ~= 0 then goto L1794 end
  ::L1789::
  v3 = P.byte(bit.tobit(v3 + 1))
  ::L1794::
  if v3 < 12 then goto L1937 end
  v4 = bit.band(v4,-513)
  if v16 == 0 then goto L1856 end
  v3 = 6
  i.tiles[v1][v2] = P.byte(-1)
  r0 = i.mf_Z_I_I(bit.tobit(v1 + v16),v8)
  if r0 == 0 then goto L1867 end
  v3 = 12
  v4 = bit.bor(bit.band(v4,-8),v7)
  v17 = v6
  goto L1867
  ::L1856::
  v4 = bit.bor(bit.band(v4,-8),0)
  v3 = 0
  ::L1867::
  i.params[bit.tobit(v1 + v16)][bit.tobit(v2 + v17)] = bit.bor(v4,-2147483648)
  i.offsets[bit.tobit(v1 + v16)][bit.tobit(v2 + v17)] = P.byte(v3)
  i.tiles[bit.tobit(v1 + v16)][bit.tobit(v2 + v17)] = P.byte(v5)
  i.mq_V_I_I(v1,v2)
  i.dirty[v1][bit.tobit(v2 + bit.tobit(2 * v6))] = P.byte(24)
  goto L2026
  ::L1937::
  i.offsets[v1][v2] = P.byte(v3)
  i.params[v1][v2] = v4
  i.dirty[v1][v2] = P.byte(24)
  goto L2026
  ::L1966::
  r0 = P.byte(bit.tobit(v3 - cfg.step))
  r1 = r0
  v3 = r1
  if r0 > 0 then goto L1994 end
  v3 = 0
  r0 = bit.band(v4,-513)
  r1 = r0
  v4 = r1
  v4 = bit.bor(bit.band(r0,-8),0)
  ::L1994::
  i.offsets[v1][v2] = P.byte(v3)
  i.params[v1][v2] = v4
  i.dirty[v1][v2] = P.byte(24)
  i.mc_V_I_I(v0,v1,v2)
  ::L2026::
  v16 = bit.band(v4,536870912)
  v17 = i.offsets[v1][v2]
  v18 = bit.band(v4,1073741824)
  v19 = 0
  if v16 ~= 0 then goto L2064 end
  if v17 ~= 0 then goto L2074 end
  ::L2064::
  if v18 ~= 0 then goto L2080 end
  if v10 == 0 then goto L2080 end
  ::L2074::
  i.mb_V_I_I(v0,v1,v2)
  ::L2080::
  if v16 == 0 then goto L2090 end
  if v17 == 0 then goto L2100 end
  ::L2090::
  if v18 == 0 then goto L2106 end
  if v10 ~= 0 then goto L2106 end
  ::L2100::
  i.mc_V_I_I(v0,v1,v2)
  ::L2106::
  if bit.band(v4,512) == 0 then goto L2119 end
  r0 = 1
  goto L2236
  ::L2119::
  if v17 ~= 0 then goto L2129 end
  if v16 == 0 then goto L2133 end
  ::L2129::
  r0 = 2
  goto L2236
  ::L2133::
  if v10 == 0 then goto L2142 end
  r0 = 3
  goto L2236
  ::L2142::
  if i.layer[v1][v2] <= -1 then goto L2169 end
  if i.layer[v1][v2] >= 38 then goto L2169 end
  r0 = 4
  goto L2236
  ::L2169::
  r0 = i.mf_Z_I_I(bit.tobit(v1 - 1),v2)
  if r0 ~= 0 then goto L2189 end
  r0 = i.mf_Z_I_I(bit.tobit(v1 + 1),v2)
  if r0 == 0 then goto L2235 end
  ::L2189::
  r0 = i.mj_Z_I_I(v1,bit.tobit(v2 + 1))
  if r0 == 0 then goto L2235 end
  if bit.band(i.params[v1][bit.tobit(v2 + 1)],7) ~= 0 then goto L2235 end
  if v1 == v0.bg_I then goto L2235 end
  if v2 == v0.bh_I then goto L2235 end
  r0 = 6
  goto L2236
  ::L2235::
  r0 = 0
  ::L2236::
  v19 = r0
  r0 = bit.band(v4,-536870913)
  if v17 == 0 then goto L2255 end
  r1 = 536870912
  goto L2256
  ::L2255::
  r1 = 0
  ::L2256::
  r0 = bit.bor(r0,r1)
  r1 = r0
  v4 = r1
  r0 = bit.band(r0,-1073741825)
  if v10 == 0 then goto L2275 end
  r1 = 1073741824
  goto L2276
  ::L2275::
  r1 = 0
  ::L2276::
  r0 = bit.bor(r0,r1)
  r1 = r0
  v4 = r1
  r0 = bit.band(r0,2147483647)
  if v19 == 0 then goto L2295 end
  r1 = -2147483648
  goto L2296
  ::L2295::
  r1 = 0
  ::L2296::
  v4 = bit.bor(r0,r1)
  i.params[v1][v2] = v4
  r0 = bit.tobit(bit.arshift(bit.band(i.params[v1][v2],448),6) - 1)
  r1 = r0
  v20 = r1
  if r0 < 0 then goto L2369 end
  if v20 >= 5 then goto L2369 end
  i.params[v1][v2] = bit.bor(bit.band(i.params[v1][v2],-449),bit.band(bit.tobit(i.params[v1][v2] + 64),448))
  ::L2369::
  do return end
end
end
