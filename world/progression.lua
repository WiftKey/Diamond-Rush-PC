local cfg=require("core.config")
return function(P)
local i=P.i

-- i.java  2877   k(I)V
function i.mk_V_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,r0,r1,r2,r3
  v2 = nil
  r0 = v1
  if r0 == 0 then goto L40 end
  if r0 == 1 then goto L40 end
  if r0 == 2 then goto L137 end
  if r0 == 3 then goto L141 end
  if r0 == 4 then goto L149 end
  goto L723
  ::L40::
  v3 = nil
  r0 = P.openRecordStore("DiamondRush",0)
  v3 = r0
  goto L54
  ::L54::
  if v3 ~= nil then goto L66 end
  v0.N_Z = 1
  goto L75
  ::L66::
  v0.N_Z = 0
  ::L75::
  if v1 ~= 0 then goto L82 end
  goto L725
  ::L82::
  i.i_AB = P.array(0,1000)
  i.i_AB[3] = cfg.startLives
  i.i_AB[8] = cfg.startHealth
  i.i_AB[9] = P.byte(0)
  i.i_AB[10] = P.byte(0)
  v0.cw_I = 14
  r0 = v0
  r1 = r0
  r0.cw_I = bit.tobit(r1.cw_I + 6)
  goto L725
  ::L137::
  v2 = "/map_angkor.out"
  ::L141::
  if v2 ~= nil then goto L149 end
  v2 = "/map_scotland.out"
  ::L149::
  if v2 ~= nil then goto L157 end
  v2 = "/map_tibet.out"
  ::L157::
  r0,r1 = v0,v0
  r2 = i.b_AString[bit.tobit(v1 - 2)]
  r1 = P.getResourceAsStream(r1,r2)
  r0.a_InputStream = r1
  r0 = P.read(v0.a_InputStream)
  v4 = bit.tobit(v1 - 2)
  v5 = v0.cw_I
  i.i_AB[bit.tobit(14 + bit.tobit(v4 * 2))] = P.byte(P.byte(bit.band(v0.cw_I,255)))
  i.i_AB[bit.tobit(bit.tobit(14 + bit.tobit(v4 * 2)) + 1)] = P.byte(P.byte(bit.arshift(v0.cw_I,8)))
  r0 = P.read(v0.a_InputStream)
  v6 = r0
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(P.byte(v6))
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(0)
  i.mcu_V(v0)
  i.ma_V_String(v0,v2)
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(P.byte(v0.dM_I))
  i.mcs_V(v0)
  r0 = v0
  r1 = r0
  r0.cw_I = bit.tobit(r1.cw_I + bit.lshift(v6,1))
  v7 = 0
  ::L327::
  if v7 >= v6 then goto L708 end
  v8 = v0.cw_I
  i.i_AB[bit.tobit(bit.tobit(v5 + 3) + bit.tobit(v7 * 2))] = P.byte(P.byte(bit.band(v8,255)))
  i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 3) + bit.tobit(v7 * 2)) + 1)] = P.byte(P.byte(bit.arshift(v8,8)))
  v9 = 0
  v10 = 0
  r0 = i.ma_I_InputStream(v0.a_InputStream)
  v11 = r0
  r0 = i.ma_I_InputStream(v0.a_InputStream)
  v12 = r0
  v13 = P.array(0,bit.tobit(v11 * v12))
  r0 = P.read(v0.a_InputStream,v13)
  v14 = 0
  ::L427::
  if v14 >= v12 then goto L478 end
  v15 = 0
  ::L437::
  if v15 >= v11 then goto L472 end
  if v13[bit.tobit(v15 + bit.tobit(v14 * v11))] ~= 2 then goto L466 end
  v10 = P.byte(bit.tobit(v10 + 1))
  ::L466::
  v15 = v15 + 1
  goto L437
  ::L472::
  v14 = v14 + 1
  goto L427
  ::L478::
  r0,r1 = i.i_AB,0
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] + v10)))
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(0)
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(v10)
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(0)
  r0 = P.skip(v0.a_InputStream,bit.tobit(v11 * v12))
  v14 = v0.cw_I
  r0 = v0
  r1 = r0
  r0.cw_I = bit.tobit(r1.cw_I + 2)
  r0 = P.read(v0.a_InputStream,v13)
  v15 = 0
  ::L581::
  if v15 >= v12 then goto L685 end
  v16 = 0
  ::L591::
  if v16 >= v11 then goto L679 end
  if v13[bit.tobit(v16 + bit.tobit(v15 * v11))] == 14 then goto L630 end
  if v13[bit.tobit(v16 + bit.tobit(v15 * v11))] ~= 33 then goto L673 end
  ::L630::
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(P.byte(v16))
  r0,r1 = i.i_AB,v0
  r2 = r1
  r2 = r2.cw_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.cw_I = r3
  r0[r1] = P.byte(P.byte(v15))
  v9 = P.byte(bit.tobit(v9 + 1))
  ::L673::
  v16 = v16 + 1
  goto L591
  ::L679::
  v15 = v15 + 1
  goto L581
  ::L685::
  i.i_AB[v14] = P.byte(0)
  i.i_AB[bit.tobit(v14 + 1)] = P.byte(v9)
  v7 = v7 + 1
  goto L327
  ::L708::
  v0.a_InputStream = nil
  ::L723::
  do return end
  ::L725::
  do return end
