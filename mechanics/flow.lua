return function(P)
local i=P.i

-- i.java  15904   co()V
function i.updateWater(v0)
  local v1,r0,r1
  if v0.j_Z ~= 0 then goto L8 end
  do return end
  ::L8::
  if v0.ds_I < 0 then goto L36 end
  if v0.dB_I < 0 then goto L36 end
  r0 = v0
  r1 = r0
  r0.ds_I = bit.tobit(r1.ds_I + 1)
  i.mcq_V(v0)
  ::L36::
  r0 = v0.x_B
  if r0 == 1 then goto L176 end
  if r0 == 2 then goto L76 end
  if r0 == 4 then goto L182 end
  if r0 == 5 then goto L192 end
  goto L204
  ::L76::
  r0 = 1
  ::L77::
  r1 = r0
  v1 = r1
  if r0 > 15 then goto L204 end
  r0 = i.readFluid(v1,28,3)
  if r0 == 1 then goto L164 end
  if r0 == 2 then goto L139 end
  if r0 == 3 then goto L132 end
  if r0 == 6 then goto L164 end
  if r0 == 7 then goto L164 end
  goto L169
  ::L132::
  i.mf_V_B(v1)
  goto L169
  ::L139::
  if v0.dB_I < 0 then goto L169 end
  r0 = v0
  r1 = r0
  r0.dB_I = bit.tobit(r1.dB_I + 1)
  i.mg_V_B(v0,v1)
  goto L169
  ::L164::
  i.mh_V_B(v0,v1)
  ::L169::
  r0 = P.byte(bit.tobit(v1 + 1))
  goto L77
  ::L176::
  v0.x_B = 2
  do return end
  ::L182::
  i.mcp_V(v0)
  v0.x_B = 2
  do return end
  ::L192::
  i.mu_V_I_I(v0,v0.dx_I,v0.dy_I)
  ::L204::
  do return end
end

-- i.java  15957   f(B)V
function i.mf_V_B(v0)
  i.a_AJ[bit.tobit(v0 - 1)] = 0
  do return end
end

-- i.java  15961   cp()V
function i.mcp_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3,r4,r5,r6,r7,r8
  r0 = 0
  ::L1::
  r1 = r0
  v1 = r1
  if r0 >= 15 then goto L136 end
  r0 = i.ma_I_B_B_B(v1,0,4)
  if r0 ~= 3 then goto L129 end
  r0 = i.ma_I_B_B_B(v1,13,7)
  v2 = r0
  r0 = i.ma_I_B_B_B(v1,20,7)
  v3 = r0
  r0 = i.ma_I_B_B_B(v1,4,2)
  v4 = r0
  i.b_AJ[v1] = 0
  v5 = 0
  v6 = 0
  r0 = v4
  if r0 == 0 then goto L84 end
  if r0 == 1 then goto L94 end
  if r0 == 2 then goto L101 end
  goto L110
  ::L84::
  v3 = v3 + 1
  v5 = 0
  r0 = 0
  goto L108
  ::L94::
  v2 = v2 + 1
  r0 = 1
  goto L105
  ::L101::
  v2 = v2 + -1
  r0 = -1
  ::L105::
  v5 = r0
  r0 = 2
  ::L108::
  v6 = r0
  ::L110::
  r0,r1,r2,r3,r4,r5,r6,r7,r8 = v0,v2,v3,7,v5,v6,v0,v2,v3
  r6 = i.mb_B_I_I(r6,r7,r8)
  r0 = i.ma_B_I_I_B_B_B_B(r0,r1,r2,r3,r4,r5,r6)
  ::L129::
  r0 = P.byte(bit.tobit(v1 + 1))
  goto L1
  ::L136::
  do return end
end

