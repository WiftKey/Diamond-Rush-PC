return function(P)
local a,i=P.a,P.i

-- i.java  17608   a(IIJII)V
function i.ma_V_I_I_J_I_I(v0,v1,v2,v3,v5,v6)
  local v4,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,v21,v22,v23,v24,v25,r0,r1
  r0 = i.ma_I_J_B_B(v3,6,5)
  v7 = r0
  r0 = v0
  r1 = r0
  r0.dN_I = bit.bor(r1.dN_I,bit.lshift(1,v7))
  r0 = i.ma_I_J_B_B(v3,11,3)
  v8 = r0
  v9 = 14
  v10 = 0
  ::L38::
  if v10 >= v8 then goto L751 end
  v11 = bit.tobit(37 + bit.tobit(v1 * 13))
  v12 = bit.tobit(73 + bit.tobit(v2 * 13))
  r0 = i.ma_I_J_B_B(v3,P.byte(v9),4)
  v13 = r0
  v9 = v9 + 4
  r0 = i.ma_I_J_B_B(v3,P.byte(v9),4)
  v14 = r0
  v15 = v13
  v16 = v14
  r0 = i.a_AAJ[v15][v16]
  r1 = r0
  v17 = r1
  r0 = i.ma_I_J_B_B(r0,6,5)
  v19 = r0
  r0 = v0.dN_I
  r1 = r0
  v20 = r1
  r0 = bit.band(r0,bit.lshift(1,v19))
  r1 = r0
  v20 = r1
  if r0 <= 0 then goto L135 end
  goto L742
  ::L135::
  v15 = bit.tobit(37 + bit.tobit(v15 * 13))
  v16 = bit.tobit(73 + bit.tobit(v16 * 13))
  v11 = v11 + 6
  v12 = v12 + 6
  v15 = v15 + 6
  v16 = v16 + 6
  v0.ec_I = v11
  v0.ed_I = v12
  v0.ee_I = 0
  v0.ef_I = bit.tobit(v15 - v11)
  v0.eg_I = bit.tobit(v16 - v12)
  v0.eh_I = 0
  v0.ei_I = 0
  v0.ej_I = 1
  v21 = 1
  v22 = 1
  if v0.ef_I >= 0 then goto L242 end
  v21 = -1
  v0.ef_I = P.neg(v0.ef_I)
  ::L242::
  if v0.eg_I >= 0 then goto L261 end
  v22 = -1
  v0.eg_I = P.neg(v0.eg_I)
  ::L261::
  v23 = 0
  r0 = i.ma_I_J_B_B(v17,0,3)
  v24 = r0
  r0 = i.ma_I_J_B_B(v17,3,3)
  v25 = r0
  if v5 ~= 1 then goto L292 end
  v25 = v5
  ::L292::
  if v6 ~= 1 then goto L311 end
  if v25 ~= 1 then goto L307 end
  goto L742
  ::L307::
  v24 = v6
  ::L311::
  if v0.as_Z ~= 0 then goto L329 end
  if v19 ~= i.eb_I then goto L329 end
  v24 = 1
  ::L329::
  if v24 ~= 0 then goto L375 end
  r0 = v25
  if r0 == 0 then goto L364 end
  if r0 == 1 then goto L368 end
  goto L372
  ::L364::
  r0 = 2
  goto L370
  ::L368::
  r0 = 8
  ::L370::
  v23 = r0
  ::L372::
  goto L411
  ::L375::
  r0 = v25
  if r0 == 0 then goto L404 end
  if r0 == 1 then goto L408 end
  goto L411
  ::L404::
  r0 = 3
  goto L409
  ::L408::
  r0 = 4
  ::L409::
  v23 = r0
  ::L411::
  if v0.eg_I > v0.ef_I then goto L582 end
  v0.eh_I = bit.lshift(v0.ef_I,1)
  v0.ei_I = bit.lshift(v0.eg_I,1)
  ::L442::
  if math.fmod(v0.ej_I,8) ~= 0 then goto L498 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],i.c_Graphics,v23,bit.tobit(v0.ec_I - 27),bit.tobit(v0.ed_I - 56),0,0,0)
  if v0.ar_Z == 0 then goto L498 end
  i.mw_V_I_I(v0,v7,v19)
  ::L498::
  if v0.ec_I ~= v15 then goto L510 end
  goto L742
  ::L510::
  r0 = v0
  r1 = r0
  r0.ec_I = bit.tobit(r1.ec_I + v21)
  r0 = v0
  r1 = r0
  r0.ee_I = bit.tobit(r1.ee_I + v0.ei_I)
  if v0.ee_I <= v0.ef_I then goto L569 end
  r0 = v0
  r1 = r0
  r0.ed_I = bit.tobit(r1.ed_I + v22)
  r0 = v0
  r1 = r0
  r0.ee_I = bit.tobit(r1.ee_I - v0.eh_I)
  ::L569::
  r0 = v0
  r1 = r0
  r0.ej_I = bit.tobit(r1.ej_I + 1)
  goto L442
  ::L582::
  v0.eh_I = bit.tobit(2 * v0.eg_I)
  v0.ei_I = bit.tobit(2 * v0.ef_I)
  ::L602::
  if math.fmod(v0.ej_I,8) ~= 0 then goto L658 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],i.c_Graphics,v23,bit.tobit(v0.ec_I - 27),bit.tobit(v0.ed_I - 56),0,0,0)
  if v0.ar_Z == 0 then goto L658 end
  i.mw_V_I_I(v0,v7,v19)
  ::L658::
  if v0.ed_I ~= v16 then goto L670 end
  goto L742
  ::L670::
  r0 = v0
  r1 = r0
  r0.ed_I = bit.tobit(r1.ed_I + v22)
  r0 = v0
  r1 = r0
  r0.ee_I = bit.tobit(r1.ee_I + v0.ei_I)
  if v0.ee_I <= v0.eg_I then goto L729 end
  r0 = v0
  r1 = r0
  r0.ec_I = bit.tobit(r1.ec_I + v21)
  r0 = v0
  r1 = r0
  r0.ee_I = bit.tobit(r1.ee_I - v0.eh_I)
  ::L729::
  r0 = v0
  r1 = r0
  r0.ej_I = bit.tobit(r1.ej_I + 1)
  goto L602
  ::L742::
  v10 = v10 + 1
  v9 = v9 + 4
  goto L38
  ::L751::
  do return end
