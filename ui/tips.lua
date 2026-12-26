return function(P)
local a,i=P.a,P.i

-- i.java  16759   f(II)I
function i.mf_I_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,r0
  v3 = 0
  v4 = 1
  v5 = 0
  v6 = v0.dz_I
  v7 = 0
  ::L17::
  v8 = 0
  ::L20::
  if i.water[bit.tobit(v1 + v6)][bit.tobit(v2 - 1)] == 0 then goto L49 end
  if P.byte(bit.tobit(i.tiles[v1][v2] - 80)) >= 0 then goto L97 end
  ::L49::
  if i.tiles[v1][v2] == 10 then goto L97 end
  if i.tiles[v1][v2] == 37 then goto L97 end
  if i.tiles[v1][v2] == 34 then goto L97 end
  if i.tiles[v1][v2] ~= 35 then goto L105 end
  ::L97::
  v1 = bit.tobit(v1 + v6)
  goto L20
  ::L105::
  r0 = 0
  ::L106::
  v5 = r0
  if P.byte(bit.tobit(i.tiles[bit.tobit(v1 + v5)][v2] - 80)) >= 0 then goto L258 end
  if i.tiles[bit.tobit(v1 + v5)][v2] == 10 then goto L258 end
  if i.tiles[bit.tobit(v1 + v5)][v2] == 37 then goto L258 end
  if i.tiles[bit.tobit(v1 + v5)][v2] == 34 then goto L258 end
  if i.tiles[bit.tobit(v1 + v5)][v2] == 35 then goto L258 end
  if v4 == 0 then goto L237 end
  v4 = 0
  r0 = i.ma_B_I_I_B_B_B_B(v0,v1,v2,8,-2,2,0)
  v3 = r0
  i.writeFluid(v0,v3,5,28,3)
  i.writeFluid(v0,v3,P.byte(v1),14,6)
  i.writeFluid(v0,v3,P.byte(v2),20,6)
  ::L237::
  i.ma_V_I_I_B_B_B_B(v0,bit.tobit(v1 + v5),v2,2,v3,0,3)
  r0 = bit.tobit(v5 + v6)
  goto L106
  ::L258::
  r0 = math.abs(v5)
  v5 = r0
  v7 = bit.tobit(v7 + v5)
  v2 = v2 + 1
  ::L275::
  if i.water[v1][v2] ~= 0 then goto L17 end
  v1 = bit.tobit(v1 + v6)
  if v8 >= v5 then goto L309 end
  if v1 < 0 then goto L309 end
  if v1 ~= v0.mapWidth then goto L329 end
  ::L309::
  if v7 <= 0 then goto L326 end
  i.writeFluid(v0,v3,P.byte(v7),7,7)
  ::L326::
  do return v7 end
  ::L329::
  v8 = v8 + 1
  goto L275
end

-- i.java  16821   u(II)V
function i.mu_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,r0,r1,r2,r3,r4,r5
  v0.ds_I = 0
  v3 = 0
  if v0.dz_I <= 1 then goto L26 end
  r0,r1 = i.water[v1],bit.tobit(v2 - 1)
  goto L37
  ::L26::
  r0,r1 = i.water[bit.tobit(v1 + v0.dz_I)],v2
  ::L37::
  v3 = r0[r1]
  r0,r1,r2,r3,r4 = v0,v3,2,0,3
  r1 = i.ma_I_I_B_B_B(r1,r2,r3,r4)
  r0.w_B = P.byte(r1)
  i.writeFluid(v0,v0.w_B,0,47,2)
  r0 = i.readFluid(v0.w_B,7,7)
  v4 = r0
  v5 = 0
  v6 = 0
  v7 = 0
  v8 = 0
  v9 = 0
  r0 = v0.dz_I
  if r0 == 2 then goto L112 end
  goto L143
  ::L112::
  v5 = 0
  v6 = v1
  v7 = v2
  v8 = v4
  v9 = bit.tobit(v2 - 1)
  r0,r1,r2 = v0,v0,-1
  r1,r2,r3 = r2,r1,r2
  r2.dy_I = r3
  r0.dx_I = r1
  goto L198
  ::L143::
  v5 = v0.dz_I
  v6 = bit.tobit(v1 + v5)
  if v5 >= 0 then goto L164 end
  r0 = 1
  goto L165
  ::L164::
  r0 = 2
  ::L165::
  v5 = r0
  v7 = bit.tobit(v2 + 1)
  r0,r1,r2,r3 = v4,v0,v6,v7
  r1 = i.mf_I_I_I(r1,r2,r3)
  v8 = bit.tobit(r0 - r1)
  v9 = v2
  v0.dx_I = v1
  v0.dy_I = v2
  ::L198::
  i.writeFluid(v0,v0.w_B,P.byte(v5),45,2)
  v0.dA_I = v7
  r0 = i.ma_B_B_B_B_B(v0,P.byte(v8),P.byte(v6),P.byte(v9),P.byte(v5))
  r0 = i.mb_B_I_I(v0,v6,v9)
  v10 = r0
  i.ma_V_B_B_B_B(v0,v10,2,0,4)
  v0.x_B = 1
  r0 = v0.dz_I
  if r0 == -1 then goto L314 end
  if r0 == 1 then goto L302 end
  if r0 == 2 then goto L292 end
  goto L331
  ::L292::
  r0,r1,r2,r3,r4,r5 = v0,v6,v2,3,0,0
  goto L324
  ::L302::
  r0,r1,r2,r3,r4 = v0,bit.tobit(v6 - 1),v2,14,-1
  goto L323
  ::L314::
  r0,r1,r2,r3,r4 = v0,bit.tobit(v6 + 1),v2,11,1
  ::L323::
  r5 = 2
  ::L324::
  r0 = i.ma_B_I_I_B_B_B_B(r0,r1,r2,r3,r4,r5,v10)
  v10 = r0
  ::L331::
  i.writeFluid(v0,v10,6,28,3)
  v0.dz_I = 0
  do return end
