return function(P)
local i=P.i

-- i.java  12837   bG()V
function i.mbG_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2
  v1 = v0.cellX
  r0 = v0.cellY
  r1 = r0
  v2 = r1
  v3 = bit.tobit(r0 + 1)
  r0 = i.params[v1][v3]
  r1 = r0
  v4 = r1
  r0 = bit.band(r0,7)
  if r0 == 2 then goto L58 end
  if r0 == 4 then goto L52 end
  goto L62
  ::L52::
  r0 = bit.tobit(v1 + 1)
  goto L79
  ::L58::
  r0 = v1
  goto L77
  ::L62::
  if bit.band(v4,16) ~= 0 then goto L76 end
  r0 = bit.tobit(v1 + 1)
  goto L79
  ::L76::
  r0 = v1
  ::L77::
  r0 = bit.tobit(r0 - 1)
  ::L79::
  v5 = r0
  v6 = bit.tobit(bit.arshift(i.params[v1][v2],24) * 3)
  if i.tiles[v5][v2] >= 0 then goto L140 end
  i.e_AB[bit.tobit(v6 + 2)] = P.byte(P.byte(v2))
  i.e_AB[bit.tobit(v6 + 1)] = P.byte(P.byte(v5))
  r0,r1,r2 = i.e_AB,bit.tobit(v6 + 0),P.byte(v5)
  goto L148
  ::L140::
  r0,r1,r2 = i.e_AB,bit.tobit(v6 + 2),-1
  ::L148::
  r0[r1] = P.byte(r2)
  do return end
end

-- i.java  12885   d(B)V
function i.md_V_B(v0,v1)
  local v2,v3,v4,v5,v6,v7,r0,r1,r2,r3
  v2 = v0.cellX
  v3 = v0.cellY
  if i.offsets[v2][v3] ~= 6 then goto L52 end
  if bit.band(i.layer[v2][v3],255) ~= 6 then goto L52 end
  i.mr_V_I(v0,bit.arshift(i.layer[v2][v3],8))
  ::L52::
  if i.offsets[v2][v3] > 0 then goto L301 end
  r0 = i.params[v2][v3]
  r1 = r0
  v4 = r1
  r0 = bit.band(r0,7)
  r1 = r0
  v5 = r1
  if r0 ~= 2 then goto L90 end
  r0 = bit.bor(v4,16)
  goto L101
  ::L90::
  if v5 ~= 4 then goto L103 end
  r0 = bit.band(v4,-17)
  ::L101::
  v4 = r0
  ::L103::
  v6 = bit.tobit(v3 + 1)
  if i.tiles[v2][v6] >= 0 then goto L256 end
  r0 = i.md_Z_I_I(v0,v2,v6)
  if r0 == 0 then goto L136 end
  if v0.aW_I == 0 then goto L256 end
  ::L136::
  i.tiles[v2][bit.tobit(v3 - 1)] = P.byte(-1)
  i.tiles[v2][v6] = P.byte(v1)
  i.params[v2][v6] = bit.bor(bit.band(v4,-8),3)
  i.params[v2][v3] = bit.bor(i.params[v2][bit.tobit(v3 - 1)],8)
  i.offsets[v2][v6] = P.byte(18)
  v7 = bit.tobit(v3 - 2)
  i.dirty[bit.tobit(v2 - 1)][v7] = P.byte(48)
  i.dirty[v2][v7] = P.byte(48)
  i.dirty[bit.tobit(v2 + 1)][v7] = P.byte(48)
  i.mq_V_I_I(v2,v3)
  if v1 ~= 48 then goto L314 end
  i.mbG_V(v0)
  goto L314
  ::L256::
  if bit.band(v4,7) ~= 3 then goto L284 end
  r0 = i.md_Z_I_I(v0,v2,bit.tobit(v3 + 1))
  if r0 == 0 then goto L284 end
  i.hurt(v0,2,48,0)
  ::L284::
  i.params[v2][v3] = bit.bor(bit.band(v4,-8),0)
  goto L314
  ::L301::
  r0,r1 = i.offsets[v2],v3
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 6)))
  ::L314::
  i.dirty[v2][v3] = P.byte(24)
  i.dirty[v2][bit.tobit(v3 - 1)] = P.byte(24)
  do return end
end

