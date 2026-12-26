return function(P)
local i=P.i

-- i.java  8138   c()Z
function i.mc_Z(v0)
  local v1,r0,r1
  if v0.x_B ~= 3 then goto L69 end
  v1 = bit.band(i.layer[v0.playerX][v0.playerY],255)
  if v0.cf_I ~= 0 then goto L67 end
  if v1 == 15 then goto L67 end
  if v1 == 16 then goto L67 end
  i.playSound(v0,0)
  if v0.ce_I > 0 then goto L62 end
  r0,r1 = v0,1
  goto L64
  ::L62::
  r0,r1 = v0,-1
  ::L64::
  r0.cf_I = r1
  ::L67::
  do return 1 end
  ::L69::
  do return 0 end
end

-- i.java  8162   c(III)V
function i.mc_V_I_I_I(v0,v1,v2,v3)
  local v4,r0,r1
  v4 = i.params[v2][v3]
  if v1 ~= 43 then goto L114 end
  if bit.band(v4,248) ~= 0 then goto L114 end
  if bit.band(v4,98304) ~= 0 then goto L48 end
  i.tiles[v2][v3] = P.byte(-1)
  i.mp_V_I_I(v0,v2,v3)
  do return end
  ::L48::
  r0 = bit.tobit(v4 - 32768)
  r1 = r0
  v4 = r1
  r0 = bit.bor(bit.band(r0,-16646145),bit.lshift(v2,17))
  r1 = r0
  v4 = r1
  r0 = bit.bor(bit.band(r0,-2130706433),bit.lshift(v3,24))
  r1 = r0
  v4 = r1
  if bit.band(r0,7) == 1 then goto L97 end
  if bit.band(v4,7) ~= 3 then goto L106 end
  ::L97::
  r0 = bit.bor(v4,-2147483648)
  goto L112
  ::L106::
  r0 = bit.band(v4,2147483647)
  ::L112::
  v4 = r0
  ::L114::
  v4 = bit.bor(bit.band(v4,-249),120)
  i.params[v2][v3] = v4
  do return end
end

-- i.java  8182   bd()V
function i.mbd_V(v0)
  local v1,v2,r0,r1,r2
  v2 = bit.arshift(i.layer[v0.cellX][v0.cellY],8)
  v2 = v2 + 1
  if v2 < 16 then goto L42 end
  r0,r1,r2 = i.layer[v0.cellX],v0.cellY,-1
  goto L76
  ::L42::
  i.dirty[v0.cellX][v0.cellY] = P.byte(24)
  r0,r1,r2 = i.layer[v0.cellX],v0.cellY,bit.bor(bit.lshift(v2,8),36)
  ::L76::
  r0[r1] = r2
  do return end
end

-- i.java  8201   h(II)V
function i.mh_V_I_I(v0,v1,v2)
  local v3,v4,r0
  r0 = i.tiles[v1][v2]
  if r0 == 0 then goto L64 end
  if r0 == 19 then goto L70 end
  if r0 == 43 then goto L70 end
  if r0 == 45 then goto L70 end
  if r0 == 46 then goto L70 end
  if r0 == 48 then goto L85 end
  goto L155
  ::L64::
  i.playSound(v0,11)
  ::L70::
  i.layer[v1][v2] = -1
  i.mp_V_I_I(v0,v1,v2)
  do return end
  ::L85::
  i.layer[v1][v2] = -1
  i.mp_V_I_I(v0,v1,v2)
  v3 = bit.tobit(v2 + 1)
  if i.tiles[v1][v3] == 48 then goto L117 end
  v3 = -1
  ::L117::
  i.tiles[v1][v3] = P.byte(-1)
  i.mp_V_I_I(v0,v1,v3)
  v4 = bit.tobit(bit.arshift(i.params[v1][v2],24) * 3)
  i.e_AB[bit.tobit(v4 + 2)] = P.byte(-1)
  do return end
  ::L155::
  i.layer[v1][v2] = -1
  do return end
end
end
