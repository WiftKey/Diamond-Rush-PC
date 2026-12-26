return function(P)
local a,i=P.a,P.i

-- i.java  17343   g()Z
function i.mg_Z(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,r0,r1,r2
  v1 = 0
  v2 = bit.arshift(v0.ek_I,1)
  if v0.em_I >= 0 then goto L21 end
  r0,r1 = v0,2
  goto L28
  ::L21::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.em_I - 1)
  ::L28::
  r0.em_I = r1
  if v0.dZ_I ~= 0 then goto L61 end
  if v0.ea_I ~= 0 then goto L61 end
  v0.dZ_I = v0.dX_I
  v0.ea_I = v0.dY_I
  ::L61::
  if v0.em_I ~= 0 then goto L92 end
  if v0.el_I ~= v2 then goto L80 end
  r0 = 1
  goto L91
  ::L80::
  r0 = v0
  r1 = r0
  r0.el_I = bit.tobit(r1.el_I + 1)
  r0 = 0
  ::L91::
  v1 = r0
  ::L92::
  r0 = i.a_AAJ[v0.dX_I][v0.dY_I]
  r1 = r0
  v3 = r1
  r0 = i.ma_I_J_B_B(r0,3,3)
  v5 = r0
  r0 = i.a_AAJ[v0.dZ_I][v0.ea_I]
  r1 = r0
  v6 = r1
  r0 = i.ma_I_J_B_B(r0,3,3)
  v8 = r0
  v9 = 0
  v10 = 0
  if v5 == 1 then goto L155 end
  if v8 ~= 1 then goto L159 end
  ::L155::
  r0 = 1
  goto L161
  ::L159::
  r0 = v5
  ::L161::
  r1 = r0
  v10 = r1
  if r0 == 0 then goto L192 end
  if r0 == 1 then goto L196 end
  goto L200
  ::L192::
  r0 = 2
  goto L198
  ::L196::
  r0 = 8
  ::L198::
  v9 = r0
  ::L200::
  v11 = 0
  if v0.at_Z == 0 then goto L216 end
  r0 = bit.tobit(v2 - 1)
  goto L217
  ::L216::
  r0 = 0
  ::L217::
  v12 = r0
  if v0.at_Z == 0 then goto L230 end
  r0 = -1
  goto L231
  ::L230::
  r0 = 1
  ::L231::
  v13 = r0
  ::L233::
  if v11 >= v0.el_I then goto L295 end
  v14 = bit.tobit(v12 * 2)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v9,v0.c_AI[v14],v0.c_AI[bit.tobit(v14 + 1)],0,0,0)
  v11 = v11 + 1
  v12 = bit.tobit(v12 + v13)
  goto L233
  ::L295::
  v14 = 0
  v15 = 0
  r0 = v5
  if r0 == 0 then goto L328 end
  if r0 == 1 then goto L335 end
  goto L342
  ::L328::
  v15 = 0
  r0 = 0
  goto L340
  ::L335::
  v15 = 2
  r0 = 9
  ::L340::
  v14 = r0
  ::L342::
  v16 = bit.tobit(bit.tobit(bit.tobit(v0.dX_I * 13) + v15) + 37)
  v17 = bit.tobit(bit.tobit(bit.tobit(v0.dY_I * 13) + v15) + 73)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v14,v16,v17,0,0,0)
  if v0.ap_Z == 0 then goto L406 end
  r0 = 7
  goto L408
  ::L406::
  r0 = 6
  ::L408::
  v18 = r0
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v18,bit.tobit(v16 + 6),bit.tobit(v17 + 6),0,0,0)
  v19 = 1
  if v11 ~= v2 then goto L484 end
  if v0.eo_I >= 0 then goto L459 end
  r0,r1 = v0,2
  goto L466
  ::L459::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.eo_I - 1)
  ::L466::
  r0.eo_I = r1
  if v0.eo_I ~= 0 then goto L484 end
  v0.eo_I = 1
  v19 = 0
  ::L484::
  if v19 ~= 0 then goto L533 end
  r0 = v8
  if r0 == 0 then goto L516 end
  if r0 == 1 then goto L523 end
  goto L530
  ::L516::
  v15 = 0
  r0 = 0
  goto L528
  ::L523::
  v15 = 2
  r0 = 9
  ::L528::
  v14 = r0
  ::L530::
  goto L573
  ::L533::
  r0 = v8
  if r0 == 0 then goto L560 end
  if r0 == 1 then goto L567 end
  goto L573
  ::L560::
  v15 = 0
  r0 = 1
  goto L571
  ::L567::
  v15 = 2
  r0 = 5
  ::L571::
  v14 = r0
  ::L573::
  v16 = bit.tobit(bit.tobit(bit.tobit(v0.dZ_I * 13) + v15) + 37)
  v17 = bit.tobit(bit.tobit(bit.tobit(v0.ea_I * 13) + v15) + 73)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v14,v16,v17,0,0,0)
  if v19 ~= 0 then goto L709 end
  r0,r1,r2 = v0.en_I,i.a_ALa[9],0
  r1 = a.ma_I_I(r1,r2)
  if r0 ~= r1 then goto L666 end
  r0 = v0
  r1 = r0
  r0.en_I = bit.tobit(r1.en_I - 1)
  v0.as_Z = 1
  r0 = 1
  goto L667
  ::L666::
  r0 = 0
  ::L667::
  v1 = r0
  if v0.O_Z ~= 0 then goto L699 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[9],v0.a_Graphics,v0.en_I,v16,v17,0,0,0)
  ::L699::
  r0 = v0
  r1 = r0
  r0.en_I = bit.tobit(r1.en_I + 1)
  ::L709::
  do return v1 end
