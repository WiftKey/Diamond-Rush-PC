return function(P)
local i=P.i

-- i.java  3111   M()V
function i.loadLevel(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2,r3
  i.cE_I = -1
  i.D_Z = 0
  v0.c_Z = 1
  v0.ax_I = 0
  v0.bj_I = 0
  v0.c_J = 0
  v0.d_J = 0
  v0.Q_I = 0
  v0.R_I = 0
  v0.i_B = 0
  r0,r1,r2,r3 = v0,v0,v0.worldId,v0.levelId
  r1 = i.ma_B_I_I(r1,r2,r3)
  if bit.band(r1,2) == 0 then goto L70 end
  r1 = 1
  goto L71
  ::L70::
  r1 = 0
  ::L71::
  r0.O_Z = r1
  v0.cl_I = 0
  r0 = v0.worldId
  if r0 == 0 then goto L108 end
  if r0 == 1 then goto L246 end
  if r0 == 2 then goto L262 end
  goto L311
  ::L108::
  if v0.levelId ~= 5 then goto L136 end
  v0.i_B = 1
  v0.aa_I = 816
  v0.ab_I = 0
  goto L311
  ::L136::
  if v0.levelId ~= 13 then goto L158 end
  v0.i_B = 2
  v0.r_Z = 0
  goto L311
  ::L158::
  if v0.levelId ~= 8 then goto L311 end
  v0.i_B = 4
  v0.bossState = 0
  v0.bossHits = 3
  v0.ag_I = 0
  v0.bossTimer = 0
  v0.i_Z = 0
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),8))
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),1024))
  v0.D_I = 2
  v0.E_I = 12
  v0.F_I = 15
  v0.G_I = 5
  goto L311
  ::L246::
  if v0.levelId ~= 9 then goto L311 end
  i.mL_V(v0)
  goto L311
  ::L262::
  if v0.levelId ~= 10 then goto L311 end
  i.mbx_V(v0)
  v0.ah_I = 360
  v0.i_B = 3
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),128))
  r0 = v0
  r1 = r0
  r0.c_J = P.long(bit.bor(P.long(r1.c_J),8))
  ::L311::
  v0.o_Z = 0
  v0.p_Z = 0
  v0.q_Z = 0
  v0.gemsLeft = 0
  v0.be_I = -1
  v0.bf_I = -1
  v0.o_B = 0
  v0.bg_I = 0
  v0.bh_I = 0
  v0.bi_I = 0
  v0.am_I = 70
  v0.health = i.i_AB[8]
  v0.k_B = 0
  v0.gems = 0
  v0.bc_I = 0
  v0.bd_I = 0
  v0.bb_I = 0
  v0.aW_I = 0
  v0.playerFlags = 0
  v0.freezeTicks = 0
  v0.goldKeys = 0
  v0.silverKeys = 0
  i.cm_I = -1
  i.m_AB = nil
  i.l_AB = nil
  require("world.maps").load(P, v0.worldId, v0.levelId)
  v0.cameraX,v0.at_I,v0.cameraY,v0.au_I=0,0,0,0
  i.mc_V(v0)
  do return end
end

-- i.java  3253   N()V
function i.mN_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,r0,r1
  v1 = v0.dX_I
  v2 = v0.dY_I
  r0 = i.a_AAJ[v1][v2]
  r1 = r0
  v3 = r1
  r0 = i.ma_I_J_B_B(r0,6,5)
  v5 = r0
  r0 = i.ma_I_J_B_B(v3,11,3)
  v6 = r0
  v7 = 14
  if v0.levelId < v0.dM_I then goto L64 end
  i.ma_V_I_I_B(v0,v0.worldId,v0.levelId,2)
  ::L64::
  if v6 <= 1 then goto L191 end
  v8 = 0
  ::L73::
  if v8 >= v6 then goto L198 end
  r0 = i.ma_I_J_B_B(v3,P.byte(v7),4)
  v9 = r0
  v7 = v7 + 4
  r0 = i.ma_I_J_B_B(v3,P.byte(v7),4)
  v10 = r0
  r0 = i.a_AAJ[v9][v10]
  r1 = r0
  v11 = r1
  r0 = i.ma_I_J_B_B(r0,3,3)
  r1 = r0
  v13 = r1
  if r0 == 1 then goto L130 end
  goto L182
  ::L130::
  r0 = i.ma_I_J_B_B(v11,6,5)
  r1 = r0
  v14 = r1
  if r0 > v5 then goto L149 end
  goto L182
  ::L149::
  i.eb_I = v14
  v0.cx_I = v1
  v0.cy_I = v2
  i.ma_V_I_I_B(v0,v0.worldId,i.eb_I,64)
  v0.ab_Z = 1
  ::L182::
  v8 = v8 + 1
  v7 = v7 + 4
  goto L73
  ::L191::
  i.eb_I = v0.levelId
  ::L198::
  do return end
end
end
