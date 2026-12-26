return function(P)
local a,i=P.a,P.i

-- i.java  4799   Y()V
function i.mY_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,r0,r1,r2,r3,r4,r5,r6
  v1 = bit.tobit(v0.cameraY - 24)
  v2 = bit.tobit(v0.cameraY + 320)
  v3 = v0.cameraX
  v4 = bit.tobit(v0.cameraX + P.viewWidth)
  r0,r1,r2 = bit.arshift(i.tick,1),i.a_ALa[2],1
  r1 = a.ma_I_I(r1,r2)
  v5 = math.fmod(r0,r1)
  v6 = 0
  ::L52::
  if v6 >= i.e_AB.n then goto L539 end
  v7 = 0
  r0 = i.e_AB[bit.tobit(v6 + 2)]
  r1 = r0
  v8 = r1
  r0 = bit.tobit(r0 * 24)
  r1 = r0
  v9 = r1
  if r0 <= v1 then goto L533 end
  if v9 >= v2 then goto L533 end
  v10 = i.e_AB[bit.tobit(v6 + 0)]
  v11 = i.e_AB[bit.tobit(v6 + 1)]
  v12 = bit.tobit(v10 * 24)
  v13 = bit.tobit(bit.tobit(v11 * 24) + 24)
  if v12 < v3 then goto L141 end
  if v12 <= v4 then goto L167 end
  ::L141::
  if v13 < v3 then goto L154 end
  if v13 <= v4 then goto L167 end
  ::L154::
  if v12 > v3 then goto L533 end
  if v13 < v4 then goto L533 end
  ::L167::
  v14 = bit.tobit(v12 - v3)
  r0 = v10
  if v10 == 0 then goto L184 end
  r1 = -1
  goto L185
  ::L184::
  r1 = 0
  ::L185::
  v15 = bit.tobit(r0 + r1)
  v16 = 1
  if i.tiles[v15][v8] ~= 48 then goto L278 end
  if bit.band(i.params[v15][v8],8) == 0 then goto L278 end
  v14 = v14 + -12
  v16 = 0
  if bit.band(i.params[v15][bit.tobit(v8 + 1)],7) ~= 3 then goto L261 end
  v7 = P.neg(i.offsets[v15][bit.tobit(v8 + 1)])
  goto L278
  ::L261::
  v14 = bit.tobit(v14 - P.neg(i.offsets[v15][bit.tobit(v8 + 1)]))
  ::L278::
  v17 = bit.tobit(v13 - v3)
  r0 = v11
  if v11 >= bit.tobit(v0.mapWidth - 1) then goto L301 end
  r1 = 1
  goto L302
  ::L301::
  r1 = 0
  ::L302::
  v15 = bit.tobit(r0 + r1)
  v18 = 1
  if i.tiles[v15][v8] ~= 48 then goto L395 end
  if bit.band(i.params[v15][v8],8) == 0 then goto L395 end
  v17 = v17 + 12
  v18 = 0
  if bit.band(i.params[v15][bit.tobit(v8 + 1)],7) ~= 3 then goto L378 end
  v7 = P.neg(i.offsets[v15][bit.tobit(v8 + 1)])
  goto L395
  ::L378::
  v17 = bit.tobit(v17 + P.neg(i.offsets[v15][bit.tobit(v8 + 1)]))
  ::L395::
  v19 = bit.tobit(bit.tobit(bit.tobit(v9 - v0.cameraY) + 10) + v7)
  P.setColor(v0.a_Graphics,1820159)
  P.drawWorldLine(v0.a_Graphics,v14,v19,v17,v19)
  v19 = v19 + 2
  P.drawWorldLine(v0.a_Graphics,v14,v19,v17,v19)
  v19 = v19 + -1
  P.setColor(v0.a_Graphics,14153215)
  P.drawWorldLine(v0.a_Graphics,v14,v19,v17,v19)
  if v16 == 0 then goto L506 end
  r0,r1,r2,r3,r4,r5,r6 = i.a_ALa[2],v0.a_Graphics,1,v5,v14,v19,1
  goto L528
  ::L506::
  if v18 == 0 then goto L533 end
  r0,r1,r2,r3,r4,r5,r6 = i.a_ALa[2],v0.a_Graphics,1,v5,v17,v19,0
  ::L528::
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,r3,r4,r5,r6,0,0)
  ::L533::
  v6 = v6 + 3
  goto L52
  ::L539::
  do return end
end

-- i.java  4885   Z()V
function i.mZ_V(v0)
  local v1,v2,v3,v4,r0,r1
  r0 = i.params[v0.bG_I][v0.bH_I]
  r1 = r0
  v1 = r1
  if bit.band(r0,8) ~= 0 then goto L126 end
  i.b_La = i.a_ALa[32]
  v2 = bit.band(v1,7)
  if bit.band(v1,16) ~= 0 then goto L46 end
  r0 = 1
  goto L47
  ::L46::
  r0 = 0
  ::L47::
  r1 = r0
  v3 = r1
  if r0 == 0 then goto L57 end
  if v2 == 2 then goto L66 end
  ::L57::
  if v3 ~= 0 then goto L71 end
  if v2 ~= 4 then goto L71 end
  ::L66::
  r0,r1 = v0,2
  goto L81
  ::L71::
  r0 = v0
  if v3 == 0 then goto L80 end
  r1 = 1
  goto L81
  ::L80::
  r1 = 0
  ::L81::
  r0.bL_I = r1
  v4 = i.offsets[v0.bG_I][v0.bH_I]
  v0.bN_I = bit.tobit(v4 * i.g_AB[v2])
  v0.bO_I = bit.tobit(v4 * i.g_AB[bit.tobit(v2 + 8)])
  ::L126::
  do return end