end

-- i.java  17511   cz()V
function i.mcz_V(v0)
  local v1,v2,v3,v4,v5,r0,r1
  v1 = bit.tobit(bit.tobit(37 + bit.tobit(v0.dX_I * 13)) + 6)
  v2 = bit.tobit(bit.tobit(73 + bit.tobit(v0.dY_I * 13)) + 6)
  if v0.dX_I ~= v0.dZ_I then goto L50 end
  if v0.dY_I == v0.ea_I then goto L185 end
  ::L50::
  v3 = bit.tobit(bit.tobit(37 + bit.tobit(v0.dZ_I * 13)) + 6)
  v4 = bit.tobit(bit.tobit(73 + bit.tobit(v0.ea_I * 13)) + 6)
  r0 = i.ma_B_I_I(v0,v0.worldId,bit.tobit(v0.levelId + 1))
  if bit.band(r0,2) == 0 then goto L110 end
  if bit.tobit(v0.levelId + 1) == i.eb_I then goto L120 end
  ::L110::
  if v0.levelId ~= i.eb_I then goto L125 end
  ::L120::
  v0.aq_Z = 1
  ::L125::
  if v0.aq_Z ~= 0 then goto L153 end
  r0,r1 = v0,v0
  r1 = i.mg_Z(r1)
  r0.aq_Z = r1
  if v0.aq_Z == 0 then goto L226 end
  v0.aw_Z = 1
  do return end
  ::L153::
  r0 = i.mc_Z_I_I_I_I(v0,v1,v2,v3,v4)
  r1 = r0
  v5 = r1
  if r0 == 0 then goto L226 end
  v0.dX_I = v0.dZ_I
  v0.dY_I = v0.ea_I
  do return end
  ::L185::
  if v0.ax_Z == 0 then goto L226 end
  if v0.ap_Z == 0 then goto L204 end
  r0 = 7
  goto L206
  ::L204::
  r0 = 6
  ::L206::
  v3 = r0
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v3,v1,v2,0,0,0)
  ::L226::
  do return end
end

