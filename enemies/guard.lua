return function(P)
local i=P.i

-- i.java  14646   ca()V
function i.updateGuard(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1
  v1 = v0.cellX
  v2 = v0.cellY
  if i.tiles[v1][bit.tobit(v2 + 1)] == 16 then goto L30 end
  v3 = 0
  r0 = -1
  goto L33
  ::L30::
  v3 = 1
  r0 = 0
  ::L33::
  v4 = r0
  v5 = i.offsets[v1][bit.tobit(v2 + v3)]
  r0 = i.params[v1][bit.tobit(v2 + v3)]
  r1 = r0
  v6 = r1
  if bit.band(r0,7) ~= 4 then goto L69 end
  r0 = 4
  goto L70
  ::L69::
  r0 = 2
  ::L70::
  v7 = r0
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 - i.g_AB[v7]),bit.tobit(v2 + v3))
  if r0 ~= 0 then goto L109 end
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 - i.g_AB[v7]),bit.tobit(v2 + v4))
  if r0 == 0 then goto L113 end
  ::L109::
  r0 = 1
  goto L114
  ::L113::
  r0 = 0
  ::L114::
  v8 = r0
  if v5 > 0 then goto L142 end
  if v8 == 0 then goto L142 end
  if v0.moveLeft > 12 then goto L142 end
  v5 = 36
  goto L202
  ::L142::
  if v5 <= 0 then goto L202 end
  if v3 ~= 0 then goto L158 end
  v5 = P.byte(bit.tobit(v5 - 1))
  ::L158::
  if v5 == 11 then goto L176 end
  if v3 ~= 0 then goto L193 end
  if v5 >= 11 then goto L193 end
  ::L176::
  if v8 == 0 then goto L193 end
  i.hurt(v0,1,48,bit.band(v6,7))
  ::L193::
  i.dirty[v1][v2] = P.byte(24)
  ::L202::
  r0 = i.mi_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L256 end
  i.playSound(v0,14)
  i.tiles[v1][bit.tobit(v2 + v4)] = P.byte(-1)
  i.mp_V_I_I(v0,v1,bit.tobit(v2 + v4))
  i.tiles[v1][bit.tobit(v2 + v3)] = P.byte(-1)
  i.mp_V_I_I(v0,v1,bit.tobit(v2 + v3))
  do return end
  ::L256::
  i.params[v1][bit.tobit(v2 + v4)] = v6
  i.params[v1][bit.tobit(v2 + v3)] = v6
  if v3 ~= 0 then goto L306 end
  i.offsets[v1][bit.tobit(v2 + v4)] = P.byte(v5)
  i.offsets[v1][bit.tobit(v2 + v3)] = P.byte(v5)
  ::L306::
  do return end
end
end
