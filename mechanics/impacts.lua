return function(P)
local a,i=P.a,P.i

-- i.java  14836   z(I)V
function i.mz_V_I(v0,v1)
  local v2,v3,v4,r0,r1,r2
  v2 = v0.cellX
  v3 = v0.cellY
  v4 = bit.arshift(i.layer[v2][v3],8)
  i.layer[v2][v3] = bit.bor(bit.lshift(v4,8),v1)
  if i.offsets[v2][v3] > 0 then goto L210 end
  if v4 ~= 0 then goto L127 end
  r0 = i.md_Z_I_I(v0,v2,v3)
  if r0 == 0 then goto L210 end
  if v0.moveLeft > 0 then goto L210 end
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.band(r1.playerFlags,-2049)
  i.layer[v2][v3] = bit.bor(256,v1)
  r0 = v0.k_J
  r1 = P.currentTimeMillis()
  r0 = math.abs((r0 - r1))
  if P.compare(r0,5000) < 0 then goto L115 end
  r0,r1 = v0,40
  goto L118
  ::L115::
  r0,r1 = v0,48
  ::L118::
  i.mn_V_I(r0,r1)
  i.playSound(v0,3)
  do return end
  ::L127::
  if bit.band(bit.arshift(i.tick,1),1) ~= 0 then goto L210 end
  r0 = i.a_ALa
  if v1 ~= 14 then goto L151 end
  r1 = 8
  goto L153
  ::L151::
  r1 = 22
  ::L153::
  if r0[r1] == nil then goto L210 end
  r0,r1 = v4,i.a_ALa
  if v1 ~= 14 then goto L173 end
  r2 = 8
  goto L175
  ::L173::
  r2 = 22
  ::L175::
  r1,r2 = r1[r2],0
  r1 = a.ma_I_I(r1,r2)
  if r0 >= bit.tobit(r1 - 1) then goto L210 end
  i.layer[v2][v3] = bit.bor(bit.lshift(bit.tobit(v4 + 1),8),v1)
  i.dirty[v2][v3] = P.byte(24)
  ::L210::
  do return end
end

-- i.java  14867   i(II)Z
function i.mi_Z_I_I(v0,v1,v2)
  local v3,v4,v5,r0
  v3 = bit.tobit(v2 - 1)
  v4 = bit.tobit(v1 - 1)
  v5 = bit.tobit(v1 + 1)
  if i.offsets[v1][v3] > 6 then goto L107 end
  r0 = i.mj_Z_I_I(v1,v3)
  if r0 == 0 then goto L71 end
  if bit.band(i.params[v1][v3],7) == 3 then goto L213 end
  if i.tiles[v1][v2] == 16 then goto L71 end
  if i.tiles[v1][v3] ~= 1 then goto L213 end
  ::L71::
  if i.tiles[v1][v3] == 46 then goto L213 end
  if i.tiles[v1][v3] == 14 then goto L213 end
  if i.tiles[v1][v3] == 48 then goto L213 end
  ::L107::
  if i.offsets[v5][v2] > 0 then goto L160 end
  if i.tiles[v5][v2] ~= 14 then goto L160 end
  if bit.band(i.params[v5][v2],8) == 0 then goto L160 end
  if bit.band(i.params[v5][v2],7) ~= 3 then goto L213 end
  ::L160::
  if i.offsets[v4][v2] > 0 then goto L215 end
  if i.tiles[v4][v2] ~= 14 then goto L215 end
  if bit.band(i.params[v4][v2],8) ~= 0 then goto L215 end
  if bit.band(i.params[v4][v2],7) == 3 then goto L215 end
  ::L213::
  do return 1 end
  ::L215::
  do return 0 end
end

-- i.java  14882   j(II)Z
function i.mj_Z_I_I(v0,v1)
  local r0
  if i.tiles[v0][v1] < 0 then goto L74 end
  r0 = i.tiles[v0][v1]
  if r0 == 0 then goto L72 end
  if r0 == 1 then goto L72 end
  if r0 == 8 then goto L72 end
  if r0 == 9 then goto L72 end
  goto L74
  ::L72::
  do return 1 end
  ::L74::
  do return 0 end
end

-- i.java  14902   q(II)V
function i.mq_V_I_I(v0,v1)
  local v2,v3,v4,v5
  v2 = bit.tobit(v0 - 1)
  v3 = bit.tobit(v0 + 1)
  v4 = bit.tobit(v1 - 1)
  v5 = bit.tobit(v1 + 1)
  i.dirty[v2][v4] = P.byte(48)
  i.dirty[v0][v4] = P.byte(48)
  i.dirty[v3][v4] = P.byte(48)
  i.dirty[v2][v1] = P.byte(48)
  i.dirty[v0][v1] = P.byte(48)
  i.dirty[v3][v1] = P.byte(48)
  i.dirty[v2][v5] = P.byte(48)
  i.dirty[v0][v5] = P.byte(48)
  i.dirty[v3][v5] = P.byte(48)
  do return end
end
end
