local turn=require("player.turn")
return function(P)
local h,i=P.h,P.i

-- i.java  7120   aQ()V
function i.pollInput(v0)
  local r0
  if i.keyMask ~= 0 then goto L12 end
  v0.j_B = 0
  if i.state==1 then turn.finish(P,v0) end
  do return end
  ::L12::
  r0 = i.mh_Z()
  if r0 == 0 then goto L28 end
  i.mc_V_Z(v0,1)
  i.keyMask = 0
  do return end
  ::L28::
  r0 = i.state
  if r0 == 1 then goto L285 end
  if r0 == 2 then goto L278 end
  if r0 == 4 then goto L225 end
  if r0 == 7 then goto L278 end
  if r0 == 10 then goto L320 end
  if r0 == 12 then goto L218 end
  if r0 == 15 then goto L323 end
  if r0 == 17 then goto L330 end
  if r0 == 18 then goto L194 end
  if r0 == 20 then goto L330 end
  if r0 == 24 then goto L204 end
  if r0 == 25 then goto L197 end
  if r0 == 26 then goto L187 end
  if r0 == 27 then goto L363 end
  if r0 == 30 then goto L232 end
  if r0 == 31 then goto L380 end
  if r0 == 32 then goto L278 end
  if r0 == 33 then goto L180 end
  if r0 == 34 then goto L211 end
  goto L429
  ::L180::
  i.maS_V(v0)
  goto L429
  ::L187::
  i.maP_V(v0)
  goto L429
  ::L194::
  goto L429
  ::L197::
  i.maO_V(v0)
  goto L429
  ::L204::
  i.maW_V(v0)
  goto L429
  ::L211::
  i.maY_V(v0)
  goto L429
  ::L218::
  i.maZ_V(v0)
  goto L429
  ::L225::
  i.menuInput(v0)
  goto L429
  ::L232::
  r0 = i.ma_Z_I(32784)
  if r0 ~= 0 then goto L244 end
  goto L429
  ::L244::
  i.state = 4
  if v0.bo_I ~= -1 then goto L269 end
  v0.aM_I = 0
  i.ma_V_I(v0,0)
  goto L274
  ::L269::
  v0.aM_I = 2
  ::L274::
  r0 = 0
  goto L426
  ::L278::
  i.menuInput(v0)
  goto L429
  ::L285::
  if v0.f_Z ~= 0 then goto L299 end
  if v0.aj_Z == 0 then goto L303 end
  ::L299::
  i.keyMask = 0
  ::L303::
  i.m_B = i.state
  i.maT_V(v0)
  i.playerInput(v0)
  goto L429
  ::L320::
  goto L429
  ::L323::
  i.mcD_V(v0)
  goto L429
  ::L330::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L429 end
  if v0.aM_I ~= 5 then goto L355 end
  i.mbk_V(v0)
  i.releaseAssets(v0)
  ::L355::
  v0.s_Z = 1
  goto L425
  ::L363::
  i.m_B = i.state
  i.maT_V(v0)
  i.maU_V(v0)
  goto L429
  ::L380::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L412 end
  v0.bs_I = 0
  v0.br_I = 8
  i.state = 9
  i.ma_V_I(v0,-1)
  goto L425
  ::L412::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L425 end
  i.maR_V(v0)
  ::L425::
  r0 = 0
  ::L426::
  i.keyMask = r0
  ::L429::
  if v0.b_Z == 0 then goto L437 end
  do return end
  ::L437::
  if bit.band(v0.playerFlags,7) == 0 then goto L453 end
  v0.b_I = 10
  ::L453::
  do return end
end

-- i.java  7246   aR()V
function i.maR_V(v0)
  v0.B_Z = 1
  i.state = 16
  v0.bs_I = 0
  v0.br_I = 6
  v0.lives = 0
  v0.bb_I = 0
  v0.gems = 0
  v0.n_Z = 0
  v0.V_I = 0
  i.eb_I = 0
  do return end
end

-- i.java  7259   aS()V
function i.maS_V(v0)
  local r0
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L59 end
  if v0.bo_I ~= 0 then goto L33 end
  i.state = 4
  i.ma_V_I(v0,0)
  h.mb_V_I(v0.a_Lh,19)
  ::L33::
  if v0.bo_I ~= 1 then goto L59 end
  i.state = 2
  i.U_Z = 1
  v0.m_Z = 1
  i.ma_V_I(v0,1)
  ::L59::
  do return end
end

-- i.java  7276   aT()V
function i.maT_V(v0)
  local r0
  if i.s_B >= i.b_AI.n then goto L86 end
  r0 = i.ma_Z_I(i.b_AI[i.s_B])
  if r0 == 0 then goto L86 end
  i.keyMask = 0
  i.s_B = P.byte(bit.tobit(i.s_B + 1))
  if i.s_B ~= i.b_AI.n then goto L109 end
  i.keyMask = 0
  i.state = 24
  v0.cz_I = i.i_AB[8]
  v0.cA_I = i.i_AB[9]
  v0.R_Z = 0
  v0.S_Z = 0
  do return end
  ::L86::
  r0 = i.ma_Z_I(i.b_AI[0])
  if r0 == 0 then goto L105 end
  i.keyMask = 0
  r0 = 1
  goto L106
  ::L105::
  r0 = 0
  ::L106::
  i.s_B = r0
  ::L109::
  do return end
end

-- i.java  7302   aU()V
function i.maU_V(v0)
  local r0,r1
  if v0.s_I ~= -1 then goto L15 end
  if v0.q_I == 0 then goto L20 end
  ::L15::
  i.keyMask = 0
  do return end
  ::L20::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L34 end
  r0,r1 = v0,4
  goto L123
  ::L34::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L70 end
  i.releaseAssets(v0)
  i.state = 9
  v0.br_I = 8
  i.ma_V_I(v0,-1)
  v0.bs_I = 0
  goto L126
  ::L70::
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L84 end
  r0,r1 = v0,0
  goto L123
  ::L84::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L98 end
  r0,r1 = v0,2
  goto L123
  ::L98::
  r0 = i.ma_Z_I(16388)
  if r0 == 0 then goto L112 end
  r0,r1 = v0,3
  goto L123
  ::L112::
  r0 = i.ma_Z_I(65544)
  if r0 == 0 then goto L126 end
  r0,r1 = v0,1
  ::L123::
  r0.j_I = r1
  ::L126::
  i.keyMask = 0
  do return end
end

-- i.java  7348   aV()V
function i.maV_V(v0)
  local r0,r1
  if v0.worldId ~= 0 then goto L33 end
  if v0.levelId ~= 13 then goto L33 end
  v0.a_Lc = nil
  v0.playerX = 60
  v0.playerY = 3
  do return end
  ::L33::
  r0,r1 = v0,524288
  r1 = i.ma_Z_I(r1)
  r0.au_Z = r1
  r0 = v0
  if v0.au_Z ~= 0 then goto L55 end
  r1 = 1
  goto L56
  ::L55::
  r1 = 0
  ::L56::
  r0.A_Z = r1
  v0.bd_I = 0
  v0.bc_I = 0
  v0.v_Z = 1
  v0.playerX = bit.tobit(bit.tobit(v0.mapWidth + 5) + 1)
  do return end
end
end