end

-- i.java  2992   J()V
function i.mJ_V(v0)
  i.i_AB[3] = P.byte(P.byte(v0.lives))
  i.i_AB[11] = P.byte(v0.r_B)
  do return end
end

-- i.java  2997   K()V
function i.mK_V(v0)
  local r0,r1,r2
  v0.L_Z = 0
  v0.lives = i.i_AB[3]
  v0.r_B = i.i_AB[11]
  r0,r1,r2 = v0,i.i_AB,4
  r1 = i.ma_I_AB_I(r1,r2)
  r0.gems = r1
  do return end
end

-- i.java  3004   a(II)B
function i.ma_B_I_I(v0,v1,v2)
  local v3,r0
  r0 = i.ma_I_I_I(v0,v1,v2)
  v3 = r0
  do return i.i_AB[bit.tobit(v3 + 2)] end
end

-- i.java  3009   a(IIB)V
function i.ma_V_I_I_B(v0,v1,v2,v3)
  local v4,r0,r1,r2,r3
  r0 = i.ma_I_I_I(v0,v1,v2)
  v4 = r0
  r0,r1 = i.i_AB,bit.tobit(v4 + 2)
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],v3)))
  do return end
end

-- i.java  3014   a(II)V
function i.ma_V_I_I(v0,v1,v2)
  local v3,r0
  r0 = i.mc_I_I(v1)
  v3 = bit.tobit(r0 + 1)
  if i.i_AB[v3] >= v2 then goto L23 end
  i.i_AB[v3] = P.byte(P.byte(v2))
  ::L23::
  do return end
end

-- i.java  3021   b(I)I
function i.mb_I_I(v0,v1)
  local v2,r0,r1
  r0 = i.mc_I_I(v1)
  r0 = bit.tobit(r0 + 1)
  r1 = r0
  v2 = r1
  if r0 < 0 then goto L30 end
  if v2 > i.i_AB.n then goto L30 end
  r0,r1 = i.i_AB,v1
  r1 = i.mc_I_I(r1)
  do return r0[bit.tobit(r1 + 1)] end
  ::L30::
  do return 0 end
end

-- i.java  3026   c(I)I
function i.mc_I_I(v0)
  local r0
  if v0 >= 0 then goto L8 end
  r0 = 0
  goto L14
  ::L8::
  if v0 < 3 then goto L15 end
  r0 = 2
  ::L14::
  v0 = r0
  ::L15::
  r0 = i.ma_I_AB_I(i.i_AB,bit.tobit(14 + bit.tobit(v0 * 2)))
  do return r0 end
end

