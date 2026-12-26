return function(P)
local i=P.i

-- i.java  8093   g(II)V
function i.mg_V_I_I(v0,v1,v2)
  local v3,r0,r1,r2
  r0 = i.ma_Z_I_I(v1,v2)
  if r0 == 0 then goto L9 end
  do return end
  ::L9::
  i.mq_V_I_I(v1,v2)
  r0 = i.md_Z_I_I(v0,v1,bit.tobit(v2 - 1))
  if r0 == 0 then goto L29 end
  r0 = 2
  goto L30
  ::L29::
  r0 = 1
  ::L30::
  v3 = r0
  r0 = bit.arshift(bit.band(i.params[v1][v2],264241152),22)
  if r0 == 34 then goto L183 end
  if r0 == 35 then goto L153 end
  if r0 == 36 then goto L198 end
  if r0 == 37 then goto L102 end
  if r0 == 39 then goto L84 end
  goto L223
  ::L84::
  i.tiles[v1][v2] = P.byte(49)
  i.params[v1][v2] = v3
  do return end
  ::L102::
  if bit.band(i.params[v1][v2],268435456) == 0 then goto L127 end
  r0,r1,r2 = i.tiles[v1],v2,43
  goto L135
  ::L127::
  r0,r1,r2 = i.tiles[v1],v2,19
  ::L135::
  r0[r1] = P.byte(r2)
  i.params[v1][v2] = v3
  i.mc_V_I_I_I(v0,19,v1,v2)
  do return end
  ::L153::
  i.tiles[v1][v2] = P.byte(45)
  i.params[v1][v2] = bit.bor(bit.band(i.params[v1][v2],-16),10)
  do return end
  ::L183::
  i.tiles[v1][v2] = P.byte(1)
  i.mc_V_I_I(v0,v1,v2)
  do return end
  ::L198::
  i.tiles[v1][v2] = P.byte(46)
  i.params[v1][v2] = 0
  i.offsets[v1][v2] = P.byte(0)
  ::L223::
  do return end
end
end
