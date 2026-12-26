return function(P)
local g,i=P.g,P.i

-- i.java  14918   cf()V
function i.storeCheckpoint(v0)
  local v1
  v0.h_B = i.i_AB[10]
  v0.ch_I = v0.cf_I
  v0.cg_I = v0.ce_I
  v0.U_I = v0.gemsLeft
  v0.bZ_I = v0.ax_I
  v0.bX_I = v0.gems
  v0.bY_I = v0.bb_I
  v0.bS_I = v0.playerX
  v0.bT_I = v0.playerY
  v0.bU_I = v0.goldKeys
  v0.bV_I = v0.silverKeys
  v0.bW_I = v0.an_I
  v0.Y_I = v0.X_I
  v0.ca_I = v0.ab_I
  v0.cb_I = v0.aa_I
  i.cn_I = i.cm_I
  if i.m_AB == nil then goto L149 end
  P.arraycopy(i.m_AB,0,i.o_AB,0,i.m_AB.n)
  ::L149::
  v1 = 0
  ::L151::
  if v1 >= v0.mapWidth then goto L241 end
  P.arraycopy(i.params[v1],0,i.c_AAI[v1],0,v0.mapHeight)
  P.arraycopy(i.offsets[v1],0,i.d_AAB[v1],0,v0.mapHeight)
  P.arraycopy(i.tiles[v1],0,i.e_AAB[v1],0,v0.mapHeight)
  P.arraycopy(i.layer[v1],0,i.d_AAI[v1],0,v0.mapHeight)
  v1 = v1 + 1
  goto L151
  ::L241::
  i.mck_V(v0)
  do return end
end

-- i.java  14949   cg()V
function i.restoreCheckpoint(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3,r4
  i.cE_I = -1
  r0,r1,r2,r3 = v0,v0,v0,-1
  r2,r3,r4 = r3,r2,r3
  r3.aC_I = r4
  r1,r2,r3 = r2,r1,r2
  r2.aB_I = r3
  r0.aA_I = r1
  v0.bg_I = 0
  v0.bh_I = 0
  v0.C_Z = 1
  v0.ci_I = bit.tobit(bit.tobit(v0.bS_I * 24) - 120)
  v0.cj_I = bit.tobit(bit.tobit(bit.tobit(v0.bT_I * 24) - 160) + 40)
  v0.bl_I = 0
  if v0.o_Z == 0 then goto L109 end
  v0.bm_I = 15
  v0.o_Z = 0
  i.d_AAI[37][7] = -1
  r0,r1 = i.d_AAI[39],5
  goto L145
  ::L109::
  if v0.p_Z == 0 then goto L147 end
  v0.bm_I = 17
  v0.p_Z = 0
  i.d_AAI[46][7] = -1
  r0,r1 = i.d_AAI[50],7
  ::L145::
  r0[r1] = -1
  ::L147::
  v0.r_Z = 0
  v0.am_I = 70
  i.i_AB[10] = P.byte(v0.h_B)
  v0.gemsLeft = v0.U_I
  v0.cf_I = v0.ch_I
  v0.ce_I = v0.cg_I
  v0.ax_I = v0.bZ_I
  v0.bb_I = v0.bY_I
  v0.gems = v0.bX_I
  g.ma_V_I(i.a_ALg[0],2)
  v0.playerFlags = 2
  v0.bj_I = 0
  v0.playerX = v0.bS_I
  v0.playerY = v0.bT_I
  v0.goldKeys = v0.bU_I
  v0.silverKeys = v0.bV_I
  v0.X_I = v0.Y_I
  r0 = v0.i_B
  if r0 == 1 then goto L350 end
  if r0 == 3 then goto L319 end
  if r0 == 4 then goto L327 end
  if r0 == 5 then goto L312 end
  goto L366
  ::L312::
  i.mL_V(v0)
  goto L366
  ::L319::
  v0.bossHits = 5
  goto L366
  ::L327::
  v0.bossState = 0
  v0.ag_I = 0
  v0.bossHits = 3
  v0.i_Z = 0
  goto L366
  ::L350::
  v0.aa_I = v0.cb_I
  v0.ab_I = v0.ca_I
  ::L366::
  i.cm_I = i.cn_I
  if i.m_AB == nil then goto L393 end
  P.arraycopy(i.o_AB,0,i.m_AB,0,i.m_AB.n)
  ::L393::
  v1 = 0
  ::L395::
  if v1 >= v0.mapWidth then goto L485 end
  P.arraycopy(i.c_AAI[v1],0,i.params[v1],0,v0.mapHeight)
  P.arraycopy(i.d_AAB[v1],0,i.offsets[v1],0,v0.mapHeight)
  P.arraycopy(i.e_AAB[v1],0,i.tiles[v1],0,v0.mapHeight)
  P.arraycopy(i.d_AAI[v1],0,i.layer[v1],0,v0.mapHeight)
  v1 = v1 + 1
  goto L395
  ::L485::
  v1 = bit.tobit(v0.mapHeight - 1)
  v2 = 1
  ::L494::
  if v2 >= v1 then goto L583 end
  v3 = bit.tobit(v0.mapWidth - 1)
  v4 = 1
  ::L509::
  if v4 >= v3 then goto L577 end
  v5 = i.tiles[v4][v2]
  v6 = bit.band(i.layer[v4][v2],255)
  if v5 <= -1 then goto L552 end
  if v5 < 80 then goto L565 end
  ::L552::
  if v6 <= -1 then goto L571 end
  if v6 >= 80 then goto L571 end
  ::L565::
  i.mq_V_I_I(v4,v2)
  ::L571::
  v4 = v4 + 1
  goto L509
  ::L577::
  v2 = v2 + 1
  goto L494
  ::L583::
  if i.a_ALg[2] == nil then goto L610 end
  g.ma_V_I(i.a_ALg[2],0)
  i.tiles[18][63] = P.byte(-1)
  ::L610::
  v0.an_I = v0.bW_I
  i.mB_V(v0)
  if v0.j_Z == 0 then goto L633 end
  i.mcl_V(v0)
  ::L633::
  if i.e_AB == nil then goto L719 end
  v2 = 0
  ::L641::
  if v2 >= v0.mapHeight then goto L719 end
  v3 = 0
  ::L651::
  if v3 >= v0.mapWidth then goto L713 end
  if i.tiles[v3][v2] ~= 48 then goto L707 end
  v0.cellX = v3
  v0.cellY = v2
  if bit.band(i.params[v3][v2],8) ~= 0 then goto L703 end
  i.md_V_B(v0,48)
  goto L707
  ::L703::
  i.mbG_V(v0)
  ::L707::
  v3 = v3 + 1
  goto L651
  ::L713::
  v2 = v2 + 1
  goto L641
  ::L719::
  do return end
end

-- i.java  15073   a(SSBI)V
function i.ma_V_S_S_B_I(v0,v1,v2,v3)
  i.tiles[v0][v1] = P.byte(v2)
  i.params[v0][v1] = v3
  do return end
end
end
