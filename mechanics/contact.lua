return function(P)
local i=P.i

-- i.java  13532   o(II)V
function i.mo_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,r0
  v3 = v0.cellX
  v4 = v0.cellY
  if v1 ~= 23 then goto L21 end
  r0 = -1
  goto L22
  ::L21::
  r0 = 1
  ::L22::
  v5 = r0
  i.dirty[v3][v4] = P.byte(24)
  if v0.playerY ~= v4 then goto L84 end
  v6 = 0
  ::L46::
  if v6 > v2 then goto L84 end
  v7 = bit.tobit(v3 + bit.tobit(v6 * v5))
  if v0.playerX ~= v7 then goto L78 end
  i.hurt(v0,1,64,0)
  ::L78::
  v6 = v6 + 1
  goto L46
  ::L84::
  do return end
end

-- i.java  13547   bQ()V
function i.mbQ_V(v0)
  local v1,v2,v3,r0,r1,r2,r3
  v1 = 0
  v2 = -1
  v3 = 0
  r0 = v0.aD_I
  if r0 == 2 then goto L412 end
  if r0 == 4 then goto L382 end
  if r0 == 5 then goto L397 end
  if r0 == 6 then goto L429 end
  if r0 == 7 then goto L497 end
  if r0 == 24 then goto L245 end
  if r0 == 26 then goto L232 end
  if r0 == 27 then goto L258 end
  if r0 == 40 then goto L271 end
  if r0 == 41 then goto L302 end
  if r0 == 42 then goto L284 end
  if r0 == 51 then goto L508 end
  if r0 == 52 then goto L508 end
  if r0 == 53 then goto L508 end
  goto L593
  ::L232::
  v1 = 1
  v0.bm_I = 25
  v3 = 1
  goto L593
  ::L245::
  v3 = 1
  v1 = 1
  v0.bm_I = 22
  goto L593
  ::L258::
  v3 = 1
  v1 = 1
  v0.bm_I = 23
  goto L593
  ::L271::
  v3 = 1
  v1 = 1
  v0.bm_I = 24
  goto L593
  ::L284::
  v3 = 1
  v1 = 1
  v0.n_Z = 1
  v0.bm_I = 11
  goto L593
  ::L302::
  r0 = i.me_Z(v0)
  if r0 == 0 then goto L318 end
  v0.aj_Z = 1
  i.resetClock(v0)
  ::L318::
  r0 = v0
  r1 = r0
  r0.gems = bit.tobit(r1.gems + v0.aC_I)
  r0 = v0
  r1 = r0
  r0.gemsLeft = bit.tobit(r1.gemsLeft - v0.aC_I)
  if v0.gemsLeft > 0 then goto L377 end
  r0 = i.me_Z(v0)
  if r0 ~= 0 then goto L377 end
  i.tiles[v0.Q_I][v0.R_I] = P.byte(-1)
  v0.gemsLeft = 0
  ::L377::
  v2 = 3
  goto L593
  ::L382::
  v2 = 2
  r0 = v0
  r1 = r0
  r0.goldKeys = bit.tobit(r1.goldKeys + 1)
  goto L593
  ::L397::
  r0 = v0
  r1 = r0
  r0.silverKeys = bit.tobit(r1.silverKeys + 1)
  v2 = 1
  goto L593
  ::L412::
  r0 = v0
  r1 = r0
  r0.bb_I = bit.tobit(r1.bb_I + 1)
  v3 = 1
  v2 = 0
  goto L593
  ::L429::
  r0 = v0
  r1 = r0
  r0.lives = bit.tobit(r1.lives + 1)
  i.e_AAB[v0.playerX][v0.playerY] = P.byte(-1)
  r0,r1 = i.d_AAI[v0.playerX],v0.playerY
  r2,r3 = r0,r1
  r0[r1] = bit.bor(r2[r3],256)
  v2 = 0
  i.ma_V_I_I_I_I(v0,v0.worldId,v0.levelId,v0.playerX,v0.playerY)
  goto L593
  ::L497::
  i.setHealth(v0,127)
  v2 = 4
  goto L593
  ::L508::
  i.ma_V_I_I_I_I(v0,v0.worldId,v0.levelId,v0.playerX,v0.playerY)
  v2 = 0
  v1 = 1
  i.resetClock(v0)
  v0.f_Z = 1
  if v0.aD_I ~= 53 then goto L555 end
  r0,r1 = v0,0
  goto L571
  ::L555::
  if v0.aD_I ~= 51 then goto L569 end
  r0,r1 = v0,1
  goto L571
  ::L569::
  r0,r1 = v0,2
  ::L571::
  r0.s_I = r1
  r0,r1 = i.i_AB,2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],bit.lshift(1,v0.s_I))))
  i.writeProfile(v0)
  ::L593::
  if v1 == 0 then goto L603 end
  i.mn_V_I(v0,47)
  ::L603::
  if v2 == -1 then goto L623 end
  i.md_V_I_I_I(v0,v0.playerX,bit.tobit(v0.playerY - 1),v2)
  ::L623::
  if v3 == 0 then goto L669 end
  i.d_AB[bit.lshift(v0.X_I,1)] = P.byte(P.byte(v0.playerX))
  i.d_AB[bit.tobit(bit.lshift(v0.X_I,1) + 1)] = P.byte(P.byte(v0.playerY))
  r0 = v0
  r1 = r0
  r0.X_I = bit.tobit(r1.X_I + 1)
  ::L669::
  i.mB_V(v0)
  v0.aD_I = -1
  do return end
end
end
