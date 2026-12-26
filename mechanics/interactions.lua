return function(P)
local a,i=P.a,P.i

-- i.java  8711   a(IIII)B
function i.ma_B_I_I_I_I(v0,v1,v2,v3,v4)
  local v5,r0
  v5 = bit.tobit(v1 + v2)
  if v1 <= 0 then goto L13 end
  if v3 == 0 then goto L22 end
  ::L13::
  if v1 >= v3 then goto L120 end
  if v3 <= 0 then goto L120 end
  ::L22::
  if i.tiles[v5][v4] < 0 then goto L58 end
  if i.tiles[v5][v4] == 31 then goto L58 end
  r0 = i.md_I_I_I(v5,v4)
  if r0 < 0 then goto L120 end
  ::L58::
  v1 = v5
  v5 = bit.tobit(v5 + v2)
  if v1 <= 0 then goto L75 end
  if v3 == 0 then goto L84 end
  ::L75::
  if v1 >= v3 then goto L120 end
  if v3 <= 0 then goto L120 end
  ::L84::
  if i.tiles[v5][v4] < 0 then goto L58 end
  r0 = i.md_I_I_I(v5,v4)
  if r0 >= 0 then goto L58 end
  if i.tiles[v5][v4] == 31 then goto L58 end
  ::L120::
  do return P.byte(v1) end
end

-- i.java  8723   a(II)Z
function i.ma_Z_I_I(v0,v1)
  local v2
  if i.e_AB ~= nil then goto L8 end
  do return 0 end
  ::L8::
  v2 = 0
  ::L10::
  if v2 >= i.e_AB.n then goto L66 end
  if i.e_AB[bit.tobit(v2 + 2)] == v1 then goto L32 end
  goto L60
  ::L32::
  if bit.tobit(i.e_AB[bit.tobit(v2 + 0)] - 1) == v0 then goto L58 end
  if bit.tobit(i.e_AB[bit.tobit(v2 + 1)] + 1) ~= v0 then goto L60 end
  ::L58::
  do return 1 end
  ::L60::
  v2 = v2 + 3
  goto L10
  ::L66::
  do return 0 end
end

-- i.java  8737   bf()V
function i.mbf_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3,r4,r5,r6
  v1 = bit.tobit(v0.mapWidth - 1)
  v2 = 0
  ::L9::
  if v2 >= i.e_AB.n then goto L116 end
  r0 = i.e_AB[bit.tobit(v2 + 2)]
  r1 = r0
  v3 = r1
  if r0 <= 0 then goto L110 end
  v4 = i.e_AB[bit.tobit(v2 + 1)]
  v5 = i.e_AB[bit.tobit(v2 + 0)]
  r0,r1,r2,r3,r4,r5,r6 = i.e_AB,bit.tobit(v2 + 0),v0,v5,-1,0,v3
  r2 = i.ma_B_I_I_I_I(r2,r3,r4,r5,r6)
  r0,r1,r2,r3 = r2,r0,r1,r2
  r1[r2] = P.byte(r3)
  v5 = r0
  r0,r1,r2,r3,r4,r5,r6 = i.e_AB,bit.tobit(v2 + 1),v0,v4,1,v1,v3
  r2 = i.ma_B_I_I_I_I(r2,r3,r4,r5,r6)
  r0,r1,r2,r3 = r2,r0,r1,r2
  r1[r2] = P.byte(r3)
  v4 = r0
  v6 = v5
  ::L89::
  if v6 > v4 then goto L110 end
  r0 = i.mb_Z_I_I(v0,v6,v3)
  v6 = v6 + 1
  goto L89
  ::L110::
  v2 = v2 + 3
  goto L9
  ::L116::
  do return end
end

