return function(P)
local i=P.i

-- i.java  13700   x(I)V
function i.pickup(v0,v1)
  local v2,v3,v4,r0,r1
  v2 = v0.cellX
  v3 = v0.cellY
  if v0.moveLeft > 0 then goto L26 end
  r0 = i.md_Z_I_I(v0,v2,v3)
  if r0 ~= 0 then goto L27 end
  ::L26::
  do return end
  ::L27::
  r0 = bit.band(i.layer[v2][v3],255)
  r1 = r0
  v4 = r1
  if r0 == 14 then goto L53 end
  if v4 ~= 33 then goto L70 end
  ::L53::
  if bit.arshift(i.layer[v2][v3],8) ~= 255 then goto L70 end
  do return end
  ::L70::
  v0.aD_I = v1
  r0 = v1
  if r0 == 2 then goto L280 end
  if r0 == 4 then goto L258 end
  if r0 == 5 then goto L269 end
  if r0 == 6 then goto L323 end
  if r0 == 7 then goto L368 end
  if r0 == 40 then goto L176 end
  if r0 == 41 then goto L228 end
  if r0 == 42 then goto L217 end
  if r0 == 51 then goto L301 end
  if r0 == 52 then goto L312 end
  if r0 == 53 then goto L290 end
  goto L429
  ::L176::
  v0.aA_I = 19
  v0.aB_I = 0
  i.tiles[v0.cellX][v0.cellY] = P.byte(-1)
  v0.aD_I = 40
  i.i_AB[10] = P.byte(1)
  goto L429
  ::L217::
  v0.aA_I = 29
  r0,r1 = v0,0
  goto L426
  ::L228::
  v0.aA_I = 2
  v0.aB_I = 0
  v0.aC_I = i.params[v0.cellX][v0.cellY]
  goto L429
  ::L258::
  v0.aA_I = 24
  r0,r1 = v0,0
  goto L426
  ::L269::
  v0.aA_I = 25
  r0,r1 = v0,0
  goto L426
  ::L280::
  v0.aA_I = 3
  r0,r1 = v0,0
  goto L426
  ::L290::
  v0.aA_I = 32
  r0,r1 = v0,0
  goto L426
  ::L301::
  v0.aA_I = 30
  r0,r1 = v0,0
  goto L426
  ::L312::
  v0.aA_I = 31
  r0,r1 = v0,0
  goto L426
  ::L323::
  if v0.lives >= 99 then goto L342 end
  v0.aA_I = 5
  r0,r1 = v0,0
  goto L426
  ::L342::
  i.tiles[v2][v3] = P.byte(7)
  i.params[v2][v3] = 0
  i.pickup(v0,7)
  goto L429
  ::L368::
  if v0.health ~= i.i_AB[8] then goto L419 end
  i.tiles[v2][v3] = P.byte(41)
  i.params[v2][v3] = 10
  r0 = v0
  r1 = r0
  r0.aY_I = bit.tobit(r1.aY_I + 10)
  i.pickup(v0,41)
  goto L429
  ::L419::
  v0.aA_I = 5
  r0,r1 = v0,1
  ::L426::
  r0.aB_I = r1
  ::L429::
  i.tiles[v2][v3] = P.byte(-1)
  i.mB_V(v0)
  do return end
end

-- i.java  13796   h(II)Z
function i.mh_Z_I_I(v0,v1,v2)
  if i.tiles[v1][v2] == 28 then goto L116 end
  if v0.aI_I < 24 then goto L79 end
  if i.tiles[v1][bit.tobit(v2 - 1)] ~= 28 then goto L50 end
  if bit.band(i.params[v1][bit.tobit(v2 - 1)],8) == 0 then goto L116 end
  ::L50::
  if i.tiles[v1][bit.tobit(v2 + 1)] ~= 28 then goto L79 end
  if bit.band(i.params[v1][bit.tobit(v2 + 1)],8) == 0 then goto L116 end
  ::L79::
  if v0.aK_I < 24 then goto L118 end
  if i.tiles[v1][bit.tobit(v2 - 1)] == 28 then goto L116 end
  if i.tiles[v1][bit.tobit(v2 + 1)] ~= 28 then goto L118 end
  ::L116::
  do return 1 end
  ::L118::
  do return 0 end
end
end
