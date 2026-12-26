return function(P)
local i=P.i

-- i.java  14455   bY()V
function i.mbY_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  v3 = bit.band(i.params[v1][v2],7)
  if bit.band(i.params[v1][v2],8) == 0 then goto L155 end
  r0 = v3
  if r0 == 2 then goto L65 end
  if r0 == 4 then goto L60 end
  goto L70
  ::L60::
  r0 = 12
  goto L72
  ::L65::
  r0 = 13
  goto L72
  ::L70::
  r0 = 14
  ::L72::
  v4 = r0
  r0,r1,r2 = i.offsets[v1][v2],i.a_ALa[29],v4
  r1 = i.ma_I_La_I(r1,r2)
  if r0 >= r1 then goto L117 end
  if bit.band(i.layer[v0.cellX][v0.cellY],255) ~= 35 then goto L133 end
  ::L117::
  i.tiles[v1][v2] = P.byte(-1)
  i.mq_V_I_I(v1,v2)
  goto L145
  ::L133::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] + 1)))
  ::L145::
  i.dirty[v1][v2] = P.byte(24)
  do return end
  ::L155::
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 ~= 0 then goto L202 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + i.g_AB[v3]),bit.tobit(v2 + i.g_AB[bit.tobit(8 + v3)]))
  if r0 == 0 then goto L210 end
  if i.offsets[v1][v2] > v0.moveLeft then goto L210 end
  ::L202::
  i.hurt(v0,1,48,0)
  ::L210::
  if i.offsets[v1][v2] > 0 then goto L621 end
  v4 = bit.tobit(v1 - i.g_AB[v3])
  v5 = bit.tobit(v2 - i.g_AB[bit.tobit(v3 + 8)])
  v6 = 24
  if v3 ~= 4 then goto L254 end
  v6 = 12
  ::L254::
  if i.tiles[v4][v5] >= 0 then goto L314 end
  i.tiles[v4][v5] = P.byte(21)
  i.params[v4][v5] = i.params[v1][v2]
  i.offsets[v4][v5] = P.byte(v6)
  r0,r1,r2 = i.tiles[v1],v2,-1
  goto L607
  ::L314::
  if i.tiles[v4][v5] ~= 21 then goto L476 end
  v7 = bit.band(i.params[v4][v5],7)
  v8 = bit.tobit(v4 - i.g_AB[v7])
  v9 = bit.tobit(v5 - i.g_AB[bit.tobit(v7 + 8)])
  i.tiles[v1][v2] = P.byte(-1)
  i.mq_V_I_I(v1,v2)
  v10 = i.params[v1][v2]
  if i.tiles[v8][v9] >= 0 then goto L441 end
  i.tiles[v8][v9] = P.byte(21)
  i.params[v8][v9] = i.params[v4][v5]
  i.offsets[v8][v9] = P.byte(18)
  ::L441::
  i.tiles[v4][v5] = P.byte(21)
  i.params[v4][v5] = v10
  r0,r1,r2 = i.offsets[v4],v5,18
  goto L607
  ::L476::
  r0 = i.tiles[v4][v5]
  if r0 == 10 then goto L565 end
  if r0 == 19 then goto L544 end
  if r0 == 30 then goto L565 end
  if r0 == 43 then goto L544 end
  if r0 == 45 then goto L544 end
  if r0 == 46 then goto L544 end
  goto L588
  ::L544::
  i.tiles[v4][v5] = P.byte(-1)
  i.mp_V_I_I(v0,v4,v5)
  goto L588
  ::L565::
  if i.params[v4][v5] >= 1 then goto L588 end
  i.params[v4][v5] = 1
  ::L588::
  r0,r1 = i.params[v1],v2
  r2,r3 = r0,r1
  r0[r1] = bit.bor(r2[r3],8)
  r0,r1,r2 = i.offsets[v1],v2,0
  ::L607::
  r0[r1] = P.byte(r2)
  r0,r1,r2 = i.dirty[v4],v5,48
  goto L633
  ::L621::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r2 = P.byte(bit.tobit(r2[r3] - 12))
  ::L633::
  r0[r1] = P.byte(r2)
  do return end
end