end

-- i.java  17762   w(II)V
function i.mw_V_I_I(v0,v1,v2)
  local v3,v4,v5,r0,r1,r2,r3
  if v0.au_Z ~= 0 then goto L78 end
  r0 = i.a_AAJ[v0.cx_I][v0.cy_I]
  r1 = r0
  v3 = r1
  r0 = i.ma_I_J_B_B(r0,6,5)
  v5 = r0
  if v2 ~= i.eb_I then goto L43 end
  if v1 == v5 then goto L56 end
  ::L43::
  if v1 ~= i.eb_I then goto L171 end
  if v2 ~= v5 then goto L171 end
  ::L56::
  if v1 ~= i.eb_I then goto L74 end
  if v2 ~= v5 then goto L74 end
  v0.at_Z = 1
  ::L74::
  r0 = v0
  goto L132
  ::L78::
  if v2 ~= i.eb_I then goto L94 end
  if v1 == bit.tobit(i.eb_I - 1) then goto L110 end
  ::L94::
  if v1 ~= i.eb_I then goto L171 end
  if v2 ~= bit.tobit(i.eb_I - 1) then goto L171 end
  ::L110::
  if v1 ~= i.eb_I then goto L131 end
  if v2 ~= bit.tobit(i.eb_I - 1) then goto L131 end
  v0.at_Z = 1
  ::L131::
  r0 = v0
  ::L132::
  r0,r1 = r0.c_AI,v0
  r2 = r1
  r2 = r2.ek_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.ek_I = r3
  r0[r1] = v0.ec_I
  r0,r1 = v0.c_AI,v0
  r2 = r1
  r2 = r2.ek_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.ek_I = r3
  r0[r1] = v0.ed_I
  ::L171::
  do return end
end
end
