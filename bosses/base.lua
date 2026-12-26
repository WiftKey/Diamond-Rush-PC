return function(P)
local i=P.i

-- i.java  10111   bt()V
function i.mbt_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  r0 = i.mg_I(v0)
  v1 = r0
  if v0.playerX == v1 then goto L23 end
  if v0.playerX ~= bit.tobit(v1 + 1) then goto L149 end
  ::L23::
  r0 = i.a_ALg[5]
  r1 = r0
  v2 = r1
  v3 = bit.tobit(r0.b_I + -40)
  v4 = bit.tobit(v2.b_I + 256)
  v5 = bit.tobit(bit.tobit(v2.a_La.b_AS[v2.f_I] + v2.g_I) * 5)
  v5 = P.div(bit.tobit(bit.lshift(v2.a_La.f_AB[bit.tobit(v5 + 3)],0) * 1),1)
  v3 = bit.tobit(v3 - v5)
  v4 = bit.tobit(v4 - v5)
  r0 = i.a_ALg[0].b_I
  r1 = r0
  v6 = r1
  if r0 <= v3 then goto L149 end
  if v6 >= v4 then goto L149 end
  if v0.h_Z ~= 0 then goto L149 end
  r0,r1,r2 = v0,1,48
  if v0.playerX ~= v1 then goto L145 end
  r3 = 4
  goto L146
  ::L145::
  r3 = 2
  ::L146::
  i.hurt(r0,r1,r2,r3)
  ::L149::
  do return end
end

-- i.java  10128   l(II)V
function i.ml_V_I_I(v0,v1)
  if v0 < 0 then goto L8 end
  if v1 >= 0 then goto L9 end
  ::L8::
  do return end
  ::L9::
  i.tiles[v0][v1] = P.byte(-1)
  i.tiles[bit.tobit(v0 + 1)][v1] = P.byte(-1)
  do return end
end

-- i.java  10135   m(II)V
function i.mm_V_I_I(v0,v1)
  if v0 < 0 then goto L8 end
  if v1 >= 0 then goto L9 end
  ::L8::
  do return end
  ::L9::
  i.tiles[v0][v1] = P.byte(50)
  i.tiles[bit.tobit(v0 + 1)][v1] = P.byte(50)
  do return end
end

-- i.java  10142   c(II)Z
function i.mc_Z_I_I(v0,v1,v2)
  local v3,v4,v5
  v3 = 0
  v4 = v1
  ::L5::
  if v4 > bit.tobit(v1 + 1) then goto L83 end
  v5 = v2
  ::L16::
  if v5 < bit.tobit(v2 - 1) then goto L77 end
  if i.tiles[v4][v5] ~= 0 then goto L71 end
  i.mh_V_I_I(v0,v4,v5)
  i.mq_V_I_I(v4,v5)
  i.tiles[v4][v5] = P.byte(-1)
  i.mb_V_I_I(v0,v4,v5)
  v3 = 1
  ::L71::
  v5 = v5 + -1
  goto L16
  ::L77::
  v4 = v4 + 1
  goto L5
  ::L83::
  do return v3 end
end

-- i.java  10160   g()I
function i.mg_I(v0)
  local v1,r0
  if v0.ag_I <= 0 then goto L11 end
  r0 = 1
  goto L12
  ::L11::
  r0 = 0
  ::L12::
  v1 = r0
  do return bit.tobit(10 + bit.tobit(v0.ag_I * bit.tobit(2 + v1))) end
end

-- i.java  10165   h()I
function i.mh_I(v0)
  local v1,v2,v3,r0,r1
  r0 = i.a_ALg[5]
  r1 = r0
  v1 = r1
  v2 = bit.tobit(r0.b_I + -40)
  v3 = bit.tobit(bit.tobit(v1.a_La.b_AS[v1.f_I] + v1.g_I) * 5)
  v3 = P.div(bit.tobit(bit.lshift(v1.a_La.f_AB[bit.tobit(v3 + 3)],0) * 1),1)
  r0 = bit.tobit(v2 - v3)
  r1 = r0
  v2 = r1
  v2 = bit.tobit(r0 + v0.cameraY)
  do return P.div(bit.tobit(v0.mapHeight * v2),bit.tobit(v0.mapHeight * 24)) end
end

-- i.java  10175   d()Z
function i.md_Z(v0)
  local v1,v2,v3,v4,v5,r0
  r0 = i.mg_I(v0)
  v1 = r0
  r0 = i.mh_I(v0)
  v2 = r0
  v3 = 0
  v4 = v1
  ::L15::
  if v4 > bit.tobit(v1 + 1) then goto L92 end
  v5 = v2
  ::L26::
  if v5 > 10 then goto L86 end
  if i.tiles[v4][v5] ~= 0 then goto L80 end
  i.mh_V_I_I(v0,v4,v5)
  i.mq_V_I_I(v4,v5)
  i.tiles[v4][v5] = P.byte(-1)
  i.mb_V_I_I(v0,v4,v5)
  v3 = 1
  ::L80::
  v5 = v5 + 1
  goto L26
  ::L86::
  v4 = v4 + 1
  goto L15
  ::L92::
  do return v3 end
end

-- i.java  10195   i()I
function i.mi_I(v0)
  local v1,v2,r0,r1
  r0 = bit.tobit(v0.playerX - 10)
  r1 = r0
  v1 = r1
  v2 = P.div(r0,3)
  if v1 ~= bit.tobit(bit.tobit(v2 * 3) + 2) then goto L33 end
  v2 = bit.tobit(v2 + P.div(math.fmod(i.tick,50),25))
  ::L33::
  do return v2 end
end
end
