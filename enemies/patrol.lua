return function(P)
local i=P.i

-- i.java  14308   bW()V
function i.mbW_V(v0)
  local v1,v2,v3,r0,r1
  v1 = v0.cellX
  v2 = v0.cellY
  r0 = i.params[v1][v2]
  r1 = r0
  v3 = r1
  if r0 <= 0 then goto L59 end
  i.tiles[v1][v2] = P.byte(-1)
  i.layer[v1][v2] = 32
  i.mq_V_I_I(v1,v2)
  i.mt_V_I_I(v0,v1,v2)
  i.dirty[v1][v2] = P.byte(24)
  ::L59::
  do return end
end

-- i.java  14320   bX()V
function i.mbX_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  i.dirty[v1][v2] = P.byte(24)
  if i.offsets[v1][v2] ~= 0 then goto L651 end
  r0 = i.params[v1][v2]
  r1 = r0
  v3 = r1
  if bit.band(r0,1) ~= 0 then goto L47 end
  r0 = -1
  goto L48
  ::L47::
  r0 = 1
  ::L48::
  v4 = r0
  v5 = i.tiles[bit.tobit(v1 + v4)][v2]
  v6 = bit.band(i.layer[bit.tobit(v1 + v4)][v2],255)
  v7 = 0
  r0 = bit.arshift(v3,1)
  r1 = r0
  v8 = r1
  if r0 <= 0 then goto L570 end
  if v5 >= 0 then goto L160 end
  if v6 == 14 then goto L160 end
  if v6 == 33 then goto L160 end
  i.params[bit.tobit(v1 + v4)][v2] = bit.bor(bit.lshift(bit.tobit(v8 - 1),1),bit.band(v3,1))
  i.dirty[bit.tobit(v1 + v4)][v2] = P.byte(30)
  i.offsets[bit.tobit(v1 + v4)][v2] = P.byte(18)
  v5 = 32
  goto L573
  ::L160::
  if v5 == 32 then goto L573 end
  v9 = i.params[bit.tobit(v1 + v4)][v2]
  v10 = 0
  if v5 ~= 48 then goto L197 end
  if bit.band(v9,8) ~= 0 then goto L573 end
  ::L197::
  r0 = v5
  if r0 == 0 then goto L417 end
  if r0 == 1 then goto L412 end
  if r0 == 2 then goto L412 end
  if r0 == 4 then goto L412 end
  if r0 == 5 then goto L412 end
  if r0 == 6 then goto L412 end
  if r0 == 7 then goto L412 end
  if r0 == 8 then goto L417 end
  if r0 == 9 then goto L417 end
  if r0 == 11 then goto L417 end
  if r0 == 14 then goto L417 end
  if r0 == 19 then goto L417 end
  if r0 == 43 then goto L417 end
  if r0 == 47 then goto L417 end
  if r0 == 48 then goto L417 end
  if r0 == 49 then goto L417 end
  goto L564
  ::L412::
  v10 = P.neg(v4)
  ::L417::
  i.playSound(v0,12)
  v0.o_B = 0
  v0.bi_I = bit.tobit(bit.tobit(v0.playerX - bit.tobit(v1 + v4)) + v10)
  v0.bg_I = bit.tobit(v1 + v4)
  v0.bh_I = v2
  if v0.bf_I ~= -1 then goto L529 end
  r0 = v5
  if r0 == 0 then goto L508 end
  if r0 == 8 then goto L508 end
  if r0 == 9 then goto L508 end
  if r0 == 47 then goto L508 end
  goto L523
  ::L508::
  r0 = bit.band(v9,-28673)
  r1 = r0
  v9 = r1
  v9 = bit.band(r0,-513)
  ::L523::
  v0.bf_I = v9
  ::L529::
  if v0.bi_I >= 0 then goto L550 end
  v0.be_I = bit.bor(bit.band(v9,-8),4)
  goto L573
  ::L550::
  v0.be_I = bit.bor(bit.band(v9,-8),2)
  goto L573
  ::L564::
  if v5 == -1 then goto L573 end
  ::L570::
  v7 = 1
  ::L573::
  if v7 == 0 then goto L637 end
  v9 = 1
  ::L581::
  if v9 > 3 then goto L637 end
  if i.tiles[bit.tobit(v0.playerX + bit.tobit(v4 * v9))][v0.playerY] ~= 32 then goto L631 end
  i.tiles[bit.tobit(v0.playerX + bit.tobit(v4 * v9))][v0.playerY] = P.byte(-1)
  ::L631::
  v9 = v9 + 1
  goto L581
  ::L637::
  r0,r1,r2 = i.tiles[bit.tobit(v1 + v4)],v2,v5
  goto L663
  ::L651::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r2 = P.byte(bit.tobit(r2[r3] - 6))
  ::L663::
  r0[r1] = P.byte(r2)
  i.mq_V_I_I(v1,v2)
  do return end
end
end
