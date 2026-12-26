return function(P)
local c,i=P.c,P.i

-- c.java  428   c([BI)V
function c.mc_V_AB_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,r0,r1,r2,r3,r4
  v7 = P.short(v1[bit.tobit(v2 + 0)])
  if v0.b_Z == 0 then goto L78 end
  r0 = v7
  if r0 == 5 then goto L68 end
  if r0 == 9 then goto L68 end
  if r0 == 10 then goto L68 end
  if r0 == 25 then goto L68 end
  if r0 == 26 then goto L68 end
  goto L71
  ::L68::
  goto L78
  ::L71::
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L78::
  r0 = v7
  if r0 == 1 then goto L661 end
  if r0 == 2 then goto L988 end
  if r0 == 4 then goto L750 end
  if r0 == 5 then goto L902 end
  if r0 == 6 then goto L777 end
  if r0 == 8 then goto L935 end
  if r0 == 9 then goto L936 end
  if r0 == 10 then goto L500 end
  if r0 == 11 then goto L469 end
  if r0 == 12 then goto L419 end
  if r0 == 13 then goto L578 end
  if r0 == 14 then goto L396 end
  if r0 == 15 then goto L396 end
  if r0 == 16 then goto L204 end
  if r0 == 17 then goto L204 end
  if r0 == 18 then goto L204 end
  if r0 == 25 then goto L798 end
  if r0 == 26 then goto L856 end
  if r0 == 27 then goto L972 end
  goto L1056
  ::L204::
  if math.fmod(v0.b_I,2) ~= 0 then goto L214 end
  do return end
  ::L214::
  r0 = v2
  if v7 ~= 18 then goto L226 end
  r1 = 2
  goto L227
  ::L226::
  r1 = 4
  ::L227::
  v8 = bit.tobit(r0 + r1)
  v9 = v1[v8]
  v10 = -1
  r0 = v2
  if v7 ~= 18 then goto L252 end
  r1 = 7
  goto L253
  ::L252::
  r1 = 5
  ::L253::
  v11 = bit.tobit(r0 + r1)
  if v1[v11] == 0 then goto L267 end
  r0 = 1
  goto L268
  ::L267::
  r0 = 0
  ::L268::
  v12 = r0
  if v7 == 18 then goto L287 end
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 2))
  v10 = P.short(r0)
  ::L287::
  if v12 == 0 then goto L344 end
  v12 = 0
  v0.g_I = -1
  r0 = P.byte(bit.tobit(v9 - 1))
  r1 = r0
  v9 = r1
  if r0 ~= 0 then goto L374 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  if v7 == 18 then goto L374 end
  r0 = v0
  if v7 ~= 16 then goto L337 end
  r1 = v10
  goto L338
  ::L337::
  r1 = -1
  ::L338::
  r0.g_I = r1
  goto L374
  ::L344::
  if v9 <= 0 then goto L368 end
  v12 = 1
  if v7 == 18 then goto L374 end
  v0.g_I = v10
  goto L374
  ::L368::
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  ::L374::
  r0,r1 = v1,v11
  if v12 == 0 then goto L386 end
  r2 = 1
  goto L387
  ::L386::
  r2 = 0
  ::L387::
  r0[r1] = P.byte(P.byte(r2))
  v1[v8] = P.byte(v9)
  do return end
  ::L396::
  r0 = v0
  if v7 ~= 14 then goto L408 end
  r1 = 1
  goto L409
  ::L408::
  r1 = 0
  ::L409::
  r0.a_Z = r1
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L419::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 2))
  v3 = P.short(r0)
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 4))
  v4 = P.short(r0)
  v0.c_I = v3
  v0.d_I = v4
  if v0.b_I <= 5 then goto L1056 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  v0.a_Z = 1
  do return end
  ::L469::
  r0,r1,r2 = v0,v1,bit.tobit(v2 + 4)
  r1 = i.ma_I_AB_I(r1,r2)
  r0.f_I = P.short(r1)
  r0,r1,r2 = v0,v1,bit.tobit(v2 + 2)
  r1 = i.ma_I_AB_I(r1,r2)
  r0.e_I = P.short(r1)
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L500::
  v6 = v1[bit.tobit(v2 + 2)]
  if v0.b_I ~= 0 then goto L546 end
  v0.a_Li.playerFlags = bit.bor(bit.band(v0.a_Li.playerFlags,-8),v6)
  v0.a_Li.j_B = v6
  goto L570
  ::L546::
  if v0.a_Li.moveLeft > 0 then goto L570 end
  v0.a_Li.j_B = 0
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  ::L570::
  i.mc_V(v0.a_Li)
  do return end
  ::L578::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 8))
  if P.short(r0) ~= 10000 then goto L606 end
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 8),P.short(v0.c_I))
  ::L606::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 10))
  if P.short(r0) ~= 10000 then goto L634 end
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 10),P.short(v0.d_I))
  ::L634::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 6))
  v5 = P.short(r0)
  if v0.b_I <= v5 then goto L1056 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L661::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 8))
  if P.short(r0) ~= 10000 then goto L692 end
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 8),P.short(v0.a_Li.at_I))
  ::L692::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 10))
  if P.short(r0) ~= 10000 then goto L723 end
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 10),P.short(v0.a_Li.au_I))
  ::L723::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 6))
  v5 = P.short(r0)
  if v0.b_I <= v5 then goto L1056 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L750::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 14))
  v5 = P.short(r0)
  if v0.b_I <= v5 then goto L1056 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L777::
  r0,r1,r2 = v0.b_I,v1,bit.tobit(v2 + 2)
  r1 = i.mb_I_AB_I(r1,r2)
  if r0 <= r1 then goto L1056 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L798::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 2))
  v3 = P.short(r0)
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 4))
  v4 = P.short(r0)
  v13 = v1[bit.tobit(v2 + 6)]
  v14 = v1[bit.tobit(v2 + 7)]
  i.layer[v3][v4] = bit.bor(bit.lshift(v14,8),v13)
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L856::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 2))
  v3 = P.short(r0)
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 4))
  v4 = P.short(r0)
  r0 = i.mb_I_AB_I(v1,bit.tobit(v2 + 6))
  v13 = r0
  i.params[v3][v4] = v13
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L902::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 2))
  r0,r1,r2 = P.short(r0),v1,bit.tobit(v2 + 4)
  r1 = i.ma_I_AB_I(r1,r2)
  i.ma_V_S_S_B_I(r0,P.short(r1),v1[bit.tobit(v2 + 6)],0)
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L935::
  do return end
  ::L936::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 2))
  r0,r1,r2 = P.short(r0),v1,bit.tobit(v2 + 4)
  r1 = i.ma_I_AB_I(r1,r2)
  r1,r2,r3,r4 = P.short(r1),0,v1,bit.tobit(v2 + 6)
  r3 = i.ma_I_AB_I(r3,r4)
  i.ma_V_S_S_B_I(r0,r1,r2,P.short(r3))
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L972::
  if v1[bit.tobit(v2 + 7)] == 0 then goto L1056 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L988::
  r0 = i.ma_I_AB_I(v1,bit.tobit(v2 + 4))
  r0 = P.short(r0)
  r1 = r0
  v3 = r1
  if r0 ~= 10000 then goto L1008 end
  v3 = -226
  ::L1008::
  v3 = P.short(bit.tobit(v3 + 30))
  if v1[bit.tobit(v2 + 10)] ~= 0 then goto L1035 end
  if v3 <= 7 then goto L1048 end
  v3 = 7
  goto L1048
  ::L1035::
  if v3 <= 240 then goto L1048 end
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  ::L1048::
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 4),v3)
  ::L1056::
  do return end
