return function(P)
local a,i=P.a,P.i

-- i.java  14040   bR()V
function i.mbR_V(v0)
  local v1,r0,r1,r2
  r0 = bit.arshift(bit.band(i.layer[v0.cellX][v0.cellY],-268435456),28)
  r1 = r0
  v1 = r1
  if r0 ~= 0 then goto L31 end
  i.playSound(v0,10)
  ::L31::
  if bit.band(i.tick,1) ~= 0 then goto L42 end
  v1 = v1 + 1
  ::L42::
  r0,r1,r2 = v1,i.a_ALa[13],0
  r1 = a.ma_I_I(r1,r2)
  if r0 < r1 then goto L88 end
  r0,r1,r2 = i.layer[v0.cellX],v0.cellY,bit.band(i.layer[v0.cellX][v0.cellY],268435455)
  goto L122
  ::L88::
  r0,r1,r2 = i.layer[v0.cellX],v0.cellY,bit.bor(bit.band(i.layer[v0.cellX][v0.cellY],268435455),bit.lshift(v1,28))
  ::L122::
  r0[r1] = r2
  i.mq_V_I_I(v0.cellX,v0.cellY)
  do return end
end

-- i.java  14067   bS()V
function i.mbS_V(v0)
  local r0,r1,r2,r3
  if v0.i_B == 3 then goto L24 end
  if v0.i_B == 4 then goto L24 end
  if v0.i_B ~= 5 then goto L32 end
  ::L24::
  if v0.bossHits <= 0 then goto L32 end
  do return end
  ::L32::
  if i.cm_I < 0 then goto L67 end
  r0,r1 = i.m_AB,i.cm_I
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 1)))
  if i.m_AB[i.cm_I] ~= 0 then goto L67 end
  i.mw_V_I(v0,i.cm_I)
  ::L67::
  do return end
end

-- i.java  14078   y(I)V
function i.my_V_I(v0,v1)
  local r0,r1
  if bit.band(i.layer[v0.cellX][v0.cellY],255) ~= 14 then goto L45 end
  if bit.arshift(i.layer[v0.cellX][v0.cellY],8) ~= 255 then goto L45 end
  do return end
  ::L45::
  r0 = i.md_Z_I_I(v0,v0.cellX,v0.cellY)
  if r0 == 0 then goto L225 end
  if i.a_ALg[0].f_I == 40 then goto L86 end
  if i.a_ALg[0].f_I ~= 48 then goto L225 end
  ::L86::
  i.tiles[v0.cellX][v0.cellY] = P.byte(-1)
  r0 = v1
  if r0 == 24 then goto L132 end
  if r0 == 26 then goto L180 end
  if r0 == 27 then goto L156 end
  goto L205
  ::L132::
  i.i_AB[9] = P.byte(1)
  v0.aA_I = 7
  v0.aB_I = 0
  r0,r1 = v0,24
  goto L202
  ::L156::
  i.i_AB[9] = P.byte(2)
  v0.aA_I = 7
  v0.aB_I = 1
  r0,r1 = v0,27
  goto L202
  ::L180::
  i.i_AB[9] = P.byte(8)
  v0.aA_I = 7
  v0.aB_I = 2
  r0,r1 = v0,26
  ::L202::
  r0.aD_I = r1
  ::L205::
  i.ma_V_I_I_I_I(v0,v0.worldId,v0.levelId,v0.cellX,v0.cellY)
  ::L225::
  do return end
end

-- i.java  14119   bT()V
function i.mbT_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  r0 = i.params[v0.cellX][v0.cellY]
  r1 = r0
  v1 = r1
  if r0 <= 0 then goto L155 end
  v2 = v0.cellX
  v3 = v0.cellY
  if v1 ~= 4 then goto L117 end
  v4 = 1
  ::L36::
  if v4 >= 5 then goto L136 end
  v5 = i.g_AB[v4]
  v6 = i.g_AB[bit.tobit(v4 + 8)]
  if i.tiles[bit.tobit(v2 + v5)][bit.tobit(v3 + v6)] ~= 30 then goto L111 end
  r0,r1 = i.params[bit.tobit(v2 + v5)],bit.tobit(v3 + v6)
  r2,r3 = r0,r1
  r0[r1] = bit.tobit(r2[r3] + 1)
  i.dirty[bit.tobit(v2 + v5)][bit.tobit(v3 + v6)] = P.byte(24)
  ::L111::
  v4 = v4 + 1
  goto L36
  ::L117::
  if v1 < 16 then goto L136 end
  i.tiles[v2][v3] = P.byte(-1)
  i.mq_V_I_I(v2,v3)
  ::L136::
  i.params[v2][v3] = bit.tobit(v1 + 1)
  i.dirty[v2][v3] = P.byte(24)
  ::L155::
  do return end
end

-- i.java  14143   bU()V
function i.mbU_V(v0)
  local v1,v2,v3,r0,r1
  v1 = v0.cellX
  v2 = v0.cellY
  r0 = i.params[v1][v2]
  r1 = r0
  v3 = r1
  if r0 <= 0 then goto L66 end
  if v3 < 8 then goto L47 end
  i.mt_V_I_I(v0,v1,v2)
  i.tiles[v1][v2] = P.byte(-1)
  i.mq_V_I_I(v1,v2)
  ::L47::
  i.params[v1][v2] = bit.tobit(v3 + 1)
  i.dirty[v1][v2] = P.byte(24)
  ::L66::
  do return end
end
end