-- i.java  3042   d(I)I
function i.md_I_I(v0,v1)
  local r0,r1
  r0,r1 = i.i_AB,v1
  r1 = i.mc_I_I(r1)
  do return r0[bit.tobit(r1 + 0)] end
end

-- i.java  3050   e(I)I
function i.me_I_I(v0,v1)
  local r0,r1
  r0,r1 = i.i_AB,v1
  r1 = i.mc_I_I(r1)
  do return r0[bit.tobit(r1 + 2)] end
end

-- i.java  3054   a(II)I
function i.ma_I_I_I(v0,v1,v2)
  local r0,r1
  r0,r1 = i.i_AB,v1
  r1 = i.mc_I_I(r1)
  r0 = i.ma_I_AB_I(r0,bit.tobit(bit.tobit(r1 + 3) + bit.tobit(v2 * 2)))
  do return r0 end
end

-- i.java  3058   b(II)I
function i.mb_I_I_I(v0,v1,v2)
  local r0,r1,r2,r3
  r0,r1,r2,r3 = i.i_AB,v0,v1,v2
  r1 = i.ma_I_I_I(r1,r2,r3)
  do return r0[bit.tobit(r1 + 0)] end
end

-- i.java  3062   b(III)V
function i.mb_V_I_I_I(v0,v1,v2,v3)
  local r0,r1,r2,r3
  r0,r1,r2,r3 = i.i_AB,v0,v1,v2
  r1 = i.ma_I_I_I(r1,r2,r3)
  r0[bit.tobit(r1 + 0)] = P.byte(P.byte(v3))
  do return end
end

-- i.java  3066   c(II)I
function i.mc_I_I_I(v0,v1,v2)
  local r0,r1,r2,r3
  r0,r1,r2,r3 = i.i_AB,v0,v1,v2
  r1 = i.ma_I_I_I(r1,r2,r3)
  do return r0[bit.tobit(r1 + 1)] end
end

-- i.java  3070   a(IIII)V
function i.ma_V_I_I_I_I(v0,v1,v2,v3,v4)
  local v5,v6,v7,r0,r1,r2,r3
  r0 = i.ma_I_I_I(v0,v1,v2)
  v5 = r0
  v6 = i.i_AB[bit.tobit(v5 + 4)]
  v7 = 0
  ::L21::
  if v7 >= v6 then goto L119 end
  if i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 5) + bit.tobit(2 * v7)) + 0)] ~= v3 then goto L113 end
  if i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 5) + bit.tobit(2 * v7)) + 1)] ~= v4 then goto L113 end
  i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 5) + bit.tobit(2 * v7)) + 0)] = P.byte(0)
  i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 5) + bit.tobit(2 * v7)) + 1)] = P.byte(0)
  r0,r1 = i.i_AB,bit.tobit(v5 + 3)
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] + 1)))
  do return end
  ::L113::
  v7 = v7 + 1
  goto L21
  ::L119::
  do return end
end

-- i.java  3084   a(IIII)Z
function i.ma_Z_I_I_I_I(v0,v1,v2,v3,v4)
  local v5,v6,v7,r0
  r0 = i.ma_I_I_I(v0,v1,v2)
  v5 = r0
  v6 = i.i_AB[bit.tobit(v5 + 4)]
  v7 = 0
  ::L21::
  if v7 >= v6 then goto L75 end
  if i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 5) + bit.tobit(2 * v7)) + 0)] ~= v3 then goto L69 end
  if i.i_AB[bit.tobit(bit.tobit(bit.tobit(v5 + 5) + bit.tobit(2 * v7)) + 1)] ~= v4 then goto L69 end
  do return 0 end
  ::L69::
  v7 = v7 + 1
  goto L21
  ::L75::
  do return 1 end
end

-- i.java  3097   L()V
function i.mL_V(v0)
  local r0,r1
  v0.bossState = 13
  v0.bossHits = 4
  v0.ai_I = 408
  v0.i_B = 5
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),128))
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),8))
  v0.ad_Z = 0
  v0.D_I = 16
  v0.E_I = 16
  v0.F_I = 19
  v0.G_I = 18
  do return end
end
end