end

-- i.java  4908   aa()V
function i.maa_V(v0)
  if bit.band(i.params[v0.bG_I][v0.bH_I],7) ~= 1 then goto L64 end
  if bit.band(i.layer[v0.bG_I][v0.bH_I],255) ~= 35 then goto L64 end
  v0.bN_I = 0
  v0.bO_I = i.offsets[v0.bG_I][v0.bH_I]
  ::L64::
  do return end
end

-- i.java  4915   ab()V
function i.mab_V(v0)
  local r0,r1,r2,r3,r4,r5
  i.b_La = i.a_ALa[30]
  v0.bK_I = 1
  r0,r1,r2,r3,r4,r5 = v0,i.b_La,1,i.tick,i.b_La,1
  r4 = i.ma_I_La_I(r4,r5)
  r3 = math.fmod(r3,r4)
  r1 = i.ma_I_La_I_I(r1,r2,r3)
  r0.bL_I = r1
  do return end
end

-- i.java  4921   ac()V
function i.mac_V(v0)
  local v1,v2,r0,r1,r2,r3
  v1 = bit.band(i.params[v0.bG_I][v0.bH_I],7)
  i.b_La = i.a_ALa[29]
  if bit.band(i.params[v0.bG_I][v0.bH_I],8) ~= 0 then goto L140 end
  r0 = v1
  if r0 == 1 then goto L76 end
  if r0 == 2 then goto L81 end
  if r0 == 4 then goto L86 end
  goto L91
  ::L76::
  r0,r1 = v0,2
  goto L88
  ::L81::
  r0,r1 = v0,1
  goto L88
  ::L86::
  r0,r1 = v0,0
  ::L88::
  r0.bL_I = r1
  ::L91::
  v0.bN_I = bit.tobit(i.offsets[v0.bG_I][v0.bH_I] * i.g_AB[v1])
  r0,r1 = v0,bit.tobit(i.offsets[v0.bG_I][v0.bH_I] * i.g_AB[bit.tobit(8 + v1)])
  goto L261
  ::L140::
  r0 = v1
  if r0 == 1 then goto L172 end
  if r0 == 2 then goto L178 end
  if r0 == 4 then goto L184 end
  goto L190
  ::L172::
  r0,r1 = v0,14
  goto L187
  ::L178::
  r0,r1 = v0,13
  goto L187
  ::L184::
  r0,r1 = v0,12
  ::L187::
  r0.bK_I = r1
  ::L190::
  r0,r1,r2,r3 = v0,i.b_La,v0.bK_I,i.offsets[v0.bG_I][v0.bH_I]
  r1 = i.ma_I_La_I_I(r1,r2,r3)
  r0.bL_I = r1
  v2 = bit.tobit(bit.tobit(i.b_La.b_AS[v0.bK_I] + v0.bL_I) * 5)
  v0.bN_I = i.b_La.f_AB[bit.tobit(v2 + 2)]
  r0,r1 = v0,i.b_La.f_AB[bit.tobit(v2 + 3)]
  ::L261::
  r0.bO_I = r1
  do return end
end

-- i.java  4985   ad()V
function i.mad_V(v0)
  local v1,v2,v3,r0,r1
  i.b_La = i.a_ALa[29]
  v0.bK_I = bit.band(i.params[v0.bG_I][v0.bH_I],31)
  if v0.bK_I == 8 then goto L47 end
  if v0.bK_I ~= 9 then goto L100 end
  ::L47::
  v0.bL_I = 0
  v1 = bit.tobit(bit.tobit(i.b_La.b_AS[v0.bK_I] + 0) * 5)
  v0.bN_I = i.b_La.f_AB[bit.tobit(v1 + 2)]
  r0,r1 = v0,P.neg(i.offsets[v0.bG_I][v0.bH_I])
  goto L178
  ::L100::
  v1 = bit.arshift(bit.band(i.params[v0.bG_I][v0.bH_I],8160),5)
  r0 = i.ma_I_La_I_I(i.b_La,v0.bK_I,v1)
  v2 = r0
  v0.bL_I = v2
  v3 = bit.tobit(bit.tobit(i.b_La.b_AS[v0.bK_I] + v2) * 5)
  v0.bN_I = i.b_La.f_AB[bit.tobit(v3 + 2)]
  r0,r1 = v0,i.b_La.f_AB[bit.tobit(v3 + 3)]
  ::L178::
  r0.bO_I = r1
  do return end
end

-- i.java  5009   ae()V
function i.mae_V(v0)
  local r0,r1,r2,r3
  v0.bK_I = bit.arshift(bit.band(i.params[v0.bG_I][v0.bH_I],56),3)
  i.b_La = i.a_ALa[27]
  r0 = v0.bK_I
  if r0 == 1 then goto L84 end
  if r0 == 3 then goto L60 end
  goto L114
  ::L60::
  v0.bL_I = 0
  v0.bO_I = P.neg(i.offsets[v0.bG_I][v0.bH_I])
  do return end
  ::L84::
  r0,r1,r2,r3 = v0,bit.arshift(i.offsets[v0.bG_I][v0.bH_I],1),i.a_ALa[27],1
  r2 = a.ma_I_I(r2,r3)
  r1 = math.fmod(r1,r2)
  goto L128
  ::L114::
  r0,r1 = v0,i.offsets[v0.bG_I][v0.bH_I]
  ::L128::
  r0.bL_I = r1
  do return end
end

-- i.java  5031   af()V
function i.maf_V(v0)
  i.ma_V_I_I_Z(v0,v0.bx_I,v0.by_I,0)
  do return end
end
end