-- i.java  8755   b(II)Z
function i.mb_Z_I_I(v0,v1,v2)
  local v3,v4,v5,v6,r0
  r0 = i.md_I_I_I(v1,v2)
  v3 = r0
  v4 = 0
  if v3 < 0 then goto L83 end
  if v3 ~= 37 then goto L36 end
  if i.tiles[v1][v2] ~= 43 then goto L36 end
  v4 = 268435456
  ::L36::
  i.mq_V_I_I(v1,v2)
  i.tiles[v1][v2] = P.byte(9)
  i.params[v1][v2] = bit.bor(bit.bor(bit.band(i.params[v1][v2],-264241153),bit.lshift(v3,22)),v4)
  i.md_V_I_I_I(v0,v1,v2,1)
  ::L83::
  if bit.band(v0.playerFlags,16384) ~= 0 then goto L98 end
  r0 = 0
  goto L99
  ::L98::
  r0 = 3
  ::L99::
  v5 = r0
  v6 = i.a_ALg[v5]
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L166 end
  if v0.freezeTicks > 0 then goto L166 end
  if v6.f_I == 40 then goto L166 end
  if v6.f_I == 48 then goto L166 end
  if v6.f_I ~= 47 then goto L158 end
  goto L166
  ::L158::
  i.hurt(v0,0,16,0)
  ::L166::
  if v3 < 0 then goto L172 end
  do return 1 end
  ::L172::
  do return 0 end
end

-- i.java  8778   d(II)I
function i.md_I_I_I(v0,v1)
  local r0
  if i.tiles[v0][v1] >= 0 then goto L12 end
  do return -1 end
  ::L12::
  r0 = i.tiles[v0][v1]
  if r0 == 1 then goto L76 end
  if r0 == 19 then goto L82 end
  if r0 == 43 then goto L82 end
  if r0 == 45 then goto L79 end
  if r0 == 46 then goto L85 end
  if r0 == 49 then goto L88 end
  goto L91
  ::L76::
  do return 34 end
  ::L79::
  do return 35 end
  ::L82::
  do return 37 end
  ::L85::
  do return 36 end
  ::L88::
  do return 39 end
  ::L91::
  do return -1 end
end

