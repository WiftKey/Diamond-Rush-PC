return function(P)
local i=P.i

-- i.java  13431   bN()V
function i.explode(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,r0,r1,r2
  v1 = v0.cellX
  v2 = v0.cellY
  v3 = i.params[v1][v2]
  v4 = i.a_ALa[7]
  v3 = v3 + 1
  r0 = i.ma_I_La_I(v4,0)
  v5 = r0
  if v3 < v5 then goto L57 end
  i.tiles[v1][v2] = P.byte(-1)
  i.mq_V_I_I(v1,v2)
  do return end
  ::L57::
  if v3 ~= 1 then goto L76 end
  i.playSound(v0,7)
  i.mq_V_I_I(v1,v2)
  goto L310
  ::L76::
  if v3 ~= bit.arshift(v5,1) then goto L310 end
  v6 = -1
  ::L87::
  if v6 >= 2 then goto L310 end
  v7 = -1
  ::L96::
  if v7 >= 2 then goto L304 end
  v8 = bit.tobit(v1 + v7)
  v9 = bit.tobit(v2 + v6)
  r0 = i.tiles[v8][v9]
  if r0 == 8 then goto L251 end
  if r0 == 10 then goto L196 end
  if r0 == 16 then goto L219 end
  if r0 == 19 then goto L219 end
  if r0 == 30 then goto L207 end
  if r0 == 37 then goto L207 end
  if r0 == 43 then goto L219 end
  if r0 == 49 then goto L219 end
  goto L279
  ::L196::
  if v0.x_B == 3 then goto L207 end
  goto L279
  ::L207::
  r0,r1,r2 = i.params[v8],v9,1
  goto L271
  ::L219::
  i.tiles[v8][v9] = P.byte(-1)
  i.mp_V_I_I(v0,v8,v9)
  i.dirty[v8][v9] = P.byte(24)
  goto L279
  ::L251::
  i.tiles[v8][v9] = P.byte(54)
  r0,r1,r2 = i.params[v8],v9,0
  ::L271::
  r0[r1] = r2
  i.mq_V_I_I(v8,v9)
  ::L279::
  r0 = i.md_Z_I_I(v0,v8,v9)
  if r0 == 0 then goto L298 end
  i.hurt(v0,1,64,0)
  ::L298::
  v7 = v7 + 1
  goto L96
  ::L304::
  v6 = v6 + 1
  goto L87
  ::L310::
  i.params[v1][v2] = v3
  i.dirty[v1][v2] = P.byte(24)
  do return end
end
end
