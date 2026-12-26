local cfg=require("core.config")
return function(P)
local a,c,g,i=P.a,P.c,P.g,P.i

-- i.java  8230   be()V
function i.stepWorld(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2,r3,r4
  if v0.a_Z == 0 then goto L17 end
  r0 = v0
  r1 = r0
  r0.a_I = bit.tobit(r1.a_I - 1)
  ::L17::
  if v0.f_Z ~= 0 then goto L31 end
  if v0.aj_Z == 0 then goto L86 end
  ::L31::
  if i.tick <= 140 then goto L86 end
  if v0.aj_Z == 0 then goto L52 end
  r0 = i.md_I(v0)
  ::L52::
  v0.f_Z = 0
  v0.aj_Z = 0
  v0.J_Z = 1
  v0.bs_I = 0
  i.resetClock(v0)
  v0.H_Z = 1
  i.state = 28
  ::L86::
  r0 = i.mb_Z(v0)
  v1 = r0
  if v0.am_Z == 0 then goto L169 end
  v0.am_Z = 0
  if v0.dv_I >= v0.dw_I then goto L159 end
  r0 = i.ma_I_B_B_B(P.byte(v0.dv_I),13,7)
  v2 = r0
  r0 = i.ma_I_B_B_B(P.byte(v0.dv_I),20,7)
  v3 = r0
  i.mv_V_I_I(v0,v2,v3)
  r0 = v0
  r1 = r0
  r0.dv_I = bit.tobit(r1.dv_I + 1)
  goto L169
  ::L159::
  v0.dv_I = 0
  v0.dw_I = 0
  ::L169::
  if i.a_ALg[4] == nil then goto L185 end
  g.mb_V(i.a_ALg[4])
  ::L185::
  if v0.bj_I <= 0 then goto L202 end
  r0 = v0
  r1 = r0
  r0.bj_I = bit.tobit(r1.bj_I - 1)
  ::L202::
  if v0.dk_I <= 0 then goto L231 end
  r0 = v0
  r1 = r0
  r0.dk_I = bit.tobit(r1.dk_I - 1)
  if v0.dk_I ~= 0 then goto L231 end
  v0.e_String = nil
  ::L231::
  if v0.S_I == v0.T_I then goto L339 end
  r0 = v0.S_I
  ::L246::
  r1 = r0
  v2 = r1
  if r0 == v0.T_I then goto L339 end
  r0,r1 = i.b_AB,v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] + 1)))
  if i.c_AB[v2] >= 0 then goto L285 end
  r0 = i.ma_I_La_I(i.a_ALa[2],0)
  goto L299
  ::L285::
  r0 = a.ma_I_I(i.a_ALa[9],i.c_AB[v2])
  ::L299::
  v3 = r0
  if i.b_AB[v2] < v3 then goto L330 end
  r0 = v0
  r1 = r0
  r0.S_I = bit.tobit(r1.S_I + 1)
  r0 = v0
  r1 = r0
  r0.S_I = bit.band(r1.S_I,7)
  ::L330::
  r0 = bit.band(bit.tobit(v2 + 1),7)
  goto L246
  ::L339::
  if v0.i_B == 0 then goto L358 end
  i.mbq_V(v0)
  if i.state == 1 then goto L358 end
  do return end
  ::L358::
  if bit.band(i.tick,15) ~= 0 then goto L371 end
  i.mbp_V(v0)
  ::L371::
  if v0.cf_I == 0 then goto L724 end
  if bit.band(bit.arshift(i.tick,1),1) ~= 0 then goto L724 end
  r0 = v0
  r1 = r0
  r0.ce_I = bit.tobit(r1.ce_I + v0.cf_I)
  if v0.ce_I == 0 then goto L417 end
  if v0.ce_I ~= 9 then goto L514 end
  ::L417::
  v0.cf_I = 0
  v2 = 1
  ::L424::
  if v2 >= bit.tobit(v0.mapHeight - 1) then goto L724 end
  v3 = 1
  ::L436::
  if v3 >= bit.tobit(v0.mapWidth - 1) then goto L508 end
  v4 = bit.band(i.layer[v3][v2],255)
  v5 = i.tiles[v3][v2]
  if v4 == 15 then goto L496 end
  if v4 == 16 then goto L496 end
  if v5 == 34 then goto L496 end
  if v5 ~= 35 then goto L502 end
  ::L496::
  i.mc_V_I_I(v0,v3,v2)
  ::L502::
  v3 = v3 + 1
  goto L436
  ::L508::
  v2 = v2 + 1
  goto L424
  ::L514::
  if v0.ce_I ~= 5 then goto L724 end
  v2 = bit.tobit(v0.mapHeight - 1)
  v3 = bit.tobit(v0.mapWidth - 1)
  v4 = 1
  ::L539::
  if v4 >= v2 then goto L724 end
  v5 = 1
  ::L548::
  if v5 >= v3 then goto L718 end
  v6 = bit.band(i.layer[v5][v4],255)
  v7 = i.tiles[v5][v4]
  v8 = 0
  if v6 ~= 15 then goto L612 end
  i.mh_V_I_I(v0,v5,v4)
  i.tiles[v5][v4] = P.byte(34)
  goto L697
  ::L612::
  if v6 ~= 16 then goto L641 end
  i.mh_V_I_I(v0,v5,v4)
  i.tiles[v5][v4] = P.byte(35)
  goto L697
  ::L641::
  if v7 ~= 34 then goto L661 end
  r0,r1,r2 = i.layer[v5],v4,15
  goto L678
  ::L661::
  if v7 ~= 35 then goto L700 end
  r0,r1,r2 = i.layer[v5],v4,16
  ::L678::
  r0[r1] = r2
  i.tiles[v5][v4] = P.byte(-1)
  i.mt_V_I_I(v0,v5,v4)
  ::L697::
  v8 = 1
  ::L700::
  if v8 == 0 then goto L712 end
  i.mq_V_I_I(v5,v4)
  ::L712::
  v5 = v5 + 1
  goto L548
  ::L718::
  v4 = v4 + 1
  goto L539
  ::L724::
  r0 = v0
  r1 = r0
  r0.b_J = (r1.b_J - 1)
  if v0.aW_I <= 0 then goto L759 end
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.aW_I - 1)
  r0,r1,r2 = r1,r0,r1
  r1.aW_I = r2
  if r0 ~= 0 then goto L759 end
  i.respawn(v0)
  ::L759::
  if v0.moveLeft > 0 then goto L798 end
  if v0.u_Z == 0 then goto L798 end
  v0.u_Z = 0
  i.playSound(v0,9)
  goto L794
  ::L794::
  i.storeCheckpoint(v0)
  ::L798::
  if i.a_ALa[11] == nil then goto L811 end
  i.spikePhase(v0)
  ::L811::
  if v0.bi_I == 0 then goto L829 end
  if v0.bg_I == 0 then goto L829 end
  i.mbn_V(v0)
  ::L829::
  i.updateCells(v0)
  if v0.al_I <= 0 then goto L844 end
  i.mbf_V(v0)
  ::L844::
  i.updateWater(v0)
  if v0.cl_I == 0 then goto L859 end
  i.mbE_V(v0)
  ::L859::
  if v0.a_Lc == nil then goto L914 end
  v0.am_I = 70
  r0 = c.ma_Z(v0.a_Lc)
  if r0 == 0 then goto L897 end
  r0 = c.mb_AB(v0.a_Lc)
  if r0 ~= nil then goto L897 end
  v0.a_Lc = nil
  ::L897::
  if v0.a_Lc == nil then goto L940 end
  c.mb_V(v0.a_Lc)
  goto L940
  ::L914::
  if v0.bm_I == -1 then goto L940 end
  i.mu_V_I(v0,v0.bm_I)
  v0.bm_I = -1
  v0.j_B = 0
  ::L940::
  if v0.freezeTicks <= 0 then goto L1213 end
  if i.tiles[v0.playerX][v0.playerY] >= 0 then goto L1196 end
  if i.tiles[v0.playerX][bit.tobit(v0.playerY + 1)] ~= 9 then goto L1027 end
  if bit.band(i.params[v0.playerX][bit.tobit(v0.playerY + 1)],7) ~= 3 then goto L1027 end
  r0 = v0
  r1 = r0
  r0.playerY = bit.tobit(r1.playerY + 1)
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),3
  goto L1192
  ::L1027::
  if i.tiles[bit.tobit(v0.playerX - 1)][bit.tobit(v0.playerY + 1)] ~= 9 then goto L1105 end
  if bit.band(i.params[bit.tobit(v0.playerX - 1)][bit.tobit(v0.playerY + 1)],7) ~= 3 then goto L1105 end
  r0 = v0
  r1 = r0
  r0.playerY = bit.tobit(r1.playerY + 1)
  r0 = v0
  r1 = r0
  r0.playerX = bit.tobit(r1.playerX - 1)
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),3
  goto L1192
  ::L1105::
  if i.tiles[bit.tobit(v0.playerX + 1)][bit.tobit(v0.playerY + 1)] ~= 9 then goto L1183 end
  if bit.band(i.params[bit.tobit(v0.playerX + 1)][bit.tobit(v0.playerY + 1)],7) ~= 3 then goto L1183 end
  r0 = v0
  r1 = r0
  r0.playerY = bit.tobit(r1.playerY + 1)
  r0 = v0
  r1 = r0
  r0.playerX = bit.tobit(r1.playerX + 1)
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),3
  goto L1192
  ::L1183::
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),0
  ::L1192::
  r0.playerFlags = bit.bor(r1,r2)
  ::L1196::
  r0,r1 = v0,i.offsets[v0.playerX][v0.playerY]
  goto L2480
  ::L1213::
  if v0.k_B == 0 then goto L1235 end
  if v0.moveLeft > 0 then goto L2298 end
  if v0.k_B == 5 then goto L2298 end
  ::L1235::
  if v0.v_Z ~= 0 then goto L2298 end
  if bit.band(v0.playerFlags,112) ~= 0 then goto L2298 end
  if v0.aA_I ~= -1 then goto L2298 end
  v0.k_B = v0.j_B
  v2 = 0
  if v0.an_I <= 0 then goto L1325 end
  v0.k_B = 2
  r0 = v0
  r1 = r0
  r0.an_I = bit.tobit(r1.an_I - 1)
  if v0.an_I ~= 0 then goto L1340 end
  i.mj_V_I_I(v0,bit.tobit(v0.playerX - 1),v0.playerY)
  v0.j_B = 0
  i.keyMask = 0
  goto L1340
  ::L1325::
  if v1 == 0 then goto L1340 end
  i.mq_V_I_I(v0.playerX,v0.playerY)
  ::L1340::
  r0 = v0.k_B
  if r0 == 0 then goto L1768 end
  if r0 == 1 then goto L1399 end
  if r0 == 2 then goto L1399 end
  if r0 == 3 then goto L1388 end
  if r0 == 4 then goto L1399 end
  if r0 == 5 then goto L1733 end
  if r0 == 6 then goto L1587 end
  goto L1956
  ::L1388::
  v0.playerFlags = bit.band(v0.playerFlags,-9)
  ::L1399::
  if i.a_ALg[0].f_I == 40 then goto L1956 end
  if i.a_ALg[0].f_I == 48 then goto L1956 end
  if bit.band(v0.playerFlags,4096) ~= 0 then goto L1542 end
  r0 = i.tryMove(v0,P.neg(i.g_AB[v0.k_B]),P.neg(i.g_AB[bit.tobit(v0.k_B + 8)]),0)
  v2 = r0
  r0 = i.mb_Z(v0)
  v1 = r0
  if v2 == 0 then goto L1956 end
  v0.a_I = cfg.holdTicks
  v0.a_Z = 0
  r0 = bit.tobit(v0.k_B - 1)
  r1 = r0
  v3 = r1
  if r0 >= 0 then goto L1496 end
  v3 = 0
  ::L1496::
  if bit.band(v0.playerFlags,8) == 0 then goto L1532 end
  if v0.k_B ~= 2 then goto L1523 end
  i.mn_V_I(v0,8)
  goto L1956
  ::L1523::
  i.mn_V_I(v0,9)
  goto L1956
  ::L1532::
  i.mn_V_I(v0,bit.tobit(4 + v3))
  goto L1956
  ::L1542::
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-8),v0.k_B)
  v0.moveLeft = cfg.remaining
  r0 = bit.tobit(v0.k_B - 1)
  r1 = r0
  v3 = r1
  if r0 >= 0 then goto L1577 end
  v3 = 0
  ::L1577::
  i.mn_V_I(v0,bit.tobit(0 + v3))
  goto L1956
  ::L1587::
  if bit.band(v0.playerFlags,7) ~= 2 then goto L1602 end
  r0 = 1
  goto L1603
  ::L1602::
  r0 = -1
  ::L1603::
  v3 = r0
  if v1 == 0 then goto L1956 end
  if i.tiles[bit.tobit(v0.playerX + v3)][v0.playerY] >= 0 then goto L1956 end
  r0 = v0
  if v3 ~= -1 then goto L1637 end
  r1 = 22
  goto L1639
  ::L1637::
  r1 = 20
  ::L1639::
  i.mn_V_I(r0,r1)
  i.tiles[bit.tobit(v0.playerX + v3)][v0.playerY] = P.byte(32)
  i.offsets[bit.tobit(v0.playerX + v3)][v0.playerY] = P.byte(18)
  r0,r1,r2 = i.params[bit.tobit(v0.playerX + v3)],v0.playerY,4
  if v3 <= 0 then goto L1699 end
  r3 = 1
  goto L1700
  ::L1699::
  r3 = 0
  ::L1700::
  r0[r1] = bit.bor(r2,r3)
  i.dirty[bit.tobit(v0.playerX + v3)][v0.playerY] = P.byte(30)
  v0.moveLeft = 72
  v0.j_B = 0
  goto L1956
  ::L1733::
  v0.moveLeft = 0
  v4 = bit.band(v0.playerFlags,7)
  r0 = i.mb_Z(v0)
  if r0 == 0 then goto L1956 end
  i.mn_V_I(v0,bit.tobit(bit.tobit(13 + v4) - 1))
  goto L1956
  ::L1768::
  v0.playerFlags = bit.band(v0.playerFlags,-9)
  v5 = 0
  r0 = i.a_ALg[0].f_I
  if r0 == 0 then goto L1872 end
  if r0 == 2 then goto L1872 end
  if r0 == 10 then goto L1872 end
  if r0 == 11 then goto L1872 end
  if r0 == 12 then goto L1872 end
  if r0 == 34 then goto L1872 end
  if r0 == 35 then goto L1872 end
  if r0 == 40 then goto L1872 end
  if r0 == 48 then goto L1872 end
  goto L1875
  ::L1872::
  goto L1889
  ::L1875::
  if bit.band(v0.playerFlags,16384) ~= 0 then goto L1889 end
  v5 = 1
  ::L1889::
  if v5 == 0 then goto L1920 end
  r0 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  r1 = r0
  v6 = r1
  if r0 >= 0 then goto L1914 end
  v6 = 0
  ::L1914::
  i.mn_V_I(v0,v6)
  ::L1920::
  if v0.a_Lc ~= nil then goto L1933 end
  r0,r1 = v0,6
  goto L1935
  ::L1933::
  r0,r1 = v0,0
  ::L1935::
  r0.pushTimer = r1
  if v0.moveLeft <= 0 then goto L1956 end
  r0 = v0
  r1 = r0
  r0.moveLeft = bit.tobit(r1.moveLeft - cfg.step)
  ::L1956::
  if v1 == 0 then goto L2179 end
  v3 = i.tiles[v0.playerX][bit.tobit(v0.playerY - 1)]
  if v2 ~= 0 then goto L2179 end
  if v0.k_B == 5 then goto L2179 end
  if v0.moveLeft > 0 then goto L2179 end
  if v3 == 0 then goto L2017 end
  if v3 == 9 then goto L2017 end
  if v3 == 8 then goto L2017 end
  if v3 ~= 48 then goto L2179 end
  ::L2017::
  if bit.band(i.layer[v0.playerX][v0.playerY],255) == 35 then goto L2179 end
  v4 = 0
  if i.water == nil then goto L2069 end
  r0 = i.ma_I_I_B_B_B(i.water[v0.playerX][v0.playerY],0,3,4)
  v4 = r0
  ::L2069::
  if v0.j_Z == 0 then goto L2087 end
  if v4 ~= 0 then goto L2179 end
  if v4 == 3 then goto L2179 end
  ::L2087::
  if bit.band(v0.playerFlags,8) ~= 0 then goto L2142 end
  if i.a_ALg[0].f_I == 11 then goto L2142 end
  if i.a_ALg[0].f_I == 10 then goto L2142 end
  if i.a_ALg[0].f_I == 12 then goto L2142 end
  i.mn_V_I(v0,11)
  ::L2142::
  v0.a_Z = 1
  if v0.a_I > 0 then goto L2179 end
  v0.a_I = cfg.holdTicks
  v0.b_J = 0
  i.hurt(v0,i.i_AB[8],32,0)
  do return end
  ::L2179::
  if v2 == 0 then goto L2191 end
  v0.w_Z = 0
  goto L2483
  ::L2191::
  if v1 == 0 then goto L2483 end
  if bit.band(i.tick,31) ~= 0 then goto L2483 end
  if i.tiles[v0.playerX][bit.tobit(v0.playerY - 1)] ~= 0 then goto L2226 end
  r0 = 1
  goto L2227
  ::L2226::
  r0 = 0
  ::L2227::
  v3 = r0
  v4 = 1
  ::L2231::
  if v3 ~= 0 then goto L2270 end
  if v4 > 4 then goto L2270 end
  r0,r1,r2,r3,r4 = v3,v0,i.g_AB[v4],i.g_AB[bit.tobit(v4 + 8)],1
  r1 = i.tryMove(r1,r2,r3,r4)
  v3 = bit.bor(r0,r1)
  v4 = v4 + 1
  goto L2231
  ::L2270::
  if v3 ~= 0 then goto L2483 end
  if v0.w_Z == 0 then goto L2290 end
  i.mn_V_I(v0,19)
  goto L2483
  ::L2290::
  v0.w_Z = 1
  goto L2483
  ::L2298::
  if v0.v_Z == 0 then goto L2425 end
  if v0.moveLeft > 0 then goto L2425 end
  if v0.au_Z == 0 then goto L2327 end
  r0,r1 = v0,v0.p_B
  goto L2332
  ::L2327::
  r0,r1 = v0,v0.q_B
  ::L2332::
  r0.k_B = r1
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-8),v0.k_B)
  r0 = v0
  r1 = r0
  r0.playerX = bit.tobit(r1.playerX + P.neg(i.g_AB[v0.k_B]))
  r0 = v0
  r1 = r0
  r0.playerY = bit.tobit(r1.playerY + P.neg(i.g_AB[bit.tobit(v0.k_B + 8)]))
  r0 = i.mb_Z(v0)
  v1 = r0
  v0.moveLeft = cfg.remaining
  if i.a_ALg[0].f_I == 4 then goto L2425 end
  i.mn_V_I(v0,bit.tobit(bit.tobit(4 + v0.k_B) - 1))
  ::L2425::
  if bit.band(v0.playerFlags,112) <= 32 then goto L2448 end
  if bit.band(v0.playerFlags,2048) == 0 then goto L2483 end
  ::L2448::
  r0 = v0
  r1 = r0
  r0.moveLeft = bit.tobit(r1.moveLeft - cfg.step)
  if v0.moveLeft > 0 then goto L2483 end
  v0.playerFlags = bit.band(v0.playerFlags,-4209)
  r0,r1 = v0,0
  ::L2480::
  r0.moveLeft = r1
  ::L2483::
  if v0.cl_I ~= 0 then goto L2589 end
  if v0.C_Z == 0 then goto L2531 end
  v0.ck_I = 8
  r0 = i.mf_Z(v0)
  if r0 == 0 then goto L2589 end
  i.md_V_I_I_I(v0,v0.bS_I,v0.bT_I,5)
  v0.C_Z = 0
  goto L2589
  ::L2531::
  if v0.a_Lc ~= nil then goto L2573 end
  if i.ak_Z == 0 then goto L2560 end
  if v0.k_B == 0 then goto L2560 end
  i.ak_Z = 0
  v0.am_I = 0
  ::L2560::
  if i.ak_Z ~= 0 then goto L2589 end
  i.mc_V(v0)
  goto L2589
  ::L2573::
  v0.cameraX = v0.at_I
  v0.cameraY = v0.au_I
  ::L2589::
  if v0.k_B == 0 then goto L2627 end
  if v1 == 0 then goto L2627 end
  r0 = v0
  if i.tiles[v0.playerX][bit.tobit(v0.playerY + 1)] < 0 then goto L2623 end
  r1 = 1
  goto L2624
  ::L2623::
  r1 = 0
  ::L2624::
  r0.l_Z = r1
  ::L2627::
  i.resolveAction(v0)
  if v0.v_Z == 0 then goto L2764 end
  if v0.playerX < -5 then goto L2682 end
  if v0.playerX > bit.tobit(v0.mapWidth + 5) then goto L2682 end
  if v0.playerY < -5 then goto L2682 end
  if v0.playerY <= bit.tobit(v0.mapHeight + 5) then goto L2764 end
  ::L2682::
  i.mz_V(v0)
  if v0.au_Z ~= 0 then goto L2704 end
  if v0.levelId < v0.dM_I then goto L2723 end
  ::L2704::
  v0.bs_I = 0
  v0.br_I = 12
  i.state = 35
  goto L2755
  ::L2723::
  i.state = 20
  v0.bs_I = 0
  i.mbh_V(v0)
  i.mN_V(v0)
  r0 = i.me_I_I_I(6,v0.bb_I)
  i.mE_V(v0)
  ::L2755::
  i.resetClock(v0)
  v0.aM_I = -1
  ::L2764::
  do return end
end
end
