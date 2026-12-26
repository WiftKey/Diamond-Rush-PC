return function(P)
local a,i=P.a,P.i

-- i.java  3932   a(I)I
function i.ma_I_I(v0)
  local r0
  r0 = v0
  if r0 == 0 then goto L112 end
  if r0 == 1 then goto L202 end
  if r0 == 2 then goto L176 end
  if r0 == 3 then goto L189 end
  if r0 == 4 then goto L144 end
  if r0 == 14 then goto L160 end
  if r0 == 15 then goto L147 end
  if r0 == 16 then goto L173 end
  if r0 == 20 then goto L115 end
  if r0 == 22 then goto L118 end
  if r0 == 23 then goto L131 end
  goto L205
  ::L112::
  do return 42 end
  ::L115::
  do return 43 end
  ::L118::
  i.a_ALa[45].b_I = 0
  do return 45 end
  ::L131::
  i.a_ALa[45].b_I = 1
  do return 45 end
  ::L144::
  do return 56 end
  ::L147::
  i.a_ALa[57].b_I = 0
  do return 57 end
  ::L160::
  i.a_ALa[57].b_I = 1
  do return 57 end
  ::L173::
  do return 58 end
  ::L176::
  i.a_ALa[59].b_I = 0
  do return 59 end
  ::L189::
  i.a_ALa[59].b_I = 1
  do return 59 end
  ::L202::
  do return 60 end
  ::L205::
  do return -1 end
end

