return function(P)
local i=P.i

-- i.java  13873   e(B)V
function i.chase(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,r0,r1,r2,r3,r4,r5,r6
  v2 = v0.cellX
  v3 = v0.cellY
  v4 = i.params[v2][v3]
  v5 = i.offsets[v2][v3]
  v6 = 0
  v7 = 0
  if bit.band(i.layer[v2][v3],255) ~= 35 then goto L54 end
  r0 = 1
  goto L55
  ::L54::
  r0 = 0
  ::L55::
  v8 = r0
  if v1 ~= 43 then goto L76 end
  if bit.band(v4,3840) == 0 then goto L76 end
  r0 = 1
  goto L77
  ::L76::
  r0 = 0
  ::L77::
  v9 = r0
  if v8 ~= 0 then goto L108 end
  r0 = i.mi_Z_I_I(v0,v2,v3)
  if r0 == 0 then goto L108 end
  i.tiles[v2][v3] = P.byte(-1)
  i.mp_V_I_I(v0,v2,v3)
  do return end
  ::L108::
  v10 = bit.band(v4,7)
  if v5 > 0 then goto L752 end
  if v8 == 0 then goto L148 end
  if v5 > 6 then goto L148 end
  if v5 >= 0 then goto L610 end
  i.offsets[v2][v3] = P.byte(0)
  goto L610
  ::L148::
  i.mq_V_I_I(v2,v3)
  if v9 == 0 then goto L239 end
  v5 = 18
  r0 = i.ma_I_I_I_I_I_Z(v0,v2,v3,v0.playerX,v0.playerY,1)
  v11 = r0
  v4 = bit.bor(bit.band(v4,-8),v11)
  v10 = v11
  v6 = P.neg(i.g_AB[v11])
  v7 = P.neg(i.g_AB[bit.tobit(v11 + 8)])
  if v11 ~= 0 then goto L228 end
  v5 = 0
  r0 = 0
  r1 = r0
  v7 = r1
  v6 = r0
  ::L228::
  v4 = bit.tobit(v4 - 256)
  goto L610
  ::L239::
  if bit.band(v4,16646144) == 0 then goto L390 end
  if bit.band(v4,248) ~= 0 then goto L390 end
  v11 = bit.arshift(bit.band(v4,16646144),17)
  v12 = bit.arshift(bit.band(v4,2130706432),24)
  if v2 ~= v11 then goto L327 end
  if v3 ~= v12 then goto L327 end
  r0 = bit.band(v4,-16646145)
  r1 = r0
  v4 = r1
  if bit.band(r0,-2147483648) ~= 0 then goto L311 end
  r0 = 2
  goto L312
  ::L311::
  r0 = 1
  ::L312::
  v10 = r0
  v4 = bit.bor(bit.band(v4,-8),v10)
  goto L610
  ::L327::
  v5 = 21
  r0 = i.ma_I_I_I_I_I_Z(v0,v2,v3,v11,v12,1)
  v13 = r0
  v4 = bit.bor(bit.band(v4,-8),v13)
  v6 = P.neg(i.g_AB[v13])
  v7 = P.neg(i.g_AB[bit.tobit(v13 + 8)])
  v10 = v13
  if v13 ~= 0 then goto L610 end
  v5 = 0
  goto L604
  ::L390::
  if v10 ~= 0 then goto L471 end
  v5 = 21
  v11 = bit.arshift(bit.band(v4,28672),12)
  v4 = bit.bor(bit.band(v4,-8),v11)
  v10 = v11
  v6 = P.neg(i.g_AB[v11])
  v7 = P.neg(i.g_AB[bit.tobit(v11 + 8)])
  r0 = i.mg_Z_I_I(bit.tobit(v2 + v6),bit.tobit(v3 + v7))
  if r0 ~= 0 then goto L610 end
  r0 = 0
  r1 = r0
  v7 = r1
  v6 = r0
  v5 = 0
  goto L610
  ::L471::
  v5 = 21
  v6 = P.neg(i.g_AB[v10])
  v7 = P.neg(i.g_AB[bit.tobit(v10 + 8)])
  r0 = i.mg_Z_I_I(bit.tobit(v2 + v6),bit.tobit(v3 + v7))
  if r0 ~= 0 then goto L610 end
  r0 = v10
  if r0 == 1 then goto L568 end
  if r0 == 2 then goto L556 end
  if r0 == 3 then goto L580 end
  if r0 == 4 then goto L544 end
  goto L592
  ::L544::
  r0,r1 = bit.band(v4,-28673),8192
  goto L589
  ::L556::
  r0,r1 = bit.band(v4,-28673),16384
  goto L589
  ::L568::
  r0,r1 = bit.band(v4,-28673),12288
  goto L589
  ::L580::
  r0,r1 = bit.band(v4,-28673),4096
  ::L589::
  v4 = bit.bor(r0,r1)
  ::L592::
  v4 = bit.bor(bit.band(v4,-8),0)
  v10 = 0
  ::L604::
  r0 = 0
  r1 = r0
  v7 = r1
  v6 = r0
  ::L610::
  if bit.band(v4,248) ~= 0 then goto L689 end
  i.tiles[v2][v3] = P.byte(-1)
  i.tiles[bit.tobit(v2 + v6)][bit.tobit(v3 + v7)] = P.byte(v1)
  i.dirty[bit.tobit(v2 + v6)][bit.tobit(v3 + v7)] = P.byte(48)
  i.offsets[bit.tobit(v2 + v6)][bit.tobit(v3 + v7)] = P.byte(v5)
  i.params[bit.tobit(v2 + v6)][bit.tobit(v3 + v7)] = v4
  goto L781
  ::L689::
  if bit.band(i.tick,3) ~= 0 then goto L742 end
  v4 = bit.bor(bit.band(v4,-249),bit.tobit(bit.band(v4,248) - 8))
  if v1 ~= 43 then goto L742 end
  if bit.band(v4,248) ~= 0 then goto L742 end
  v4 = bit.bor(bit.band(v4,-3841),3072)
  ::L742::
  r0,r1,r2 = i.offsets[v2],v3,0
  goto L780
  ::L752::
  if v5 >= 0 then goto L765 end
  i.offsets[v2][v3] = P.byte(0)
  ::L765::
  v5 = P.byte(bit.tobit(v5 - 3))
  r0,r1,r2 = i.offsets[v2],v3,v5
  ::L780::
  r0[r1] = P.byte(r2)
  ::L781::
  if bit.band(v4,248) ~= 0 then goto L886 end
  if i.a_ALg[0].f_I < 13 then goto L816 end
  if i.a_ALg[0].f_I <= 16 then goto L886 end
  ::L816::
  r0,r1,r2,r3,r4,r5 = v2,v3,v10,i.offsets[v2][v3],v0.playerX,v0.playerY
  if bit.band(v0.playerFlags,4096) ~= 0 then goto L853 end
  r6 = v0.k_B
  goto L854
  ::L853::
  r6 = 0
  ::L854::
  r0 = i.movingOverlap(r0,r1,r2,r3,r4,r5,r6,v0.moveLeft)
  if r0 == 0 then goto L886 end
  i.hurt(v0,1,48,v10)
  if v9 == 0 then goto L886 end
  v4 = bit.band(v4,-3841)
  ::L886::
  i.params[v2][v3] = v4
  do return end
end
end
