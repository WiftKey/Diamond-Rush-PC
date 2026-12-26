return function(P)
local a,i=P.a,P.i

-- i.java  5035   a(IIZ)V
function i.ma_V_I_I_Z(v0,v1,v2,v3)
  local v4,v5,v6,r0
  v4 = i.a_AAImage[18]
  v5 = 0
  if v3 == 0 then goto L19 end
  v5 = -5
  ::L19::
  P.drawImage(v0.a_Graphics,v4[1],bit.tobit(v1 + 6),bit.tobit(v2 + v5),0)
  P.drawImage(v0.a_Graphics,v4[0],bit.tobit(v1 + 3),bit.tobit(v2 + 7),0)
  if v3 ~= 0 then goto L129 end
  v6 = 0
  if v0.gemsLeft >= 10 then goto L96 end
  r0 = P.getWidth(i.a_ALa[0].a_AAImage[0][0])
  v6 = bit.arshift(r0,1)
  v6 = v6 + 1
  ::L96::
  i.ma_V_Graphics_I_I_I_Image_I(v0.a_Graphics,bit.tobit(bit.tobit(v1 + 19) - v6),bit.tobit(v2 + 13),v0.gemsLeft,i.a_ALa[0].a_AAImage[0],0)
  ::L129::
  do return end
end

-- i.java  5055   d(II)V
function i.md_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,r0,r1,r2,r3,r4
  v3 = v0.a_Graphics
  -- Include the partial tile at the far edge. Extra columns only draw water.
  local originalColumns=12
  local columns=math.max(originalColumns,math.ceil((P.viewWidth+v1)/24))
  v4 = 0
  ::L8::
  if v4 >= 12 then goto L468 end
  v5 = 0
  ::L18::
  if v5 >= columns then goto L462 end
  v7 = bit.tobit(v5 + P.div(v0.cameraX,24))
  v8 = bit.tobit(v4 + P.div(v0.cameraY,24))
  if v7 < 0 then goto L456 end
  if v7 >= v0.mapWidth then goto L456 end
  if v8 < 0 then goto L456 end
  if v8 < v0.mapHeight then goto L80 end
  goto L456
  ::L80::
  v6 = i.water[v7][v8]
  v10 = bit.tobit(bit.tobit(v5 * 24) - v1)
  v11 = bit.tobit(bit.tobit(v4 * 24) - v2)
  v12 = 0
  if v6 <= 0 then goto L456 end
  r0 = 0
  ::L118::
  r1 = r0
  v13 = r1
  if r0 > 2 then goto L456 end
  r0 = i.ma_I_I_B_B_B(v6,v13,0,3)
  if r0 == 0 then goto L448 end
  r0 = i.ma_I_I_B_B_B(v6,v13,7,2)
  r0 = P.byte(bit.lshift(r0,3))
  r1 = r0
  v12 = r1
  if r0 <= 0 then goto L222 end
  r0 = i.ma_I_I_B_B_B(v6,v13,0,3)
  r1 = r0
  v14 = r1
  r0 = i.readFluid(r0,45,2)
  r1 = r0
  v15 = r1
  if r0 > 1 then goto L193 end
  r0 = P.byte(bit.tobit(v12 - 24))
  r1 = r0
  v12 = r1
  goto L199
  ::L193::
  r0 = P.byte(bit.tobit(24 - v12))
  ::L199::
  v12 = r0
  i.mW_V(v0)
  P.clipRect(v3,v10,bit.tobit(v11 + bit.lshift(v13,3)),24,8)
  ::L222::
  r0 = i.ma_I_I_I_I_B(v0,v7,v8,v6,v13,v5>=originalColumns)
  r1 = r0
  v14 = r1
  r0 = bit.arshift(r0,1)
  r1 = r0
  v15 = r1
  if r0 ~= 7 then goto L255 end
  r0 = bit.arshift(i.tick,3)
  goto L258
  ::L255::
  r0 = i.tick
  ::L258::
  v16 = bit.band(r0,1)
  if v15 ~= 15 then goto L331 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.d_La,v3,bit.tobit(v14 + v0.cB_I),bit.tobit(bit.tobit(v10 + v12) - 8),bit.tobit(bit.tobit(v11 + bit.lshift(v13,3)) + 8),36,0,0)
  r0 = v0
  r1 = r0
  r0.cB_I = bit.tobit(r1.cB_I + 1)
  if v0.cB_I <= 2 then goto L448 end
  v0.cB_I = 0
  goto L448
  ::L331::
  if v15 == 14 then goto L345 end
  if v15 ~= 11 then goto L364 end
  ::L345::
  r0,r1,r2,r3,r4 = i.d_La,v3,bit.tobit(v14 + v16),bit.tobit(v10 + v12),v11
  goto L437
  ::L364::
  if v15 ~= 8 then goto L416 end
  if v13 ~= 0 then goto L416 end
  if v8==0 or i.water[v7][bit.tobit(v8 - 1)] <= 0 then goto L416 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.d_La,v3,33,bit.tobit(v10 + v12),v11,20,0,0)
  v13 = 3
  goto L448
  ::L416::
  r0,r1,r2,r3,r4 = i.d_La,v3,bit.tobit(v14 + v16),bit.tobit(v10 + v12),bit.tobit(v11 + bit.lshift(v13,3))
  ::L437::
  a.ma_V_Graphics_I_I_I_I_I_I(r0,r1,r2,r3,r4,20,0,0)
  i.mW_V(v0)
  ::L448::
  r0 = P.byte(bit.tobit(v13 + 1))
  goto L118
  ::L456::
  v5 = v5 + 1
  goto L18
  ::L462::
  v4 = v4 + 1
  goto L8
  ::L468::
  do return end