-- i.java  16015   cq()V
function i.mcq_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,r0,r1,r2,r3,r4
  r0 = i.readFluid(v0.w_B,14,6)
  v1 = r0
  r0 = i.readFluid(v0.w_B,20,6)
  v2 = r0
  r0 = i.readFluid(v0.w_B,47,2)
  r1 = r0
  v3 = r1
  if r0 == 0 then goto L344 end
  if r0 == 1 then goto L64 end
  goto L1012
  ::L64::
  if v2 ~= v0.dA_I then goto L95 end
  v0.ds_I = -1
  v0.dB_I = -1
  i.mf_V_B(v0.w_B)
  v0.x_B = 4
  do return end
  ::L95::
  r0 = i.readFluid(v0.w_B,49,5)
  v4 = P.byte(r0)
  if v0.ds_I == 0 then goto L1012 end
  if math.fmod(v0.ds_I,v4) ~= 0 then goto L1012 end
  v0.ds_I = 0
  r0 = i.readFluid(v0.w_B,26,2)
  r0 = P.byte(r0)
  r1 = r0
  v5 = r1
  if r0 < 0 then goto L1012 end
  r0 = 0
  ::L148::
  r1 = r0
  v6 = r1
  if r0 >= v4 then goto L278 end
  i.mc_V_I_I_B(bit.tobit(v1 - v6),v2,v5)
  v7 = v5
  v8 = v2
  r0 = P.byte(bit.tobit(v7 + 1))
  r1 = r0
  v7 = r1
  if r0 <= 2 then goto L191 end
  v7 = 0
  v8 = v8 + 1
  ::L191::
  r0 = i.ma_I_I_B_B_B(i.water[bit.tobit(v1 - v6)][v8],v7,3,4)
  v9 = r0
  if v8 ~= v0.dA_I then goto L226 end
  if v5 == 2 then goto L243 end
  ::L226::
  if v9 == 12 then goto L270 end
  if v9 == 9 then goto L270 end
  goto L254
  ::L243::
  if v9 == 0 then goto L270 end
  if v9 == 3 then goto L270 end
  ::L254::
  i.ma_V_I_I_B_B_B_B(v0,bit.tobit(v1 - v6),v8,v7,7,3,4)
  ::L270::
  r0 = P.byte(bit.tobit(v6 + 1))
  goto L148
  ::L278::
  if v5 ~= 2 then goto L325 end
  i.writeFluid(v0,v0.w_B,0,47,2)
  i.writeFluid(v0,v0.w_B,0,26,2)
  v2 = v2 + 1
  r0,r1,r2,r3,r4 = v0,v0.w_B,P.byte(v2),20,6
  goto L1009
  ::L325::
  r0,r1,r2 = v0,v0.w_B,P.byte(bit.tobit(v5 + 1))
  r3 = r2
  v5 = r3
  r3,r4 = 26,2
  goto L1009
  ::L344::
  i.writeFluid(v0,v0.w_B,1,47,2)
  r0 = i.readFluid(v0.w_B,49,5)
  v4 = P.byte(r0)
  r0 = i.readFluid(v0.w_B,45,2)
  v5 = P.byte(r0)
  v6 = 0
  if v5 == 0 then goto L568 end
  if v5 ~= 2 then goto L482 end
  ::L396::
  if v1 < v0.dx_I then goto L803 end
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 + 1)][v2] - 80)) >= 0 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 10 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 37 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 34 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 35 then goto L803 end
  v1 = v1 + 1
  goto L396
  ::L482::
  if v1 > v0.dx_I then goto L803 end
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 + 1)][v2] - 80)) >= 0 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 10 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 37 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 34 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 35 then goto L803 end
  v1 = v1 + 1
  goto L482
  ::L568::
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 + 1)][v2] - 80)) >= 0 then goto L718 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 10 then goto L718 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 37 then goto L718 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 34 then goto L718 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 35 then goto L718 end
  ::L640::
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 + 1)][v2] - 80)) >= 0 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 10 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 37 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 34 then goto L803 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 35 then goto L803 end
  v1 = v1 + 1
  goto L640
  ::L718::
  if v6 >= v4 then goto L803 end
  v6 = v6 + 1
  if P.byte(bit.tobit(i.tiles[v1][v2] - 80)) >= 0 then goto L797 end
  if i.tiles[v1][v2] == 10 then goto L797 end
  if i.tiles[v1][v2] == 37 then goto L797 end
  if i.tiles[v1][v2] == 34 then goto L797 end
  if i.tiles[v1][v2] == 35 then goto L797 end
  v6 = v4
  goto L718
  ::L797::
  v1 = v1 + -1
  goto L718
  ::L803::
  if v0.dz_I == 2 then goto L897 end
  if v1 > v0.dx_I then goto L897 end
  ::L819::
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 + 1)][v2] - 80)) >= 0 then goto L897 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 10 then goto L897 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 37 then goto L897 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 34 then goto L897 end
  if i.tiles[bit.tobit(v1 + 1)][v2] == 35 then goto L897 end
  v1 = v1 + 1
  goto L819
  ::L897::
  i.writeFluid(v0,v0.w_B,P.byte(v1),14,6)
  r0 = 1
  ::L912::
  v7 = r0
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 - v7)][v2] - 80)) >= 0 then goto L999 end
  if i.tiles[bit.tobit(v1 - v7)][v2] == 10 then goto L999 end
  if i.tiles[bit.tobit(v1 - v7)][v2] == 37 then goto L999 end
  if i.tiles[bit.tobit(v1 - v7)][v2] == 34 then goto L999 end
  if i.tiles[bit.tobit(v1 - v7)][v2] == 35 then goto L999 end
  r0 = P.byte(bit.tobit(v7 + 1))
  goto L912
  ::L999::
  r0,r1,r2,r3,r4 = v0,v0.w_B,v7,49,5
  ::L1009::
  i.writeFluid(r0,r1,r2,r3,r4)
  ::L1012::
  do return end
end
end
