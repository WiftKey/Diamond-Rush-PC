return function(P)
local i=P.i

-- i.java  14694   cb()V
function i.mcb_V(v0)
  local v1,v2,v3,v4,v5,r0,r1
  r0 = i.params[v0.cellX][v0.cellY]
  r1 = r0
  v1 = r1
  if bit.band(r0,7) ~= 3 then goto L26 end
  r0 = 1
  goto L27
  ::L26::
  r0 = -1
  ::L27::
  v2 = r0
  if bit.band(v1,8) ~= 0 then goto L42 end
  r0 = v0.aJ_I
  goto L46
  ::L42::
  r0 = v0.aL_I
  ::L46::
  v3 = r0
  v5 = bit.tobit(v0.cellY + bit.tobit(bit.tobit(v3 - 1) * v2))
  r0 = i.md_Z_I_I(v0,v0.cellX,v5)
  if r0 == 0 then goto L90 end
  i.hurt(v0,2,48,i.h_AB[bit.band(v0.playerFlags,7)])
  ::L90::
  r0 = i.tiles[v0.cellX][v5]
  if r0 == -1 then goto L136 end
  if r0 == 28 then goto L136 end
  if r0 == 32 then goto L136 end
  goto L139
  ::L136::
  goto L180
  ::L139::
  i.mp_V_I_I(v0,v0.cellX,v5)
  i.tiles[v0.cellX][v5] = P.byte(-1)
  i.mq_V_I_I(v0.cellX,v5)
  i.mb_V_I_I(v0,v0.cellX,v5)
  ::L180::
  i.dirty[v0.cellX][v0.cellY] = P.byte(24)
  do return end
end
end