-- i.java  17538   c(IIII)Z
function i.mc_Z_I_I_I_I(v0,v1,v2,v3,v4)
  local v5,r0,r1
  if v0.ao_Z == 0 then goto L64 end
  v0.ao_Z = 0
  v0.dO_I = v1
  v0.dP_I = v2
  v0.dQ_I = 0
  v0.dR_I = bit.tobit(v3 - v1)
  v0.dS_I = bit.tobit(v4 - v2)
  v0.dT_I = 0
  v0.dU_I = 0
  v0.dV_I = 10
  v0.dW_I = 10
  ::L64::
  if v0.dR_I >= 0 then goto L86 end
  v0.dV_I = -10
  v0.dR_I = P.neg(v0.dR_I)
  ::L86::
  if v0.dS_I >= 0 then goto L108 end
  v0.dW_I = -10
  v0.dS_I = P.neg(v0.dS_I)
  ::L108::
  r0 = v0
  if v0.dV_I > 0 then goto L120 end
  r1 = 1
  goto L121
  ::L120::
  r1 = 0
  ::L121::
  r0.ap_Z = r1
  if v0.ap_Z == 0 then goto L136 end
  r0 = 7
  goto L138
  ::L136::
  r0 = 6
  ::L138::
  v5 = r0
  if v0.dS_I > v0.dR_I then goto L337 end
  v0.dT_I = bit.tobit(2 * v0.dR_I)
  v0.dU_I = bit.tobit(2 * v0.dS_I)
  if v0.dV_I >= 0 then goto L186 end
  if v0.dO_I <= v3 then goto L201 end
  ::L186::
  if v0.dV_I <= 0 then goto L258 end
  if v0.dO_I < v3 then goto L258 end
  ::L201::
  v3 = bit.tobit(bit.tobit(37 + bit.tobit(v0.dZ_I * 13)) + 6)
  v4 = bit.tobit(bit.tobit(73 + bit.tobit(v0.ea_I * 13)) + 6)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v5,v3,v4,0,0,0)
  v0.ao_Z = 1
  do return 1 end
  ::L258::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v5,v0.dO_I,v0.dP_I,0,0,0)
  r0 = v0
  r1 = r0
  r0.dO_I = bit.tobit(r1.dO_I + v0.dV_I)
  r0 = v0
  r1 = r0
  r0.dQ_I = bit.tobit(r1.dQ_I + v0.dU_I)
  if v0.dQ_I <= v0.dR_I then goto L535 end
  r0 = v0
  r1 = r0
  r0.dP_I = bit.tobit(r1.dP_I + v0.dW_I)
  goto L522
  ::L337::
  v0.dT_I = bit.tobit(2 * v0.dS_I)
  v0.dU_I = bit.tobit(2 * v0.dR_I)
  if v0.dW_I >= 0 then goto L373 end
  if v0.dP_I <= v4 then goto L389 end
  ::L373::
  if v0.dW_I <= 0 then goto L446 end
  if v0.dP_I < v4 then goto L446 end
  ::L389::
  v3 = bit.tobit(bit.tobit(37 + bit.tobit(v0.dZ_I * 13)) + 6)
  v4 = bit.tobit(bit.tobit(73 + bit.tobit(v0.ea_I * 13)) + 6)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v5,v3,v4,0,0,0)
  v0.ao_Z = 1
  do return 1 end
  ::L446::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,v5,v0.dO_I,v0.dP_I,0,0,0)
  r0 = v0
  r1 = r0
  r0.dP_I = bit.tobit(r1.dP_I + v0.dW_I)
  r0 = v0
  r1 = r0
  r0.dQ_I = bit.tobit(r1.dQ_I + v0.dU_I)
  if v0.dQ_I <= v0.dS_I then goto L535 end
  r0 = v0
  r1 = r0
  r0.dO_I = bit.tobit(r1.dO_I + v0.dV_I)
  ::L522::
  r0 = v0
  r1 = r0
  r0.dQ_I = bit.tobit(r1.dQ_I - v0.dT_I)
  ::L535::
  do return 0 end
end
end