-- i.java  8800   bg()V
function i.mbg_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2,r3
  v1 = v0.aM_I
  v2 = i.a_ALa[41]
  r0 = v0.a_Graphics
  r1 = r0
  v3 = r1
  P.setColor(r0,2496263)
  P.fillRect(v3,0,0,240,320)
  r0 = v1
  if r0 == 0 then goto L919 end
  if r0 == 1 then goto L787 end
  if r0 == 2 then goto L573 end
  if r0 == 3 then goto L376 end
  if r0 == 4 then goto L181 end
  if r0 == 5 then goto L76 end
  goto L1014
  ::L76::
  if v0.bd_I ~= 0 then goto L181 end
  if bit.band(v0.u_B,32) == 0 then goto L162 end
  P.drawImage(v3,i.a_AAImage[5][0],200,237,0)
  if v1 ~= 5 then goto L162 end
  r0 = i.a_ALa[9]
  r1 = r0
  v6 = r1
  r0 = a.ma_I_I(r0,0)
  v7 = r0
  if i.tick >= bit.tobit(v7 * 2) then goto L162 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(v6,v3,0,bit.tobit(i.tick * 2),200,237,0,0,0)
  ::L162::
  P.drawImage(v3,i.a_AAImage[28][0],180,254,0)
  ::L181::
  if v1 ~= 4 then goto L201 end
  r0 = bit.tobit(-100 + bit.tobit(i.tick * 10))
  r1 = r0
  v4 = r1
  if r0 <= 0 then goto L204 end
  ::L201::
  v4 = 0
  ::L204::
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALg[0].a_La,v3,12,0,bit.tobit(7 + v4),243,0,0,0)
  a.mb_V_Graphics_String_I_I_I(v2,v3,i.a_AString[44],120,243,17)
  r0 = P.valueOf(v0.bd_I)
  v6 = r0
  a.mb_V_Graphics_String_I_I_I(v2,v3,v6,120,255,17)
  if v0.bc_I ~= 0 then goto L376 end
  if bit.band(v0.u_B,16) == 0 then goto L357 end
  P.drawImage(v3,i.a_AAImage[5][0],200,179,0)
  if v1 ~= 4 then goto L357 end
  r0 = i.a_ALa[9]
  r1 = r0
  v7 = r1
  r0 = a.ma_I_I(r0,0)
  v8 = r0
  if i.tick >= bit.tobit(v8 * 2) then goto L357 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(v7,v3,0,bit.arshift(i.tick,1),200,179,0,0,0)
  ::L357::
  P.drawImage(v3,i.a_AAImage[28][0],180,196,0)
  ::L376::
  if v1 ~= 3 then goto L396 end
  r0 = bit.tobit(-100 + bit.tobit(i.tick * 10))
  r1 = r0
  v4 = r1
  if r0 <= 0 then goto L399 end
  ::L396::
  v4 = 0
  ::L399::
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALg[0].a_La,v3,10,0,bit.tobit(7 + v4),189,0,0,0)
  a.mb_V_Graphics_String_I_I_I(v2,v3,i.a_AString[43],120,185,17)
  r0 = P.valueOf(v0.bc_I)
  v6 = r0
  a.mb_V_Graphics_String_I_I_I(v2,v3,v6,120,197,17)
  if v0.bb_I ~= v0.ba_I then goto L573 end
  if bit.band(v0.u_B,8) == 0 then goto L554 end
  P.drawImage(v3,i.a_AAImage[5][0],200,121,0)
  if v1 ~= 3 then goto L554 end
  r0 = i.a_ALa[9]
  r1 = r0
  v7 = r1
  r0 = a.ma_I_I(r0,0)
  v8 = r0
  if i.tick >= bit.tobit(v8 * 2) then goto L554 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(v7,v3,0,bit.arshift(i.tick,1),200,121,0,0,0)
  ::L554::
  P.drawImage(v3,i.a_AAImage[28][0],180,138,0)
  ::L573::
  if v1 ~= 2 then goto L593 end
  r0 = bit.tobit(-100 + bit.tobit(i.tick * 10))
  r1 = r0
  v4 = r1
  if r0 <= 0 then goto L596 end
  ::L593::
  v4 = 0
  ::L596::
  r0,r1 = i.a_ALa,3
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v3,0,bit.tobit(7 + v4),127,0,0,0)
  a.mb_V_Graphics_String_I_I_I(v2,v3,i.a_AString[114],120,127,17)
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,v0.bb_I)
  r0 = P.append(r0,"/")
  r0 = P.append(r0,v0.ba_I)
  r0 = P.toString(r0)
  v6 = r0
  a.mb_V_Graphics_String_I_I_I(v2,v3,v6,120,139,17)
  if v0.gems ~= v0.aY_I then goto L787 end
  if bit.band(v0.u_B,4) == 0 then goto L769 end
  P.drawImage(v3,i.a_AAImage[5][0],200,63,0)
  if v1 ~= 2 then goto L769 end
  r0 = i.a_ALa[9]
  r1 = r0
  v7 = r1
  r0 = a.ma_I_I(r0,0)
  v8 = r0
  if i.tick >= bit.arshift(v8,1) then goto L769 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(v7,v3,0,bit.tobit(i.tick * 2),200,63,0,0,0)
  ::L769::
  P.drawImage(v3,i.a_AAImage[28][0],180,80,0)
  ::L787::
  if v1 ~= 1 then goto L807 end
  r0 = bit.tobit(-100 + bit.tobit(i.tick * 10))
  r1 = r0
  v4 = r1
  if r0 <= 0 then goto L810 end
  ::L807::
  v4 = 0
  ::L810::
  r0,r1 = i.a_ALa,2
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v3,0,bit.tobit(7 + v4),69,0,0,0)
  a.mb_V_Graphics_String_I_I_I(v2,v3,i.a_AString[109],120,69,17)
  if v1 ~= 1 then goto L870 end
  r0 = bit.arshift(i.tick,1)
  r1 = r0
  v7 = r1
  if r0 <= v0.gems then goto L876 end
  ::L870::
  v7 = v0.gems
  ::L876::
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,v7)
  r0 = P.append(r0,"/")
  r0 = P.append(r0,v0.aY_I)
  r0 = P.toString(r0)
  v6 = r0
  a.mb_V_Graphics_String_I_I_I(v2,v3,v6,120,81,17)
  ::L919::
  if v1 ~= 0 then goto L957 end
  r0 = bit.tobit(-100 + bit.tobit(i.tick * 10))
  r1 = r0
  v4 = r1
  v5 = bit.tobit(r0 - 240)
  if v4 <= 0 then goto L949 end
  v4 = 0
  ::L949::
  if v5 <= 0 then goto L963 end
  goto L960
  ::L957::
  v4 = 0
  ::L960::
  v5 = 0
  ::L963::
  a.ma_V_Graphics_String_I_I_I(v2,v3,i.a_AString[i.g_AAI[v0.worldId][v0.levelId]],bit.tobit(120 + v4),10,17)
  a.ma_V_Graphics_String_I_I_I(v2,v3,i.a_AString[41],bit.tobit(120 + v5),25,17)
  ::L1014::
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.a_AString
  if v0.aM_I ~= 5 then goto L1040 end
  r3 = 98
  goto L1042
  ::L1040::
  r3 = 53
  ::L1042::
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2[r3],5,318,36)
  do return end