-- i.java  12940   bH()V
function i.mbH_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  i.dirty[v1][v2] = P.byte(24)
  if i.offsets[v1][v2] > 0 then goto L325 end
  v3 = bit.tobit(v2 - 1)
  v4 = bit.tobit(v2 + 1)
  r0 = P.byte(bit.band(i.layer[v1][v3],255))
  r1 = r0
  v5 = r1
  if r0 == 34 then goto L65 end
  if v5 ~= 37 then goto L76 end
  ::L65::
  r0,r1,r2 = i.layer[v1],v3,37
  goto L108
  ::L76::
  if v5 == 35 then goto L109 end
  r0 = i.me_Z_I_I(v1,v3)
  if r0 == 0 then goto L109 end
  i.offsets[v1][v3] = P.byte(18)
  r0,r1,r2 = i.layer[v1],v3,35
  ::L108::
  r0[r1] = r2
  ::L109::
  v6 = i.tiles[v1][v2]
  if i.tiles[v1][v3] >= 0 then goto L228 end
  r0 = i.md_Z_I_I(v0,v1,v3)
  if r0 ~= 0 then goto L228 end
  if v5 ~= 35 then goto L228 end
  if v6 == 32 then goto L228 end
  if v6 == 21 then goto L228 end
  if i.tiles[v1][v2] == -1 then goto L228 end
  i.offsets[v1][v3] = P.byte(18)
  i.tiles[v1][v3] = P.byte(i.tiles[v1][v2])
  i.params[v1][v3] = bit.bor(bit.band(i.params[v1][v2],-8),1)
  i.tiles[v1][v2] = P.byte(-1)
  i.mb_V_I_I(v0,v1,v2)
  goto L234
  ::L228::
  i.mc_V_I_I(v0,v1,v2)
  ::L234::
  if bit.band(i.layer[v1][v4],255) == 35 then goto L295 end
  if i.tiles[v1][v4] == 47 then goto L295 end
  if i.layer[v1][v2] ~= 37 then goto L287 end
  r0,r1,r2 = i.layer[v1],v2,34
  goto L294
  ::L287::
  r0,r1,r2 = i.layer[v1],v2,-1
  ::L294::
  r0[r1] = r2
  ::L295::
  i.dirty[v1][v3] = P.byte(24)
  if i.tiles[v1][v2] >= 0 then goto L338 end
  r0,r1,r2 = i.offsets[v1],v2,18
  goto L337
  ::L325::
  r0,r1 = i.offsets[v1],v2
  r2,r3 = r0,r1
  r2 = P.byte(bit.tobit(r2[r3] - 6))
  ::L337::
  r0[r1] = P.byte(r2)
  ::L338::
  do return end
end

-- i.java  13016   e(II)Z
function i.me_Z_I_I(v0,v1)
  local v2,v3
  v2 = i.tiles[v0][v1]
  v3 = bit.band(i.layer[v0][v1],255)
  if v2 >= 80 then goto L87 end
  if v2 == 30 then goto L87 end
  if v2 == 10 then goto L87 end
  if v2 == 37 then goto L87 end
  if v2 == 34 then goto L87 end
  if v2 == 35 then goto L87 end
  if v3 == 14 then goto L87 end
  if v3 == 33 then goto L87 end
  if v3 == 15 then goto L87 end
  if v3 == 4 then goto L87 end
  if v3 == 16 then goto L87 end
  do return 1 end
  ::L87::
  do return 0 end
end

-- i.java  13032   f(II)Z
function i.mf_Z_I_I(v0,v1)
  local v2,v3
  v2 = i.tiles[v0][v1]
  v3 = bit.band(i.layer[v0][v1],255)
  if v2 ~= -1 then goto L50 end
  if v3 == 14 then goto L50 end
  if v3 == 33 then goto L50 end
  if v3 == 5 then goto L50 end
  if v3 == 28 then goto L50 end
  do return 1 end
  ::L50::
  do return 0 end
end

-- i.java  13038   g(II)Z
function i.mg_Z_I_I(v0,v1)
  local v2,v3
  v2 = i.tiles[v0][v1]
  v3 = bit.band(i.layer[v0][v1],255)
  if v2 ~= -1 then goto L73 end
  if v3 == 14 then goto L73 end
  if v3 == 33 then goto L73 end
  if v3 == 4 then goto L73 end
  if v3 == 32 then goto L73 end
  if v3 ~= 7 then goto L71 end
  if bit.band(bit.arshift(i.layer[v0][v1],8),240) == 0 then goto L73 end
  ::L71::
  do return 1 end
  ::L73::
  do return 0 end
end

-- i.java  13044   bI()V
function i.mbI_V(v0)
  local v1,v2,r0
  v1 = bit.tobit(v0.cellY - 1)
  if i.water == nil then goto L51 end
  if i.water[v0.cellX][v0.cellY] == 0 then goto L51 end
  if i.water[v0.cellX][bit.tobit(v0.cellY - 1)] ~= 0 then goto L51 end
  r0 = 1
  goto L52
  ::L51::
  r0 = 0
  ::L52::
  v2 = r0
  if bit.band(i.params[v0.cellX][v0.cellY],7) ~= 0 then goto L204 end
  if bit.band(i.layer[v0.cellX][v1],255) == 35 then goto L204 end
  r0 = i.me_Z_I_I(v0.cellX,v1)
  if r0 == 0 then goto L204 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v0.cellX - 1),v0.cellY)
  if r0 ~= 0 then goto L136 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v0.cellX + 1),v0.cellY)
  if r0 == 0 then goto L146 end
  ::L136::
  if bit.band(v0.playerFlags,8) ~= 0 then goto L204 end
  ::L146::
  if i.tiles[v0.cellX][bit.tobit(v0.cellY + 1)] >= 0 then goto L168 end
  if v2 == 0 then goto L204 end
  ::L168::
  i.layer[v0.cellX][v1] = 35
  i.offsets[v0.cellX][v1] = P.byte(18)
  i.dirty[v0.cellX][v1] = P.byte(24)
  ::L204::
  do return end
end
end
