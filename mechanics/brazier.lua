return function(P)
local i=P.i

-- i.java  13500   bO()V
function i.updateBrazier(v0)
  local v1,v2,r0
  v1 = v0.cellX
  v2 = v0.cellY
  if i.params[v1][v2] ~= 0 then goto L47 end
  if i.tiles[v1][bit.tobit(v2 - 1)] ~= 11 then goto L66 end
  i.params[v1][v2] = 1
  i.mbS_V(v0)
  do return end
  ::L47::
  r0 = i.md_Z_I_I(v0,v1,bit.tobit(v2 - 1))
  if r0 == 0 then goto L66 end
  i.hurt(v0,1,64,0)
  ::L66::
  do return end
end

-- i.java  13514   bP()V
function i.mbP_V(v0)
  local r0
  if v0.moveLeft > 6 then goto L130 end
  r0 = i.md_Z_I_I(v0,v0.cellX,v0.cellY)
  if r0 == 0 then goto L130 end
  i.keyMask = 0
  v0.j_B = 0
  i.cm_I = bit.arshift(i.layer[v0.cellX][v0.cellY],8)
  i.mj_V_I_I(v0,bit.tobit(v0.playerX + i.g_AB[bit.band(v0.playerFlags,7)]),v0.playerY)
  if i.cm_I < 0 then goto L92 end
  if i.cm_I < i.m_AB.n then goto L99 end
  ::L92::
  i.cm_I = -1
  goto L116
  ::L99::
  i.playSound(v0,1)
  v0.cl_I = 1
  i.mv_V_I(v0,i.cm_I)
  ::L116::
  i.layer[v0.cellX][v0.cellY] = -1
  ::L130::
  do return end
end
end
