return function(P)
local i=P.i

-- i.java  14159   bV()V
function i.updateFire(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  r0 = bit.arshift(bit.band(i.params[v1][v2],3840),8)
  r1 = r0
  v3 = r1
  if r0 == 0 then goto L76 end
  if v3 < 4 then goto L45 end
  i.tiles[v1][v2] = P.byte(-1)
  goto L820
  ::L45::
  if bit.band(bit.arshift(i.tick,1),1) ~= 0 then goto L820 end
  i.params[v1][v2] = bit.tobit(i.params[v1][v2] + 256)
  goto L820
  ::L76::
  if i.water == nil then goto L117 end
  if i.water[v1][v2] == 0 then goto L117 end
  i.params[v1][v2] = bit.bor(bit.band(i.params[v1][v2],-3841),256)
  goto L820
  ::L117::
  if i.offsets[v1][v2] > 4 then goto L820 end
  v4 = i.params[v1][v2]
  i.dirty[v1][v2] = P.byte(24)
  if bit.band(v4,16) == 0 then goto L158 end
  r0 = 1
  goto L159
  ::L158::
  r0 = 0
  ::L159::
  v5 = r0
  r0 = bit.band(v4,7)
  r1 = r0
  v6 = r1
  if r0 == 0 then goto L673 end
  v7 = 0
  v8 = 0
  v9 = 0
  v10 = 0
  v11 = 0
  v12 = 0
  r0 = v6
  if r0 == 1 then goto L306 end
  if r0 == 2 then goto L266 end
  if r0 == 3 then goto L224 end
  if r0 == 4 then goto L348 end
  goto L387
  ::L224::
  if v5 == 0 then goto L233 end
  r0 = 1
  goto L234
  ::L233::
  r0 = -1
  ::L234::
  v7 = r0
  if v5 == 0 then goto L245 end
  r0 = 2
  goto L246
  ::L245::
  r0 = 4
  ::L246::
  v11 = r0
  if v5 == 0 then goto L257 end
  r0 = 4
  goto L258
  ::L257::
  r0 = 2
  ::L258::
  v12 = r0
  v10 = 1
  goto L387
  ::L266::
  if v5 == 0 then goto L275 end
  r0 = -1
  goto L276
  ::L275::
  r0 = 1
  ::L276::
  v8 = r0
  if v5 == 0 then goto L287 end
  r0 = 1
  goto L288
  ::L287::
  r0 = 3
  ::L288::
  v11 = r0
  if v5 == 0 then goto L299 end
  r0 = 3
  goto L300
  ::L299::
  r0 = 1
  ::L300::
  v12 = r0
  r0 = 1
  goto L385
  ::L306::
  if v5 == 0 then goto L315 end
  r0 = -1
  goto L316
  ::L315::
  r0 = 1
  ::L316::
  v7 = r0
  if v5 == 0 then goto L327 end
  r0 = 4
  goto L328
  ::L327::
  r0 = 2
  ::L328::
  v11 = r0
  if v5 == 0 then goto L339 end
  r0 = 2
  goto L340
  ::L339::
  r0 = 4
  ::L340::
  v12 = r0
  v10 = -1
  goto L387
  ::L348::
  if v5 == 0 then goto L357 end
  r0 = 1
  goto L358
  ::L357::
  r0 = -1
  ::L358::
  v8 = r0
  if v5 == 0 then goto L369 end
  r0 = 3
  goto L370
  ::L369::
  r0 = 1
  ::L370::
  v11 = r0
  if v5 == 0 then goto L381 end
  r0 = 1
  goto L382
  ::L381::
  r0 = 3
  ::L382::
  v12 = r0
  r0 = -1
  ::L385::
  v9 = r0
  ::L387::
  r0 = i.mg_Z_I_I(bit.tobit(v1 + v9),bit.tobit(v2 + v10))
  if r0 == 0 then goto L501 end
  r0 = i.mg_Z_I_I(bit.tobit(v1 + v7),bit.tobit(v2 + v8))
  if r0 == 0 then goto L501 end
  r0 = i.mg_Z_I_I(bit.tobit(bit.tobit(v1 + v7) - v9),bit.tobit(bit.tobit(v2 + v8) - v10))
  if r0 == 0 then goto L501 end
  if i.offsets[v1][v2] > 0 then goto L815 end
  i.params[bit.tobit(v1 + v9)][bit.tobit(v2 + v10)] = v4
  i.tiles[bit.tobit(v1 + v9)][bit.tobit(v2 + v10)] = P.byte(11)
  i.tiles[v1][v2] = P.byte(-1)
  i.offsets[bit.tobit(v1 + v9)][bit.tobit(v2 + v10)] = P.byte(18)
  goto L815
  ::L501::
  r0 = i.mg_Z_I_I(bit.tobit(v1 + v7),bit.tobit(v2 + v8))
  if r0 == 0 then goto L577 end
  i.params[bit.tobit(v1 + v7)][bit.tobit(v2 + v8)] = bit.bor(bit.band(v4,-8),v11)
  i.tiles[bit.tobit(v1 + v7)][bit.tobit(v2 + v8)] = P.byte(11)
  i.tiles[v1][v2] = P.byte(-1)
  i.offsets[bit.tobit(v1 + v7)][bit.tobit(v2 + v8)] = P.byte(18)
  goto L815
  ::L577::
  r0 = i.mg_Z_I_I(bit.tobit(v1 + v9),bit.tobit(v2 + v10))
  if r0 == 0 then goto L657 end
  if i.offsets[v1][v2] > 0 then goto L815 end
  i.params[bit.tobit(v1 + v9)][bit.tobit(v2 + v10)] = v4
  i.tiles[bit.tobit(v1 + v9)][bit.tobit(v2 + v10)] = P.byte(11)
  i.tiles[v1][v2] = P.byte(-1)
  i.offsets[bit.tobit(v1 + v9)][bit.tobit(v2 + v10)] = P.byte(18)
  goto L815
  ::L657::
  r0,r1,r2,r3 = i.params[v1],v2,bit.band(v4,-8),v12
  goto L813
  ::L673::
  if i.tiles[bit.tobit(v1 - 1)][v2] < 0 then goto L710 end
  r0,r1,r2 = i.params[v1],v2,bit.band(v4,-8)
  if v5 == 0 then goto L705 end
  r3 = 1
  goto L706
  ::L705::
  r3 = 3
  ::L706::
  r2 = bit.bor(r2,r3)
  goto L744
  ::L710::
  if i.tiles[v1][bit.tobit(v2 + 1)] < 0 then goto L745 end
  r0,r1,r2 = i.params[v1],v2,bit.band(v4,-8)
  if v5 == 0 then goto L742 end
  r3 = 2
  goto L743
  ::L742::
  r3 = 4
  ::L743::
  r2 = bit.bor(r2,r3)
  ::L744::
  r0[r1] = r2
  ::L745::
  if i.tiles[bit.tobit(v1 + 1)][v2] < 0 then goto L780 end
  r0,r1,r2 = i.params[v1],v2,bit.band(v4,-8)
  if v5 == 0 then goto L777 end
  r3 = 3
  goto L778
  ::L777::
  r3 = 1
  ::L778::
  r0[r1] = bit.bor(r2,r3)
  ::L780::
  if i.tiles[v1][bit.tobit(v2 + 1)] < 0 then goto L815 end
  r0,r1,r2 = i.params[v1],v2,bit.band(v4,-8)
  if v5 == 0 then goto L812 end
  r3 = 4
  goto L813
  ::L812::
  r3 = 2
  ::L813::
  r0[r1] = bit.bor(r2,r3)
  ::L815::
  i.mq_V_I_I(v1,v2)
  ::L820::
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L837 end
  i.hurt(v0,1,64,0)
  ::L837::
  if i.offsets[v1][v2] <= 0 then goto L859 end
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 5)))
  ::L859::
  do return end
end
end