end

-- i.java  5134   ag()V
function i.mag_V(v0)
  local r0,r1
  v0.aE_I = 20
  if bit.arshift(i.layer[v0.bG_I][v0.bH_I],8) < v0.ax_I then goto L43 end
  r0,r1 = v0,bit.tobit(0 + math.fmod(bit.arshift(i.tick,1),7))
  goto L46
  ::L43::
  r0,r1 = v0,7
  ::L46::
  r0.aF_I = r1
  do return end
end

-- i.java  5149   l(I)V
function i.ml_V_I(v0,v1)
  local v2,v3,r0,r1
  r0 = bit.arshift(i.layer[v0.bG_I][v0.bH_I],8)
  r1 = r0
  v2 = r1
  if r0 ~= 255 then goto L26 end
  v2 = 0
  ::L26::
  if 14 ~= v1 then goto L37 end
  r0 = 8
  goto L39
  ::L37::
  r0 = 22
  ::L39::
  v3 = r0
  if i.a_ALa[v3] == nil then goto L73 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[v3],v0.a_Graphics,0,v2,v0.bx_I,v0.by_I,0,0,0)
  ::L73::
  do return end
end

-- i.java  5161   ah()V
function i.mah_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,r0,r1,r2,r3,r4
  -- Rows 268..276 keep the readouts separate from the health bar and cups.
  local countY=268-320
  v1 = 0
  v2 = v0.a_Graphics
  r0 = i.a_ALa[0]
  r1 = r0
  v3 = r1
  if r0 ~= nil then goto L18 end
  do return end
  ::L18::
  P.translate(v2,120,320)
  if v0.m_Z ~= 0 then goto L41 end
  if i.state ~= 2 then goto L75 end
  ::L41::
  -- Keep the hat and the health brackets. The desktop rail is assembled
  -- separately, so the dial and gem cups need transparent space behind them.
  P.setClip(v2,59-120,-40,85,40)
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v2,0,0,0,0,0,0)
  P.setClip(v2,-120,-320,240,320)
  if v0.T_Z == 0 then goto L71 end
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v2,19,0,0,0,0,0)
  ::L71::
  r0 = v3
  goto L93
  ::L75::
  v1 = 1
  P.setClip(v2,-120,-320,240,320)
  r0 = v3
  ::L93::
  a.ma_V_Graphics_I_I_I_I_I_I(r0,v2,1,0,0,0,0,0)
  if v0.n_Z == 0 then goto L137 end
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v2,2,0,0,0,0,0)
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v2,bit.tobit(3 + v0.ac_I),0,0,0,0,0)
  ::L137::
  if v1 == 0 then goto L156 end
  P.setClip(v2,-120,-320,240,320)
  ::L156::
  if v0.gemsLeft <= 0 then goto L173 end
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.h_J = r1
  goto L211
  ::L173::
  r0 = P.currentTimeMillis()
  if P.compare((r0 - v0.h_J),1500) >= 0 then goto L211 end
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v2,i.a_ALa[41],i.a_AString[34],0,-55,33,5,1)
  ::L211::
  if v0.health ~= v0.cP_I then goto L237 end
  if v0.m_Z ~= 0 then goto L237 end
  if v0.health > 1 then goto L459 end
  ::L237::
  v4 = i.a_ALa[0].a_AAImage[0]
  v5 = 0
  if v0.health > 1 then goto L264 end
  r0 = 1
  goto L265
  ::L264::
  r0 = 0
  ::L265::
  v6 = r0
  r0,r1,r2 = -11,bit.tobit(i.i_AB[8] - 4),v4[bit.tobit(11 + v6)]
  r2 = P.getWidth(r2)
  v7 = bit.tobit(r0 - P.div(bit.tobit(r1 * r2),2))
  P.drawImage(v2,v4[bit.tobit(11 + v6)],v7,-29,0)
  r0,r1 = 0,v4[bit.tobit(11 + v6)]
  r1 = P.getWidth(r1)
  v5 = bit.tobit(r0 + r1)
  r0 = P.getWidth(v4[15])
  v8 = r0
  v9 = 0
  ::L339::
  if v9 >= i.i_AB[8] then goto L431 end
  if v0.health > 1 then goto L373 end
  if v9 ~= 0 then goto L373 end
  if bit.band(bit.arshift(i.tick,2),1) == 0 then goto L390 end
  ::L373::
  if v9 >= v0.health then goto L398 end
  if v0.health <= 1 then goto L398 end
  ::L390::
  r0,r1,r2 = v2,v4,15
  goto L403
  ::L398::
  r0,r1,r2 = v2,v4,13
  ::L403::
  P.drawImage(r0,r1[bit.tobit(r2 + v6)],bit.tobit(v7 + v5),-29,0)
  v5 = bit.tobit(v5 + v8)
  v9 = v9 + 1
  goto L339
  ::L431::
  P.drawImage(v2,v4[bit.tobit(17 + v6)],bit.tobit(v7 + v5),-29,0)
  v0.cP_I = v0.health
  ::L459::
  if v0.cQ_I ~= v0.gems then goto L488 end
  if v0.cT_I ~= v0.gemsLeft then goto L488 end
  if v0.m_Z == 0 then goto L581 end
  ::L488::
  if v0.gemsLeft <= 0 then goto L558 end
  r0,r1,r2,r3 = v2,70,countY,{}
  r4 = r3
  P.initStringBuffer(r4)
  r4 = ""
  r3 = P.append(r3,r4)
  r4 = v0.gems
  r3 = P.append(r3,r4)
  r4 = "/"
  r3 = P.append(r3,r4)
  r4 = bit.tobit(v0.gemsLeft + v0.gems)
  r3 = P.append(r3,r4)
  r3 = P.toString(r3)
  i.ma_V_Graphics_I_I_String_Image_I(r0,r1,r2,r3,i.a_ALa[0].a_AAImage[0],0)
  goto L581
  ::L558::
  i.ma_V_Graphics_I_I_I_Image_I(v2,70,countY,v0.gems,i.a_ALa[0].a_AAImage[0],0)
  ::L581::
  if v0.cR_I ~= v0.bb_I then goto L599 end
  if v0.m_Z == 0 then goto L630 end
  ::L599::
  v0.cR_I = v0.bb_I
  i.ma_V_Graphics_I_I_I_Image_I(v2,107,countY,v0.bb_I,i.a_ALa[0].a_AAImage[0],0)
  ::L630::
  if v0.cS_I ~= v0.lives then goto L648 end
  if v0.m_Z == 0 then goto L679 end
  ::L648::
  v0.cS_I = v0.lives
  i.ma_V_Graphics_I_I_I_Image_I(v2,-25,countY,v0.lives,i.a_ALa[0].a_AAImage[0],0)
  ::L679::
  P.translate(v2,-120,-320)
  P.translate(v2,120,0)
  if v0.m_Z ~= 0 then goto L709 end
  if i.state ~= 2 then goto L721 end
  ::L709::
  -- One clean end cap and a strip of steel are enough for both rails.
  P.setClip(v2,-120,0,56,40)
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v2,20,0,0,0,0,0)
  P.setClip(v2,-120,0,240,320)
  ::L721::
  if v0.cQ_I ~= v0.gems then goto L750 end
  if v0.cT_I ~= v0.gemsLeft then goto L750 end
  if v0.m_Z == 0 then goto L770 end
  ::L750::
  r0,r1,r2 = v0,-53,8
  if v0.gemsLeft > 0 then goto L766 end
  r3 = 1
  goto L767
  ::L766::
  r3 = 0
  ::L767::
  i.ma_V_I_I_Z(r0,r1,r2,r3)
  ::L770::
  if v0.cU_I ~= v0.goldKeys then goto L806 end
  if v0.cV_I ~= v0.silverKeys then goto L806 end
  if v0.m_Z ~= 0 then goto L806 end
  if i.state ~= 2 then goto L880 end
  ::L806::
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v2,21,0,0,0,0,0)
  -- Keep multi-digit counts off the key sprites.
  i.ma_V_Graphics_I_I_I_Image_I(v2,22,15,v0.goldKeys,i.a_ALa[0].a_AAImage[0],0)
  i.ma_V_Graphics_I_I_I_Image_I(v2,116,15,v0.silverKeys,i.a_ALa[0].a_AAImage[0],0)
  v0.cU_I = v0.goldKeys
  v0.cV_I = v0.silverKeys
  ::L880::
  P.translate(v2,-120,0)
  v0.cQ_I = v0.gems
  v0.cT_I = v0.gemsLeft
  v0.m_Z = 0
  do return end
end

-- i.java  5271   ai()V
function i.mai_V(v0)
  local r0,r1
  i.b_La = i.a_ALa[6]
  v0.bK_I = 0
  if v0.ce_I ~= 0 then goto L26 end
  r0,r1 = v0,0
  goto L53
  ::L26::
  if v0.ce_I ~= 9 then goto L40 end
  r0,r1 = v0,2
  goto L53
  ::L40::
  r0 = v0
  if v0.cf_I >= 0 then goto L52 end
  r1 = 1
  goto L53
  ::L52::
  r1 = 3
  ::L53::
  r0.bL_I = r1
  do return end
end
end