-- i.java  3980   a(IIIIZ)V
function i.ma_V_I_I_I_I_Z(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,v10,v11,v12,v13,r0,r1,r2,r3
  v6 = nil
  v9 = 0
  v10 = 0
  v6 = i.b_Graphics
  v7 = i.cC_I
  v8 = i.cD_I
  v9 = math.fmod(v1,v7)
  v10 = math.fmod(v2,v8)
  v0.by_I = bit.tobit(v10 - 24)
  v0.bH_I = bit.tobit(P.div(v2,24) - 1)
  v11 = v2
  ::L58::
  if v11 > v4 then goto L1032 end
  v0.bx_I = bit.tobit(v9 - 24)
  v0.bG_I = bit.tobit(P.div(v1,24) - 1)
  r0 = v0
  r1 = r0
  r0.by_I = bit.tobit(r1.by_I + 24)
  r0 = v0
  r1 = r0
  r0.bH_I = bit.tobit(r1.bH_I + 1)
  if v0.by_I < v8 then goto L119 end
  v0.by_I = 0
  ::L119::
  v12 = v1
  ::L122::
  if v12 > v3 then goto L1026 end
  r0 = v0
  r1 = r0
  r0.bx_I = bit.tobit(r1.bx_I + 24)
  r0 = v0
  r1 = r0
  r0.bG_I = bit.tobit(r1.bG_I + 1)
  if v0.bx_I < v7 then goto L163 end
  v0.bx_I = 0
  ::L163::
  if v0.bG_I < 0 then goto L1020 end
  if v0.bG_I >= v0.mapWidth then goto L1020 end
  if v0.bH_I < 0 then goto L1020 end
  if v0.bH_I < v0.mapHeight then goto L202 end
  goto L1020
  ::L202::
  v0.bI_I = i.tiles[v0.bG_I][v0.bH_I]
  v0.bJ_I = bit.band(i.layer[v0.bG_I][v0.bH_I],255)
  if v0.bI_I >= 80 then goto L276 end
  if v5 ~= 0 then goto L276 end
  P.drawImage(v6,i.a_AAImage[8][0],v0.bx_I,v0.by_I,0)
  ::L276::
  if v0.bJ_I <= -1 then goto L459 end
  if v0.bJ_I >= 38 then goto L459 end
  r0 = v0.bJ_I
  if r0 == 4 then goto L340 end
  if r0 == 15 then goto L389 end
  if r0 == 16 then goto L417 end
  if r0 == 27 then goto L365 end
  goto L459
  ::L340::
  v0.aE_I = 20
  v0.aF_I = 7
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.bO_I = r3
  r0.bN_I = r1
  goto L459
  ::L365::
  v0.aE_I = 21
  v0.aF_I = 0
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.bO_I = r3
  r0.bN_I = r1
  goto L459
  ::L389::
  if v0.ce_I ~= 0 then goto L459 end
  v0.aE_I = 14
  r0,r1 = v0,bit.tobit(0 + P.div(bit.tobit(v0.ce_I * 5),10))
  goto L456
  ::L417::
  if v0.ce_I ~= 9 then goto L459 end
  v0.aE_I = 15
  v0.aF_I = bit.tobit(4 - P.div(bit.tobit(v0.ce_I * 5),10))
  if v0.aF_I >= 0 then goto L459 end
  r0,r1 = v0,0
  ::L456::
  r0.aF_I = r1
  ::L459::
  if v0.aE_I == -1 then goto L585 end
  if i.a_AAImage[v0.aE_I] ~= nil then goto L525 end
  r0,r1 = i.a_ALa,v0.aE_I
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v6,v0.aF_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I,0,0)
  goto L565
  ::L525::
  P.drawImage(v6,i.a_AAImage[v0.aE_I][v0.aF_I],bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I)
  ::L565::
  v0.bP_I = 0
  v0.aE_I = -1
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.bO_I = r3
  r0.bN_I = r1
  ::L585::
  if v0.bI_I == -1 then goto L1006 end
  if v5 ~= 0 then goto L1006 end
  r0 = P.byte(bit.tobit(v0.bI_I - 80))
  r1 = r0
  v13 = r1
  if r0 < 0 then goto L623 end
  v0.aG_I = 0
  r0,r1 = v0,v13
  goto L877
  ::L623::
  r0 = v0.bI_I
  if r0 == 0 then goto L765 end
  if r0 == 1 then goto L702 end
  if r0 == 10 then goto L676 end
  if r0 == 34 then goto L810 end
  if r0 == 35 then goto L840 end
  goto L880
  ::L676::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[16],v6,0,v0.bx_I,v0.by_I,0,0,0)
  goto L880
  ::L702::
  if i.offsets[v0.bG_I][v0.bH_I] ~= 0 then goto L880 end
  if i.water == nil then goto L740 end
  if i.water[v0.bG_I][v0.bH_I] ~= 0 then goto L880 end
  ::L740::
  i.maA_V(v0)
  r0 = v0
  r1 = r0
  r0.aH_I = bit.tobit(r1.aH_I - v0.bR_I)
  v0.bO_I = 0
  goto L880
  ::L765::
  if i.offsets[v0.bG_I][v0.bH_I] ~= 0 then goto L880 end
  if i.water == nil then goto L803 end
  if i.water[v0.bG_I][v0.bH_I] ~= 0 then goto L880 end
  ::L803::
  i.maA_V(v0)
  goto L880
  ::L810::
  if v0.ce_I ~= 9 then goto L880 end
  v0.aG_I = 14
  r0,r1 = v0,bit.tobit(0 + P.div(bit.tobit(v0.ce_I * 5),10))
  goto L877
  ::L840::
  if v0.ce_I ~= 0 then goto L880 end
  v0.aG_I = 15
  v0.aH_I = bit.tobit(4 - P.div(bit.tobit(v0.ce_I * 5),10))
  if v0.aH_I >= 0 then goto L880 end
  r0,r1 = v0,0
  ::L877::
  r0.aH_I = r1
  ::L880::
  if v0.aG_I == -1 then goto L1006 end
  if i.a_AAImage[v0.aG_I] ~= nil then goto L946 end
  r0,r1 = i.a_ALa,v0.aG_I
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v6,v0.aH_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I,0,0)
  goto L986
  ::L946::
  P.drawImage(v6,i.a_AAImage[v0.aG_I][v0.aH_I],bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I)
  ::L986::
  v0.aG_I = -1
  v0.bP_I = 0
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.bO_I = r3
  r0.bN_I = r1
  ::L1006::
  if v0.i_B ~= 2 then goto L1020 end
  i.md_V_Graphics(v0,v6)
  ::L1020::
  v12 = v12 + 24
  goto L122
  ::L1026::
  v11 = v11 + 24
  goto L58
  ::L1032::
  do return end
end
end
