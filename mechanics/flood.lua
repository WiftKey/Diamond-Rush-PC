return function(P)
local i=P.i

-- i.java  16468   h(B)V
function i.mh_V_B(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,r0,r1,r2,r3,r4,r5,r6,r7,r8
  r0 = i.readFluid(v1,31,6)
  v2 = r0
  r0 = i.readFluid(v1,37,6)
  v3 = r0
  r0 = i.readFluid(v1,43,2)
  v4 = P.byte(r0)
  r0 = i.ma_I_I_B_B_B(i.water[v2][v3],v4,7,2)
  v5 = P.byte(r0)
  r0 = i.readFluid(v1,45,2)
  v6 = P.byte(r0)
  r0 = i.readFluid(v1,28,3)
  r0 = P.byte(r0)
  r1 = r0
  v7 = r1
  if r0 ~= 7 then goto L76 end
  r0 = 1
  goto L77
  ::L76::
  r0 = 0
  ::L77::
  v8 = r0
  v9 = 0
  if v6 <= 1 then goto L91 end
  v6 = -1
  ::L91::
  if v5 ~= 0 then goto L294 end
  v10 = P.byte(bit.tobit(v4 + 1))
  v11 = v3
  if v4 ~= 2 then goto L120 end
  v10 = 0
  v11 = bit.tobit(v3 + 1)
  ::L120::
  r0 = i.ma_I_I_B_B_B(i.water[v2][v11],v10,3,4)
  if r0 ~= 7 then goto L294 end
  v0.dt_I = 1
  if v8 == 0 then goto L165 end
  i.mf_V_B(v1)
  v0.x_B = 3
  v0.am_Z = 1
  do return end
  ::L165::
  r0 = bit.tobit(v10 - 1)
  r1 = r0
  v12 = r1
  if r0 >= 0 then goto L178 end
  v12 = 2
  ::L178::
  v0.dB_I = 0
  r0 = i.ma_I_I_B_B_B(i.water[v2][v11],v10,0,3)
  v13 = P.byte(r0)
  r0 = i.readFluid(v1,54,3)
  v14 = P.byte(r0)
  i.writeFluid(v0,v13,v14,54,3)
  i.writeFluid(v0,v13,2,28,3)
  i.writeFluid(v0,v13,0,47,2)
  i.writeFluid(v0,v13,P.byte(v12),26,2)
  i.writeFluid(v0,v13,P.byte(v2),14,6)
  i.writeFluid(v0,v13,P.byte(v11),20,6)
  i.writeFluid(v0,v13,0,57,1)
  i.mf_V_B(v1)
  do return end
  ::L294::
  if v4 ~= 2 then goto L714 end
  if v5 ~= 0 then goto L714 end
  if P.byte(bit.tobit(i.tiles[v2][bit.tobit(v3 + 1)] - 80)) >= 0 then goto L377 end
  if i.tiles[v2][bit.tobit(v3 + 1)] == 10 then goto L377 end
  if i.tiles[v2][bit.tobit(v3 + 1)] == 37 then goto L377 end
  if i.tiles[v2][bit.tobit(v3 + 1)] == 34 then goto L377 end
  if i.tiles[v2][bit.tobit(v3 + 1)] ~= 35 then goto L697 end
  ::L377::
  if v6 ~= 0 then goto L546 end
  if v8 == 0 then goto L397 end
  i.mc_V_I_I_B(v2,v3,v4)
  goto L409
  ::L397::
  i.ma_V_I_I_B_B_B_B(v0,v2,v3,v4,15,3,4)
  ::L409::
  r0 = i.ma_B_B_I_I_B_B_B_Z(v0,v1,v2,v3,v6,v4,1,v8)
  r1 = r0
  v9 = r1
  if r0 >= 0 then goto L441 end
  r0,r1,r2,r3,r4,r5,r6 = v0,v1,v2,v3,v6,v4,-1
  goto L556
  ::L441::
  if P.byte(bit.tobit(i.tiles[bit.tobit(v2 + -1)][v3] - 80)) >= 0 then goto L563 end
  if i.tiles[bit.tobit(v2 + -1)][v3] == 10 then goto L563 end
  if i.tiles[bit.tobit(v2 + -1)][v3] == 37 then goto L563 end
  if i.tiles[bit.tobit(v2 + -1)][v3] == 34 then goto L563 end
  if i.tiles[bit.tobit(v2 + -1)][v3] == 35 then goto L563 end
  r0,r1,r2 = v0,bit.tobit(v2 - 1),v3
  if v8 == 0 then goto L528 end
  r3 = 7
  goto L529
  ::L528::
  r3 = 5
  ::L529::
  r4,r5,r6,r7,r8 = -1,2,v1,54,3
  r6 = i.readFluid(r6,r7,r8)
  r0 = i.ma_B_I_I_B_B_B_B(r0,r1,r2,r3,r4,r5,P.byte(r6))
  goto L563
  ::L546::
  r0,r1,r2,r3,r4,r5,r6 = v0,v1,v2,v3,v6,v4,v6
  ::L556::
  r0 = i.ma_B_B_I_I_B_B_B_Z(r0,r1,r2,r3,r4,r5,r6,v8)
  v9 = r0
  ::L563::
  if v9 ~= -2 then goto L685 end
  v10 = i.params[v2][bit.tobit(v3 + 1)]
  r0 = i.md_Z_I(v0,v10)
  if r0 == 0 then goto L668 end
  r0 = i.ma_Z_I_I_I(v2,v3,v6)
  if r0 == 0 then goto L668 end
  v0.dt_I = 0
  v0.dB_I = 0
  i.writeFluid(v0,v1,2,28,3)
  r0,r1,r2,r3,r4 = v0,v1,v10,0,6
  r2 = i.ma_B_I_B_B(r2,r3,r4)
  i.writeFluid(r0,r1,r2,0,7)
  i.writeFluid(v0,v1,2,26,2)
  i.writeFluid(v0,v1,P.byte(v2),14,6)
  r0,r1,r2,r3,r4 = v0,v1,P.byte(bit.tobit(v3 + 1)),20,6
  goto L674
  ::L668::
  r0,r1,r2,r3,r4 = v0,v1,3,28,3
  ::L674::
  i.writeFluid(r0,r1,r2,r3,r4)
  v2 = bit.tobit(v2 + v6)
  goto L714
  ::L685::
  v6 = v9
  v2 = bit.tobit(v2 + v6)
  goto L714
  ::L697::
  if v6 == 0 then goto L714 end
  v6 = 0
  i.writeFluid(v0,v1,0,45,2)
  ::L714::
  if v9 == -2 then goto L770 end
  r0 = v6
  if r0 == -1 then goto L760 end
  if r0 == 0 then goto L748 end
  if r0 == 1 then goto L760 end
  goto L770
  ::L748::
  i.ma_V_B_I_I_B_Z(v0,v1,v2,v3,v4,v8)
  do return end
  ::L760::
  i.ma_V_I_I_B_B(v0,v2,v3,v4,v5)
  ::L770::
  do return end
end

-- i.java  16623   a(IIBB)V
function i.ma_V_I_I_B_B(v0,v1,v2,v3,v4)
  local r0,r1
  r0 = P.byte(bit.tobit(v4 + 1))
  r1 = r0
  v4 = r1
  if r0 <= 2 then goto L15 end
  v4 = 0
  ::L15::
  i.ma_V_I_I_B_B_B_B(v0,v1,v2,v3,v4,7,2)
  do return end
end

-- i.java  16631   a(BIIBZ)V
function i.ma_V_B_I_I_B_Z(v0,v1,v2,v3,v4,v5)
  local r0,r1,r2,r3,r4
  if v5 ~= 0 then goto L33 end
  r0 = i.ma_I_I_B_B_B(i.water[v2][v3],v4,3,4)
  if r0 ~= 0 then goto L33 end
  i.ma_V_I_I_B_B_B_B(v0,v2,v3,v4,3,3,4)
  ::L33::
  r0 = P.byte(bit.tobit(v4 + 1))
  r1 = r0
  v4 = r1
  if r0 <= 2 then goto L62 end
  v4 = 0
  v3 = v3 + 1
  i.writeFluid(v0,v1,P.byte(v3),37,6)
  ::L62::
  i.writeFluid(v0,v1,v4,43,2)
  if v5 == 0 then goto L87 end
  r0,r1,r2,r3,r4 = v0,v2,v3,v4,6
  goto L104
  ::L87::
  i.ma_V_I_I_B_B_B_B(v0,v2,v3,v4,v1,0,3)
  r0,r1,r2,r3,r4 = v0,v2,v3,v4,0
  ::L104::
  i.ma_V_I_I_B_B_B_B(r0,r1,r2,r3,r4,3,4)
  do return end
end

-- i.java  16665   s(II)V
function i.ms_V_I_I(v0,v1,v2)
  local r0,r1,r2,r3,r4,r5,r6,r7,r8
  v0.x_B = 1
  r0,r1,r2,r3,r4,r5,r6,r7,r8 = v0,v1,bit.tobit(v2 + 1),0,0,0,v0,v1,v2
  r6 = i.mb_B_I_I(r6,r7,r8)
  r0 = i.ma_B_I_I_B_B_B_B(r0,r1,r2,r3,r4,r5,r6)
  do return end
end

-- i.java  16670   c(IIB)V
function i.mc_V_I_I_B(v0,v1,v2)
  local v3,v4,v5,r0,r1
  v3 = i.water[v0][v1]
  v4 = P.byte(bit.tobit(v2 * 9))
  r0 = bit.tobit(bit.rshift(v3,v4))
  r1 = r0
  v5 = r1
  r0 = bit.band(r0,511)
  r1 = r0
  v5 = r1
  v5 = bit.lshift(r0,v4)
  v3 = bit.bxor(v3,v5)
  i.water[v0][v1] = v3
  i.dirty[v0][v1] = P.byte(24)
  do return end
end

-- i.java  16680   a(IIBBBB)B
function i.ma_B_I_I_B_B_B_B(v0,v1,v2,v3,v4,v5,v6)
  local v7,r0,r1
  r0 = 1
  ::L1::
  r1 = r0
  v7 = r1
  if r0 > 15 then goto L31 end
  r0 = i.readFluid(v7,28,3)
  if r0 ~= 0 then goto L23 end
  goto L31
  ::L23::
  r0 = P.byte(bit.tobit(v7 + 1))
  goto L1
  ::L31::
  i.a_AJ[bit.tobit(v7 - 1)] = 0
  if v3 ~= 7 then goto L67 end
  i.mc_V_I_I_B(v1,v2,v5)
  i.writeFluid(v0,v7,7,28,3)
  goto L111
  ::L67::
  i.writeFluid(v0,v7,1,28,3)
  i.writeFluid(v0,v7,v6,54,3)
  i.ma_V_I_I_B_B_B_B(v0,v1,v2,v5,v7,0,3)
  i.ma_V_I_I_B_B_B_B(v0,v1,v2,v5,v3,3,4)
  ::L111::
  i.writeFluid(v0,v7,P.byte(v1),31,6)
  i.writeFluid(v0,v7,P.byte(v2),37,6)
  i.writeFluid(v0,v7,v5,43,2)
  if v4 >= 0 then goto L154 end
  v4 = 2
  ::L154::
  i.writeFluid(v0,v7,v4,45,2)
  do return v7 end
end

-- i.java  16712   a(IIIB)I
function i.ma_I_I_I_I_B(v0,v1,v2,v3,v4,preview)
  local v5,v6,v7,v8,v9,r0,r1
  r0 = i.ma_I_I_B_B_B(v3,v4,0,3)
  r0 = P.byte(r0)
  r1 = r0
  v5 = r1
  r0 = i.readFluid(r0,31,6)
  v6 = r0
  r0 = i.readFluid(v5,37,6)
  v7 = r0
  r0 = i.readFluid(v5,43,2)
  v8 = r0
  r0 = i.ma_I_I_B_B_B(v3,v4,3,4)
  v9 = r0
  if v6 ~= v1 then goto L112 end
  if v7 ~= v2 then goto L112 end
  if v8 ~= v4 then goto L112 end
  r0 = v9
  if r0 == 4 then goto L100 end
  if r0 == 5 then goto L104 end
  goto L107
  ::L100::
  r0 = 1
  goto L105
  ::L104::
  r0 = 2
  ::L105::
  v9 = r0
  ::L107::
  do return bit.lshift(v9,1) end
  ::L112::
  r0 = v9
  if r0 == 6 then goto L132 end
  goto L139
  ::L132::
  -- Sampling a wider view must not drain a transient layer earlier.
  if not preview then i.mc_V_I_I_B(v1,v2,v4) end
  ::L139::
  do return bit.lshift(v9,1) end
end

-- i.java  16743   t(II)V
function i.mt_V_I_I(v0,v1,v2)
  local r0,r1
  if v0.j_Z == 0 then goto L100 end
  r0 = v0
  if i.water[bit.tobit(v1 - 1)][v2] == 0 then goto L24 end
  r1 = -1
  goto L41
  ::L24::
  if i.water[bit.tobit(v1 + 1)][v2] == 0 then goto L40 end
  r1 = 1
  goto L41
  ::L40::
  r1 = 0
  ::L41::
  r0.dz_I = r1
  if v0.dz_I ~= 0 then goto L72 end
  r0 = v0
  if i.water[v1][bit.tobit(v2 - 1)] == 0 then goto L68 end
  r1 = 2
  goto L69
  ::L68::
  r1 = 0
  ::L69::
  r0.dz_I = r1
  ::L72::
  if v0.dz_I == 0 then goto L100 end
  v0.x_B = 5
  i.playSound(v0,13)
  v0.dx_I = v1
  v0.dy_I = v2
  ::L100::
  do return end
end
end
