return function(P)
local a,c,i=P.a,P.c,P.i

-- i.java  4453   W()V
function i.mW_V(v0)
  P.setClip(v0.a_Graphics,0,0,P.viewWidth,P.viewHeight)
  do return end
end

-- i.java  4457   X()V
function i.drawWorld(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,r0,r1,r2,r3,r4,r5
  v1 = v0.a_Graphics
  v2 = i.tick
  r0 = v0
  if bit.band(v0.playerFlags,4096) ~= 0 then goto L28 end
  r1 = v0.k_B
  goto L29
  ::L28::
  r1 = 0
  ::L29::
  r0.bQ_I = r1
  P.translate(v1,0,40)
  v0.bk_I = 0
  i.mW_V(v0)
  if v0.bj_I <= 0 then goto L77 end
  v0.bk_I = math.fmod(math.fmod(bit.tobit(v0.bj_I * v2),bit.tobit(bit.arshift(v0.bj_I,1) + 1)),12)
  -- Leave clearance between the knight's boots and the fixed inventory.
  if v0.i_B==5 then v0.bk_I=math.floor(v0.bk_I*0.4+0.5) end
  ::L77::
  if v0.bk_I <= v0.cameraY then goto L96 end
  v0.bk_I = v0.cameraY
  ::L96::
  r0 = v0
  r1 = r0
  r0.cameraY = bit.tobit(r1.cameraY - v0.bk_I)
  v0.cI_I = P.div(v0.cameraX,24)
  v0.cJ_I = P.div(v0.cameraY,24)
  v0.cK_I = math.fmod(v0.cameraX,24)
  v0.cL_I = math.fmod(v0.cameraY,24)
  v0.bR_I = bit.arshift(bit.band(v2,63),1)
  if v0.bR_I < 4 then goto L176 end
  v0.bR_I = 0
  ::L176::
  v3 = bit.tobit(v0.cameraX - v0.cK_I)
  v4 = bit.tobit(v0.cameraY - v0.cL_I)
  v5 = bit.tobit(bit.tobit(bit.tobit(v0.cameraX + i.cC_I) - 24) - math.fmod(bit.tobit(bit.tobit(v0.cameraX + i.cC_I) - 24),24))
  v6 = bit.tobit(bit.tobit(bit.tobit(v0.cameraY + i.cD_I) - 24) - math.fmod(bit.tobit(bit.tobit(v0.cameraY + i.cD_I) - 24),24))
  if i.cE_I ~= -1 then goto L291 end
  i.ma_V_I_I_I_I_Z(v0,v3,v4,v5,v6,0)
  i.cE_I = v3
  i.cF_I = v5
  i.cG_I = v4
  i.cH_I = v6
  ::L291::
  if i.cE_I == v3 then goto L351 end
  if i.cE_I >= v3 then goto L318 end
  v7 = bit.tobit(i.cF_I + 24)
  r0 = v5
  goto L327
  ::L318::
  v7 = v3
  r0 = bit.tobit(i.cE_I - 24)
  ::L327::
  v8 = r0
  i.ma_V_I_I_I_I_Z(v0,v7,v4,v8,v6,0)
  i.cE_I = v3
  i.cF_I = v5
  ::L351::
  if i.cG_I == v4 then goto L414 end
  if i.cG_I >= v4 then goto L380 end
  v7 = bit.tobit(i.cH_I + 24)
  r0 = v6
  goto L390
  ::L380::
  v7 = v4
  r0 = bit.tobit(i.cG_I - 24)
  ::L390::
  v8 = r0
  i.ma_V_I_I_I_I_Z(v0,v3,v7,v5,v8,0)
  i.cG_I = v4
  i.cH_I = v6
  ::L414::
  i.mb_V_Graphics(v0,v1)
  i.mW_V(v0)
  i.mc_V_Graphics(v0,v1)
  if i.D_Z == 0 then goto L633 end
  P.setColor(v1,0)
  P.fillRect(v1,0,0,P.viewWidth,P.viewHeight+80)
  i.maz_V(v0)
  if i.e_Image == nil then goto L477 end
  P.drawImage(v1,i.e_Image,i.cM_I,i.cN_I,i.cO_I)
  ::L477::
  if v0.S_I == v0.T_I then goto L606 end
  r0 = v0.S_I
  ::L492::
  r1 = r0
  v3 = r1
  if r0 == v0.T_I then goto L606 end
  v4 = bit.tobit(bit.tobit(i.a_AB[bit.lshift(v3,1)] * 24) - v0.cameraX)
  v5 = bit.tobit(bit.tobit(i.a_AB[bit.tobit(bit.lshift(v3,1) + 1)] * 24) - v0.cameraY)
  if i.c_AB[v3] >= 0 then goto L569 end
  r0 = i.a_ALa[2]
  r1 = r0
  v6 = r1
  r1,r2,r3,r4,r5 = v1,0,v6,0,i.b_AB[v3]
  r3 = i.ma_I_La_I_I(r3,r4,r5)
  goto L586
  ::L569::
  r0,r1,r2,r3 = i.a_ALa[9],v1,i.c_AB[v3],i.b_AB[v3]
  ::L586::
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,r3,v4,v5,0,0,0)
  v3 = v3 + 1
  r0 = bit.band(v3,7)
  goto L492
  ::L606::
  P.setClip(v0.a_Graphics,0,0,240,320)
  P.translate(v1,0,-40)
  i.mah_V(v0)
  do return end
  ::L633::
  i.maz_V(v0)
  if v0.j_Z == 0 then goto L656 end
  i.md_V_I_I(v0,v0.cK_I,v0.cL_I)
  ::L656::
  if i.e_Image == nil then goto L678 end
  P.drawImage(v1,i.e_Image,i.cM_I,i.cN_I,i.cO_I)
  ::L678::
  if v0.al_I <= 0 then goto L689 end
  i.mY_V(v0)
  ::L689::
  if v0.i_B == 0 then goto L700 end
  i.map_V(v0)
  ::L700::
  v3 = -1
  ::L702::
  if v3 >= P.rows then goto L1201 end
  v4 = -1
  ::L711::
  if v4 >= P.columns then goto L1195 end
  v7 = bit.tobit(v4 + v0.cI_I)
  v8 = bit.tobit(v3 + v0.cJ_I)
  if v7 < 0 then goto L1189 end
  if v7 >= v0.mapWidth then goto L1189 end
  if v8 < 0 then goto L1189 end
  if v8 < v0.mapHeight then goto L766 end
  goto L1189
  ::L766::
  v5 = bit.band(i.layer[v7][v8],255)
  if v0.i_B==5 and v7==11 and v8==11 then v5=i.tiles[12][11] end
  v6 = i.tiles[v7][v8]
  if v5 < 38 then goto L806 end
  if v5 < 80 then goto L1189 end
  ::L806::
  v10 = bit.tobit(bit.tobit(v4 * 24) - v0.cK_I)
  v11 = bit.tobit(bit.tobit(v3 * 24) - v0.cL_I)
  if v5 < 20 then goto L880 end
  if v5 >= 26 then goto L880 end
  v12 = bit.tobit(v5 - 20)
  r0,r1,r2,r3 = i.a_ALa[3],v1,v12,math.fmod(bit.arshift(v2,2),bit.band(i.a_ALa[3].e_AB[v12],255))
  goto L1135
  ::L880::
  r0 = v5
  if r0 == 31 then goto L967 end
  if r0 == 32 then goto L1032 end
  if r0 == 36 then goto L916 end
  goto L1072
  ::L916::
  v12 = bit.tobit(bit.arshift(i.layer[v7][v8],8) - 1)
  v12 = P.div(bit.tobit(0 + bit.tobit(v12 * 7)),16)
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[20],v1,0,v12,v10,v11,0,0,0)
  goto L1103
  ::L967::
  v13 = bit.arshift(i.layer[v7][v8],8)
  if v13 == 1 then
    require("ui.key_prompt").world(P,v1,5,v10,v11)
    goto L1103
  end
  v14 = i.a_ALa[15]
  v15 = math.fmod(bit.arshift(i.tick,1),bit.band(v14.e_AB[v13],255))
  a.ma_V_Graphics_I_I_I_I_I_I_I(v14,v0.a_Graphics,v13,v15,v10,v11,0,0,0)
  goto L1103
  ::L1032::
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[16],v0.a_Graphics,0,bit.band(bit.arshift(i.layer[v7][v8],8),255),v10,v11,0,0,0)
  goto L1103
  ::L1072::
  r0 = P.byte(bit.tobit(v5 - 80))
  r1 = r0
  v16 = r1
  if r0 < 0 then goto L1103 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[42],v1,v16,v10,v11,0,0,0)
  ::L1103::
  r0 = bit.arshift(bit.band(i.layer[v7][v8],-268435456),28)
  r1 = r0
  v12 = r1
  if r0 <= 0 then goto L1145 end
  r0,r1,r2,r3 = i.a_ALa[13],v1,0,v12
  ::L1135::
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,r3,v10,v11,0,0,0)
  ::L1145::
  if v6 ~= 54 then goto L1189 end
  r0,r1,r2,r3,r4,r5 = i.a_ALa[7],v1,0,i.a_ALa[7],0,i.params[v7][v8]
  r3 = i.ma_I_La_I_I(r3,r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,r3,v10,v11,0,0,0)
  ::L1189::
  v4 = v4 + 1
  goto L711
  ::L1195::
  v3 = v3 + 1
  goto L702
  ::L1201::
  if v0.y_Z == 0 then goto L1288 end
  v3 = bit.tobit(bit.tobit(bit.tobit(bit.tobit(v0.bB_I - v0.cI_I) * 24) - v0.cK_I) + v0.bz_I)
  v4 = bit.tobit(bit.tobit(bit.tobit(bit.tobit(bit.tobit(v0.bC_I - v0.cJ_I) + 1) * 24) - v0.cL_I) + v0.bA_I)
  P.drawImage(v1,i.a_ALa[13].a_AAImage[0][bit.tobit(0 + v0.bD_I)],v3,v4,0)
  v0.y_Z = 0
  ::L1288::
  if v0.ay_I == -1 then goto L1357 end
  P.drawImage(v1,i.a_AAImage[13][0],bit.tobit(v0.bv_I + -12),bit.tobit(bit.tobit(v0.bw_I + -24) + 2),3)
  P.drawImage(v1,i.a_AAImage[v0.ay_I][v0.az_I],bit.tobit(v0.bv_I + -12),bit.tobit(v0.bw_I + -24),3)
  ::L1357::
  if v0.S_I == v0.T_I then goto L1486 end
  r0 = v0.S_I
  ::L1372::
  r1 = r0
  v3 = r1
  if r0 == v0.T_I then goto L1486 end
  v4 = bit.tobit(bit.tobit(i.a_AB[bit.lshift(v3,1)] * 24) - v0.cameraX)
  v5 = bit.tobit(bit.tobit(i.a_AB[bit.tobit(bit.lshift(v3,1) + 1)] * 24) - v0.cameraY)
  if i.c_AB[v3] >= 0 then goto L1449 end
  r0 = i.a_ALa[2]
  r1 = r0
  v6 = r1
  r1,r2,r3,r4,r5 = v1,0,v6,0,i.b_AB[v3]
  r3 = i.ma_I_La_I_I(r3,r4,r5)
  goto L1466
  ::L1449::
  r0,r1,r2,r3 = i.a_ALa[9],v1,i.c_AB[v3],i.b_AB[v3]
  ::L1466::
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,r3,v4,v5,0,0,0)
  v3 = v3 + 1
  r0 = bit.band(v3,7)
  goto L1372
  ::L1486::
  v1.phase="message"
  r0 = v0
  r1 = r0
  r0.cameraY = bit.tobit(r1.cameraY + v0.bk_I)
  if v0.v_Z == 0 then goto L1532 end
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v1,i.a_ALa[41],i.a_AString[40],120,160,17,19,0)
  ::L1532::
  if v0.bn_I <= i.tick then goto L1725 end
  if v0.i_B == 2 then goto L1725 end
  if v0.aj_Z ~= 0 then goto L1811 end
  if v0.f_Z ~= 0 then goto L1811 end
  -- Keep each label whole until the final viewport is known.
  v1.titleTicks=v0.bn_I-i.tick
  v1.phase="worldTitle"
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v1,i.a_ALa[41],i.a_AString[i.d_AI[v0.worldId]],120,15,17,20,0)
  v1.phase="stageTitle"
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v1,i.a_ALa[41],i.a_AString[i.g_AAI[v0.worldId][v0.levelId]],120,50,17,20,0)
  v1.phase="message"
  if v0.gemsLeft <= 0 then goto L1811 end
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v1,i.a_ALa[41],v0.d_String,120,190,17,5,1)
  goto L1811
  ::L1725::
  if v0.Z_I <= i.tick then goto L1775 end
  if v0.r_B <= 2 then goto L1746 end
  goto L1775
  ::L1746::
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v1,i.a_ALa[41],i.a_AString[36],120,230,33,20,0)
  goto L1811
  ::L1775::
  if v0.Z_I ~= i.tick then goto L1811 end
  if v0.r_B <= 2 then goto L1796 end
  goto L1811
  ::L1796::
  r0 = v0
  r1 = r0
  r0.r_B = P.byte(bit.tobit(r1.r_B + 1))
  i.mJ_V(v0)
  ::L1811::
  r0 = v0.i_B
  if r0 == 3 then goto L1847 end
  if r0 == 4 then goto L1840 end
  if r0 == 5 then goto L1870 end
  goto L1911
  ::L1840::
  i.mat_V(v0)
  goto L1911
  ::L1847::
  if v0.bossState == -1 then goto L1911 end
  if v0.bossState == 15 then goto L1911 end
  r0,r1,r2 = v0,v1,5
  goto L1908
  ::L1870::
  if v0.bossState == -1 then goto L1911 end
  if v0.bossState == 15 then goto L1911 end
  if v0.bossState == 13 then goto L1911 end
  if v0.bossState == 12 then goto L1911 end
  r0,r1,r2 = v0,v1,4
  ::L1908::
  i.ma_V_Graphics_I(r0,r1,r2)
  ::L1911::
  v1.phase="caption"
  P.translate(v1,0,-40)
  P.setClip(v1,0,0,240,320)
  if v0.a_Lc ~= nil then goto L1941 end
  i.mah_V(v0)
  ::L1941::
  if v0.e_String == nil then goto L1976 end
  v0.m_Z = 1
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v1,i.a_ALa[41],v0.e_String,120,263,33,4,1)
  ::L1976::
  if v0.a_Lc == nil then goto L2002 end
  if i.D_Z ~= 0 then goto L2002 end
  v0.m_Z = 1
  c.ma_V_Graphics(v0.a_Lc,v1)
  ::L2002::
  v1.phase="world"
  if v0.bl_I <= 0 then goto L2189 end
  -- The HUD above uses a 240-wide clip. The death shutters and the actors
  -- drawn over them belong to the full world viewport (i.java 4775).
  do
    local fullHeight=P.viewHeight+80
    local shutter=math.ceil(v0.bl_I*fullHeight/320)
    P.setClip(v1,0,0,P.viewWidth,fullHeight)
    v0.m_Z = 1
    P.setColor(v1,0)
    P.fillRect(v1,0,0,P.viewWidth,shutter)
    P.fillRect(v1,0,fullHeight-shutter,P.viewWidth,shutter)
  end
  P.translate(v1,0,40)
  i.maz_V(v0)
  if i.e_Image == nil then goto L2085 end
  P.drawImage(v1,i.e_Image,i.cM_I,i.cN_I,i.cO_I)
  ::L2085::
  if i.c_La == nil then goto L2182 end
  if v0.ct_I == -1 then goto L2157 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.c_La,v1,v0.ct_I,v0.cs_I,bit.tobit(bit.tobit(bit.tobit(v0.co_I - v0.cI_I) * 24) - v0.cK_I),bit.tobit(bit.tobit(bit.tobit(v0.cp_I - v0.cJ_I) * 24) - v0.cL_I),v0.bM_I,0,0)
  goto L2182
  ::L2157::
  a.ma_V_Graphics_I_I_I_I_I_I(i.c_La,v1,v0.cs_I,v0.cr_I,v0.cq_I,v0.bM_I,0,0)
  ::L2182::
  P.translate(v1,0,-40)
  ::L2189::
  do return end
end
end