end

-- i.java  16914   v(II)V
function i.mv_V_I_I(v0,v1,v2)
  local v3,r0,r1
  r0 = i.ma_B_I_I_B(v0,v1,v2,2)
  r1 = r0
  v3 = r1
  if r0 <= 0 then goto L26 end
  i.tiles[v1][v2] = P.byte(-1)
  i.ms_V_I_I(v0,v1,v2)
  ::L26::
  do return end
end

-- i.java  16921   b(La;I)I
function i.mb_I_La_I(v0,v1)
  local v2
  v2 = bit.tobit(bit.lshift(v1,2) + 3)
  do return bit.band(v0.c_AB[v2],255) end
end

-- i.java  16926   c(La;I)I
function i.mc_I_La_I(v0,v1)
  local v2
  v2 = bit.tobit(bit.lshift(v1,2) + 2)
  do return bit.band(v0.c_AB[v2],255) end
end

-- i.java  16931   A(I)V
function i.mA_V_I(v0)
  P.display.tipIndex=v0
  local v1,v2,v3,v4,v5,r0,r1,r2,r3
  if v0 > 5 then goto L15 end
  r0 = i.ma_La_String_I("/tips.f",v0)
  goto L16
  ::L15::
  r0 = nil
  ::L16::
  i.a_La = r0
  r0 = {}
  r1 = r0
  r2,r3 = "/tipst.f",0
  r2 = i.ma_AB_String_I(r2,r3)
  P.initByteArrayInputStream(r1,r2)
  r1 = r0
  v1 = r1
  r0 = P.read(r0)
  v2 = r0
  v0 = math.fmod(v0,v2)
  v3 = P.array(0,bit.tobit(bit.tobit(v2 + 1) * 2))
  r0 = P.read(v1,v3)
  r0 = i.ma_I_AB_I(v3,bit.lshift(v0,1))
  v4 = r0
  r0 = i.ma_I_AB_I(v3,bit.lshift(bit.tobit(v0 + 1),1))
  v5 = r0
  r0 = P.skip(v1,v4)
  i.f_AB = P.array(0,bit.tobit(v5 - v4))
  r0 = P.read(v1,i.f_AB)
  do return end
end

-- i.java  16949   cr()V
function i.mcr_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10
  i.a_ALa[41].e_I = 5
  v1 = 0
  r0,r1 = i.f_AB,0
  v1 = v1 + 1
  v2 = r0[r1]
  v0.Q_Z = 0
  r0 = v0.a_Graphics
  r1 = r0
  v3 = r1
  P.setColor(r0,798521)
  P.fillRoundRect(v3,20,60,200,200,8,8)
  P.setColor(v3,13540096)
  P.drawRoundRect(v3,20,60,200,200,8,8)
  v4 = 0
  v5 = 1
  v6 = 0
  ::L90::
  if v6 > v2 then goto L337 end
  if v6 ~= v2 then goto L135 end
  if v5 == 0 then goto L134 end
  v5 = 0
  v6 = -1
  v1 = 1
  v4 = v4 + -4
  v4 = bit.tobit(60 + bit.arshift(bit.tobit(200 - v4),1))
  goto L331
  ::L134::
  do return end
  ::L135::
  r0,r1 = i.f_AB,v1
  v1 = v1 + 1
  r0 = r0[r1]
  r1 = r0
  v7 = r1
  if r0 ~= 0 then goto L238 end
  v1 = v1 + 2
  v1 = v1 + 2
  r0 = i.ma_I_AB_I(i.f_AB,v1)
  v10 = r0
  v1 = v1 + 2
  v11 = v1
  v1 = bit.tobit(v1 + v10)
  r0,r1 = i.f_AB,v1
  v1 = v1 + 1
  v12 = r0[r1]
  v13 = v1
  v1 = bit.tobit(v1 + v12)
  v4 = v4 + -3
  r0,r1,r2,r3,r4,r5,r6 = v4,v0,v3,i.f_AB,i.a_ALa[41],v11,v10
  if v5 == 0 then goto L222 end
  r7 = -1
  goto L224
  ::L222::
  r7 = v4
  ::L224::
  r8,r9,r10 = i.a_La,v13,192
  do
  local translated=require("localization.captions").tip(P,v3,P.pack(i.f_AB,v11,v10),r7)
  r1 = translated or i.ma_I_Graphics_AB_La_I_I_I_La_I_I(r1,r2,r3,r4,r5,r6,r7,r8,r9,r10)
  end
  goto L325
  ::L238::
  v1 = v1 + 2
  v1 = v1 + 2
  r0,r1 = i.f_AB,v1
  v1 = v1 + 1
  v10 = bit.band(r0[r1],255)
  if i.a_La == nil then goto L328 end
  if v5 ~= 0 then goto L306 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_La,v3,v10,bit.arshift(bit.band(bit.tobit(240 - i.a_La.c_AB[bit.tobit(bit.lshift(v10,2) + 2)]),255),1),v4,0,0,0)
  ::L306::
  r0,r1 = v4,bit.band(i.a_La.c_AB[bit.tobit(bit.lshift(v10,2) + 3)],255)
  ::L325::
  v4 = bit.tobit(r0 + r1)
  ::L328::
  v4 = v4 + 4
  ::L331::
  v6 = v6 + 1
  goto L90
  ::L337::
  do return end
end
end