end

-- i.java  8954   a([BI)I
function i.ma_I_AB_I(v0,v1)
  do return bit.bor(bit.band(v0[v1],255),bit.lshift(bit.band(v0[bit.tobit(v1 + 1)],255),8)) end
end

-- i.java  8958   b([BI)I
function i.mb_I_AB_I(v0,v1)
  do return bit.bor(bit.bor(bit.bor(bit.band(v0[v1],255),bit.lshift(bit.band(v0[bit.tobit(v1 + 1)],255),8)),bit.lshift(bit.band(v0[bit.tobit(v1 + 2)],255),16)),bit.lshift(bit.band(v0[bit.tobit(v1 + 3)],255),24)) end
end

-- i.java  8962   e(II)I
function i.me_I_I_I(v0,v1)
  local v2,r0,r1
  r0 = i.ma_I_AB_I(i.i_AB,v0)
  r1 = r0
  v2 = r1
  r0 = bit.tobit(r0 + v1)
  r1 = r0
  v2 = r1
  if r0 >= 0 then goto L18 end
  v2 = 0
  ::L18::
  i.i_AB[v0] = P.byte(P.byte(bit.band(v2,255)))
  i.i_AB[bit.tobit(v0 + 1)] = P.byte(P.byte(bit.band(bit.arshift(v2,8),255)))
  do return v2 end
end

-- i.java  8973   bh()V
function i.mbh_V(v0)
  local v1
  v1 = 0
  ::L2::
  if v1 >= v0.X_I then goto L52 end
  i.ma_V_I_I_I_I(v0,v0.worldId,v0.levelId,bit.band(i.d_AB[bit.lshift(v1,1)],255),bit.band(i.d_AB[bit.tobit(bit.lshift(v1,1) + 1)],255))
  v1 = v1 + 1
  goto L2
  ::L52::
  do return end
end

-- i.java  8979   d()I
function i.md_I(v0)
  local r0
  r0 = i.me_I_I_I(4,v0.gems)
  do return r0 end
end

-- i.java  8983   e()I
function i.me_I(v0)
  local r0
  r0 = i.me_I_I_I(6,v0.bb_I)
  do return r0 end
end
end