-- i.java  14558   p(II)V
function i.mp_V_I_I(v0,v1,v2)
  i.layer[v1][v2] = bit.bor(bit.band(i.layer[v1][v2],268435455),268435456)
  i.mbS_V(v0)
  do return end
end

-- i.java  14563   bZ()V
function i.movingTrap(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2
  v1 = v0.cellX
  v2 = v0.cellY
  r0 = i.params[v1][v2]
  r1 = r0
  v3 = r1
  v4 = bit.arshift(bit.band(r0,65280),8)
  if bit.band(v3,8) == 0 then goto L39 end
  r0 = 4
  goto L40
  ::L39::
  r0 = 2
  ::L40::
  v5 = r0
  if v4 < 20 then goto L198 end
  r0 = i.mg_Z_I_I(v1,bit.tobit(v2 + 1))
  if r0 ~= 0 then goto L179 end
  if v5 ~= 4 then goto L119 end
  if i.tiles[bit.tobit(v1 - 1)][v2] < 0 then goto L179 end
  if i.tiles[bit.tobit(v1 - 1)][v2] == 16 then goto L179 end
  if i.tiles[bit.tobit(v1 - 1)][v2] == 19 then goto L179 end
  if i.tiles[bit.tobit(v1 - 1)][v2] == 43 then goto L179 end
  ::L119::
  if v5 ~= 2 then goto L500 end
  if i.tiles[bit.tobit(v1 + 1)][v2] < 0 then goto L179 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 16 then goto L179 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 19 then goto L179 end
  if i.tiles[bit.tobit(v1 + 1)][v2] ~= 43 then goto L500 end
  ::L179::
  i.params[v1][v2] = bit.bor(bit.band(v3,-65281),4864)
  goto L500
  ::L198::
  if v4 <= 0 then goto L234 end
  i.params[v1][v2] = bit.bor(bit.band(v3,-65281),bit.lshift(bit.tobit(v4 - 1),8))
  r0,r1,r2 = i.dirty[v1],v2,24
  goto L499
  ::L234::
  r0 = i.offsets[v1][v2]
  r1 = r0
  v6 = r1
  if r0 > 0 then goto L487 end
  v7 = v1
  v8 = v2
  r0 = i.mg_Z_I_I(v1,bit.tobit(v2 + 1))
  if r0 == 0 then goto L274 end
  v8 = bit.tobit(v2 + 1)
  v5 = 3
  goto L419
  ::L274::
  if v5 ~= 4 then goto L346 end
  r0 = i.mg_Z_I_I(bit.tobit(v1 - 1),v2)
  if r0 == 0 then goto L298 end
  v7 = bit.tobit(v1 - 1)
  goto L419
  ::L298::
  v5 = 0
  if i.tiles[bit.tobit(v1 - 1)][v2] == 16 then goto L419 end
  if i.tiles[bit.tobit(v1 - 1)][v2] == 19 then goto L419 end
  if i.tiles[bit.tobit(v1 - 1)][v2] == 43 then goto L419 end
  goto L409
  ::L346::
  r0 = i.mg_Z_I_I(bit.tobit(v1 + 1),v2)
  if r0 == 0 then goto L364 end
  v7 = bit.tobit(v1 + 1)
  goto L419
  ::L364::
  v5 = 0
  if i.tiles[bit.tobit(v1 + 1)][v2] == 16 then goto L419 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 19 then goto L419 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 43 then goto L419 end
  ::L409::
  v3 = bit.bor(bit.band(v3,-65281),5120)
  ::L419::
  if v7 ~= v1 then goto L431 end
  if v8 == v2 then goto L468 end
  ::L431::
  i.tiles[v7][v8] = P.byte(14)
  i.mq_V_I_I(v7,v8)
  i.tiles[v1][v2] = P.byte(-1)
  i.offsets[v7][v8] = P.byte(18)
  ::L468::
  i.params[v7][v8] = bit.bor(bit.band(v3,-8),v5)
  goto L500
  ::L487::
  r0,r1,r2 = i.offsets[v1],v2,P.byte(bit.tobit(v6 - 6))
  ::L499::
  r0[r1] = P.byte(r2)
  ::L500::
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L518 end
  i.hurt(v0,1,48,v5)
  ::L518::
  do return end
end
end
