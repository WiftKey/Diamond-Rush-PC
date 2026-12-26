return function(P)
local a,c,i=P.a,P.c,P.i

-- i.java  12273   a(IIIII)V
function i.ma_V_I_I_I_I_I(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,r0,r1
  if bit.tobit(v1 + v3) <= 0 then goto L34 end
  if bit.tobit(v1 + v3) >= v0.mapWidth then goto L34 end
  if bit.tobit(v2 + v4) <= 0 then goto L34 end
  if bit.tobit(v2 + v4) < v0.mapHeight then goto L35 end
  ::L34::
  do return end
  ::L35::
  v6 = v3
  v7 = v4
  r0 = bit.band(i.layer[bit.tobit(v1 + v3)][bit.tobit(v2 + v4)],255)
  r1 = r0
  v9 = r1
  if r0 == 8 then goto L88 end
  if r0 == 9 then goto L88 end
  goto L180
  ::L88::
  v8 = bit.arshift(i.layer[bit.tobit(v1 + v3)][bit.tobit(v2 + v4)],8)
  if v5 ~= 1 then goto L120 end
  r0 = bit.bor(v8,512)
  goto L126
  ::L120::
  r0 = bit.band(v8,-513)
  ::L126::
  v8 = r0
  i.layer[bit.tobit(v1 + v3)][bit.tobit(v2 + v4)] = bit.bor(bit.lshift(v8,8),v9)
  i.ma_V_I_I_I_I_I(v0,bit.tobit(v1 + v3),bit.tobit(v2 + v4),v6,v7,v5)
  i.ma_V_I_I_I_I_I(v0,bit.tobit(v1 + v3),bit.tobit(v2 + v4),0,1,v5)
  ::L180::
  do return end
end

-- i.java  12288   d(II)Z
function i.md_Z_I_I(v0,v1,v2)
  if v1 ~= v0.playerX then goto L18 end
  if v2 ~= v0.playerY then goto L18 end
  do return 1 end
  ::L18::
  do return 0 end
end

-- i.java  12292   u(I)V
function i.mu_V_I(v0,v1)
  local v2,r0,r1,r2,r3
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.k_B = r3
  r0.j_B = r1
  v2 = 0
  ::L12::
  if v2 >= i.p_AB.n then goto L44 end
  if i.p_AB[v2] ~= v1 then goto L38 end
  v0.a_Lc = i.a_ALc[v2]
  ::L38::
  v2 = v2 + 1
  goto L12
  ::L44::
  r0 = c.ma_AB(v0.a_Lc)
  do return end
end

-- i.java  12304   f()Z
function i.mf_Z(v0)
  local v1,v2,r0,r1
  if v0.cameraX >= v0.ci_I then goto L38 end
  r0 = v0
  r1 = r0
  r0.cameraX = bit.tobit(r1.cameraX + v0.ck_I)
  if v0.cameraX <= v0.ci_I then goto L81 end
  goto L73
  ::L38::
  if v0.cameraX <= v0.ci_I then goto L81 end
  r0 = v0
  r1 = r0
  r0.cameraX = bit.tobit(r1.cameraX - v0.ck_I)
  if v0.cameraX >= v0.ci_I then goto L81 end
  ::L73::
  v0.cameraX = v0.ci_I
  ::L81::
  if v0.cameraY >= v0.cj_I then goto L119 end
  r0 = v0
  r1 = r0
  r0.cameraY = bit.tobit(r1.cameraY + v0.ck_I)
  if v0.cameraY <= v0.cj_I then goto L162 end
  goto L154
  ::L119::
  if v0.cameraY <= v0.cj_I then goto L162 end
  r0 = v0
  r1 = r0
  r0.cameraY = bit.tobit(r1.cameraY - v0.ck_I)
  if v0.cameraY >= v0.cj_I then goto L162 end
  ::L154::
  v0.cameraY = v0.cj_I
  ::L162::
  v1 = 0
  v2 = 0
  if v0.cameraX >= 0 then goto L181 end
  v0.cameraX = 0
  goto L228
  ::L181::
  if v0.cameraX <= bit.tobit(bit.tobit(v0.mapWidth * 24) - 240) then goto L217 end
  v0.cameraX = bit.tobit(bit.tobit(v0.mapWidth * 24) - 240)
  goto L228
  ::L217::
  if v0.cameraX ~= v0.ci_I then goto L230 end
  ::L228::
  v1 = 1
  ::L230::
  if v0.cameraY >= 0 then goto L245 end
  v0.cameraY = 0
  goto L298
  ::L245::
  if v0.cameraY <= bit.tobit(bit.tobit(bit.tobit(v0.mapHeight * 24) - 320) + 80) then goto L287 end
  v0.cameraY = bit.tobit(bit.tobit(bit.tobit(v0.mapHeight * 24) - 320) + 80)
  goto L298
  ::L287::
  if v0.cameraY ~= v0.cj_I then goto L300 end
  ::L298::
  v2 = 1
  ::L300::
  if v1 == 0 then goto L332 end
  if v2 == 0 then goto L332 end
  v0.at_I = v0.cameraX
  v0.au_I = v0.cameraY
  v0.am_I = 70
  do return 1 end
  ::L332::
  do return 0 end
end

-- i.java  12383   bE()V
function i.mbE_V(v0)
  local v1,r0,r1
  r0 = v0.cl_I
  if r0 == 1 then goto L36 end
  if r0 == 2 then goto L61 end
  if r0 == 3 then goto L199 end
  if r0 == 4 then goto L223 end
  goto L254
  ::L36::
  v0.ck_I = 8
  r0 = i.mf_Z(v0)
  if r0 == 0 then goto L254 end
  v0.cl_I = 2
  v0.dn_I = 40
  do return end
  ::L61::
  r0 = v0
  r1 = r0
  r0.dn_I = bit.tobit(r1.dn_I - 1)
  if v0.dn_I ~= 30 then goto L118 end
  r0 = bit.arshift(i.layer[v0.dl_I][v0.dm_I],8)
  r1 = r0
  v1 = r1
  if bit.band(r0,240) == 0 then goto L254 end
  i.mj_V_I_I(v0,v0.dl_I,v0.dm_I)
  do return end
  ::L118::
  if v0.dn_I ~= 0 then goto L254 end
  v0.cl_I = 3
  v0.ci_I = bit.tobit(bit.tobit(v0.playerX * 24) - 108)
  v0.cj_I = bit.tobit(bit.tobit(v0.playerY * 24) - 108)
  v0.ck_I = 5
  v0.e_String = i.a_AString[i.l_AB[i.cm_I]]
  r0 = a.ma_I_String(i.a_ALa[41],v0.e_String)
  v0.dk_I = 80
  do return end
  ::L199::
  r0 = i.mf_Z(v0)
  if r0 == 0 then goto L254 end
  v0.dn_I = 20
  v0.cl_I = 4
  v0.am_I = 0
  do return end
  ::L223::
  r0 = v0
  r1 = r0
  r0.dn_I = bit.tobit(r1.dn_I - 1)
  if v0.dn_I ~= 0 then goto L254 end
  v0.am_I = 0
  v0.cl_I = 0
  i.ak_Z = 1
  ::L254::
  do return end
end

-- i.java  12429   v(I)V
function i.mv_V_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,r0,r1
  i.playSound(v0,1)
  v2 = bit.tobit(v0.mapWidth - 1)
  v3 = bit.tobit(v0.mapHeight - 1)
  v4 = 1
  ::L22::
  if v4 >= v3 then goto L240 end
  v5 = 1
  ::L31::
  if v5 >= v2 then goto L234 end
  if bit.band(i.layer[v5][v4],255) ~= 17 then goto L228 end
  if bit.arshift(i.layer[v5][v4],8) ~= v1 then goto L228 end
  v6 = -1
  v7 = -1
  if i.tiles[v5][v4] ~= 18 then goto L100 end
  v6 = v5
  r0 = v4
  goto L184
  ::L100::
  r0 = bit.band(i.layer[v5][bit.tobit(v4 - 1)],255)
  r1 = r0
  v8 = r1
  if r0 == 7 then goto L152 end
  if r0 == 14 then goto L176 end
  if r0 == 33 then goto L176 end
  goto L186
  ::L152::
  r0 = bit.arshift(i.layer[v5][bit.tobit(v4 - 1)],8)
  r1 = r0
  v9 = r1
  if bit.band(r0,240) == 0 then goto L186 end
  ::L176::
  v6 = v5
  r0 = bit.tobit(v4 - 1)
  ::L184::
  v7 = r0
  ::L186::
  if v6 == -1 then goto L228 end
  v0.dl_I = v6
  v0.dm_I = v7
  v0.ci_I = bit.tobit(bit.tobit(24 * v6) - 108)
  v0.cj_I = bit.tobit(bit.tobit(24 * v7) - 108)
  ::L228::
  v5 = v5 + 1
  goto L31
  ::L234::
  v4 = v4 + 1
  goto L22
  ::L240::
  do return end
end

-- i.java  12476   w(I)V
function i.mw_V_I(v0,v1)
  local v2,v3,v4,v5,v6,r0,r1
  i.playSound(v0,8)
  v2 = bit.tobit(v0.mapWidth - 1)
  v3 = bit.tobit(v0.mapHeight - 1)
  v4 = 1
  ::L23::
  if v4 >= v3 then goto L163 end
  v5 = 1
  ::L32::
  if v5 >= v2 then goto L157 end
  if bit.band(i.layer[v5][v4],255) ~= 17 then goto L151 end
  if bit.arshift(i.layer[v5][v4],8) ~= v1 then goto L151 end
  r0 = bit.band(i.layer[v5][bit.tobit(v4 - 1)],255)
  r1 = r0
  v6 = r1
  if r0 == 7 then goto L124 end
  if r0 == 14 then goto L136 end
  if r0 == 33 then goto L136 end
  goto L151
  ::L124::
  i.mi_V_I_I(v5,bit.tobit(v4 - 1))
  goto L151
  ::L136::
  i.layer[v5][bit.tobit(v4 - 1)] = bit.bor(0,v6)
  ::L151::
  v5 = v5 + 1
  goto L32
  ::L157::
  v4 = v4 + 1
  goto L23
  ::L163::
  do return end
end
end
