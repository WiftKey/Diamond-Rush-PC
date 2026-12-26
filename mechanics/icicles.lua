return function(P)
local a,i=P.a,P.i

-- i.java  13270   bK()V
function i.updateIcicle(v0)
  local v1,v2,v3,v4,v5,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  i.dirty[v1][v2] = P.byte(24)
  r0 = bit.arshift(bit.band(i.params[v1][v2],56),3)
  r1 = r0
  v3 = r1
  if r0 == 0 then goto L68 end
  if r0 == 1 then goto L242 end
  if r0 == 3 then goto L304 end
  if r0 == 4 then goto L656 end
  goto L709
  ::L68::
  if v0.playerX ~= v1 then goto L97 end
  if bit.tobit(bit.tobit(v2 + 1) * 24) <= v0.cameraY then goto L97 end
  if v0.i_B ~= 3 then goto L132 end
  ::L97::
  if v0.i_B ~= 3 then goto L709 end
  if P.compare(v0.m_J,0) == 0 then goto L709 end
  if P.compare(i.tick,(v0.m_J + bit.tobit(21 - v1))) < 0 then goto L709 end
  ::L132::
  v4 = bit.tobit(v2 + 1)
  ::L137::
  v5 = i.tiles[v1][v4]
  if v0.playerY == v4 then goto L195 end
  if v5 >= 80 then goto L195 end
  if v5 == 30 then goto L195 end
  if v5 == 34 then goto L195 end
  if v5 == 35 then goto L195 end
  if v5 == 0 then goto L195 end
  v4 = v4 + 1
  goto L137
  ::L195::
  if v0.playerY == v4 then goto L212 end
  if v0.i_B ~= 3 then goto L709 end
  ::L212::
  i.params[v1][v2] = bit.bor(bit.band(i.params[v1][v2],-57),8)
  i.offsets[v1][v2] = P.byte(10)
  do return end
  ::L242::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 1)))
  if i.offsets[v1][v2] > 0 then goto L709 end
  i.layer[v1][v2] = 34
  i.params[v1][v2] = bit.bor(bit.bor(bit.band(i.params[v1][v2],-64),24),3)
  i.offsets[v1][v2] = P.byte(0)
  do return end
  ::L304::
  if i.offsets[v1][v2] > 0 then goto L643 end
  r0 = i.md_Z_I_I(v0,v1,bit.tobit(v2 + 1))
  v4 = r0
  v5 = 0
  if v4 ~= 0 then goto L363 end
  if i.tiles[v1][bit.tobit(v2 + 1)] >= 0 then goto L363 end
  if v0.j_Z == 0 then goto L561 end
  if i.water[v1][bit.tobit(v2 + 1)] == 0 then goto L561 end
  ::L363::
  if v4 == 0 then goto L382 end
  i.hurt(v0,1,48,0)
  v5 = 1
  goto L561
  ::L382::
  v5 = 1
  r0 = i.tiles[v1][bit.tobit(v2 + 1)]
  if r0 == 10 then goto L476 end
  if r0 == 18 then goto L541 end
  if r0 == 19 then goto L501 end
  if r0 == 21 then goto L549 end
  if r0 == 30 then goto L522 end
  if r0 == 43 then goto L501 end
  if r0 == 45 then goto L501 end
  if r0 == 46 then goto L501 end
  if r0 == 49 then goto L501 end
  goto L555
  ::L476::
  i.layer[v1][bit.tobit(v2 + 1)] = 32
  i.mb_V_I_I(v0,v1,bit.tobit(v2 + 1))
  v5 = 0
  goto L561
  ::L501::
  i.mp_V_I_I(v0,v1,bit.tobit(v2 + 1))
  i.tiles[v1][bit.tobit(v2 + 1)] = P.byte(-1)
  goto L561
  ::L522::
  i.playSound(v0,11)
  i.params[v1][bit.tobit(v2 + 1)] = 1
  goto L561
  ::L541::
  r0 = i.mc_Z(v0)
  goto L561
  ::L549::
  v5 = 0
  goto L561
  ::L555::
  i.playSound(v0,14)
  ::L561::
  if v5 == 0 then goto L595 end
  i.params[v1][v2] = bit.bor(bit.band(i.params[v1][v2],-64),32)
  i.offsets[v1][v2] = P.byte(0)
  do return end
  ::L595::
  i.tiles[v1][v2] = P.byte(-1)
  i.tiles[v1][bit.tobit(v2 + 1)] = P.byte(44)
  i.params[v1][bit.tobit(v2 + 1)] = i.params[v1][v2]
  r0,r1,r2 = i.offsets[v1],bit.tobit(v2 + 1),19
  goto L703
  ::L643::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 5)))
  do return end
  ::L656::
  if bit.band(i.tick,1) ~= 0 then goto L709 end
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] + 1)))
  r0,r1,r2 = i.offsets[v1][v2],i.a_ALa[27],4
  r1 = a.ma_I_I(r1,r2)
  if r0 ~= r1 then goto L709 end
  r0,r1,r2 = i.tiles[v1],v2,-1
  ::L703::
  r0[r1] = P.byte(r2)
  i.mq_V_I_I(v1,v2)
  ::L709::
  do return end
end
end