end

-- c.java  617   a()Z
function c.ma_Z(v0)
  local v1,v2,v3,v4,v5,r0,r1
  v1 = 1
  if v0.a_AB[0] ~= 0 then goto L88 end
  v2 = v0.a_AB[1]
  v3 = bit.tobit(2 + bit.tobit(v2 * 4))
  v4 = 0
  ::L27::
  if v4 >= v2 then goto L104 end
  r0 = i.mb_I_AB_I(v0.a_AB,bit.tobit(2 + bit.tobit(v4 * 4)))
  v5 = r0
  if v1 == 0 then goto L68 end
  if v0.a_AB[bit.tobit(v3 + 1)] ~= 1 then goto L68 end
  r0 = 1
  goto L69
  ::L68::
  r0 = 0
  ::L69::
  r1 = r0
  v1 = r1
  if r0 ~= 0 then goto L77 end
  goto L104
  ::L77::
  v3 = bit.tobit(v3 + v5)
  v4 = v4 + 1
  goto L27
  ::L88::
  if v0.a_AB[1] ~= 1 then goto L102 end
  r0 = 1
  goto L103
  ::L102::
  r0 = 0
  ::L103::
  v1 = r0
  ::L104::
  do return v1 end
end

-- c.java  638   a()B
function c.ma_B(v0)
  if v0.a_AB ~= nil then goto L9 end
  do return -1 end
  ::L9::
  do return v0.a_AB[0] end
end
end
