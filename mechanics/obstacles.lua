return function(P)
local i=P.i

-- i.java  14716   cc()V
function i.mcc_V(v0)
  local v1,v2,v3,v4,v5,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  v3 = bit.arshift(i.layer[v1][v2],8)
  v4 = bit.band(i.layer[v1][v2],255)
  if bit.band(v3,256) ~= 0 then goto L212 end
  if v4 ~= 9 then goto L56 end
  if v0.goldKeys > 0 then goto L70 end
  ::L56::
  if v4 ~= 8 then goto L212 end
  if v0.silverKeys <= 0 then goto L212 end
  ::L70::
  if v0.playerY ~= v2 then goto L212 end
  if v0.playerX == bit.tobit(v1 - 1) then goto L98 end
  if v0.playerX ~= bit.tobit(v1 + 1) then goto L212 end
  ::L98::
  r0 = i.a_ALg[0].f_I
  r1 = r0
  v5 = r1
  if r0 == 18 then goto L212 end
  if v5 == 17 then goto L212 end
  if v0.moveLeft > 6 then goto L212 end
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.j_B = r3
  r0.k_B = r1
  if v0.playerX ~= bit.tobit(v1 - 1) then goto L169 end
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-8),2)
  r0,r1 = v0,18
  goto L185
  ::L169::
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-8),4)
  r0,r1 = v0,17
  ::L185::
  i.mn_V_I(r0,r1)
  if v4 ~= 9 then goto L201 end
  r0,r1 = v0,24
  goto L204
  ::L201::
  r0,r1 = v0,25
  ::L204::
  r0.aA_I = r1
  v0.aB_I = 0
  ::L212::
  do return end
end

-- i.java  14755   cd()V
function i.mcd_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1
  v1 = v0.cellX
  v2 = v0.cellY
  r0 = bit.arshift(i.layer[v1][v2],8)
  r1 = r0
  v3 = r1
  r0 = bit.arshift(bit.band(r0,240),4)
  r1 = r0
  v4 = r1
  if r0 == 0 then goto L178 end
  if math.fmod(i.tick,3) ~= 0 then goto L164 end
  if v4 >= 3 then goto L164 end
  v3 = bit.bor(bit.band(v3,-241),bit.lshift(bit.tobit(v4 + 1),4))
  if v4 ~= 2 then goto L155 end
  r0 = bit.band(i.layer[v1][bit.tobit(v2 - 1)],255)
  r1 = r0
  v5 = r1
  if r0 == 9 then goto L95 end
  if v5 ~= 8 then goto L133 end
  ::L95::
  r0 = bit.arshift(i.layer[v1][bit.tobit(v2 - 1)],8)
  r1 = r0
  v6 = r1
  v6 = bit.band(r0,-513)
  i.layer[v1][bit.tobit(v2 - 1)] = bit.bor(bit.lshift(v6,8),v5)
  ::L133::
  i.ma_V_I_I_I_I_I(v0,v1,bit.tobit(v2 - 1),1,0,0)
  i.ma_V_I_I_I_I_I(v0,v1,bit.tobit(v2 - 1),-1,0,0)
  ::L155::
  i.dirty[v1][v2] = P.byte(24)
  ::L164::
  i.layer[v1][v2] = bit.bor(bit.lshift(v3,8),7)
  ::L178::
  do return end
end

-- i.java  14781   ce()V
function i.mce_V(v0)
  local v1,v2,v3,r0,r1
  v1 = v0.cellX
  v2 = v0.cellY
  r0 = bit.arshift(i.layer[v1][v2],8)
  r1 = r0
  v3 = r1
  if r0 >= 6 then goto L220 end
  r0 = v3
  if r0 == -1 then goto L60 end
  if r0 == 0 then goto L91 end
  if r0 == 1 then goto L91 end
  if r0 == 2 then goto L94 end
  goto L186
  ::L60::
  r0 = math.abs(bit.tobit(v0.playerX - v1))
  if r0 >= 4 then goto L197 end
  r0 = math.abs(bit.tobit(v0.playerY - v2))
  if r0 >= 4 then goto L197 end
  v3 = 3
  goto L197
  ::L91::
  goto L197
  ::L94::
  r0 = v0.k_B
  if r0 == 1 then goto L128 end
  if r0 == 2 then goto L142 end
  if r0 == 3 then goto L156 end
  if r0 == 4 then goto L170 end
  goto L183
  ::L128::
  r0 = i.md_Z_I_I(v0,v1,bit.tobit(v2 - 1))
  if r0 == 0 then goto L183 end
  goto L181
  ::L142::
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + 1),v2)
  if r0 == 0 then goto L183 end
  goto L181
  ::L156::
  r0 = i.md_Z_I_I(v0,v1,bit.tobit(v2 + 1))
  if r0 == 0 then goto L183 end
  goto L181
  ::L170::
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 - 1),v2)
  if r0 == 0 then goto L183 end
  ::L181::
  v3 = 3
  ::L183::
  goto L197
  ::L186::
  if bit.band(i.tick,1) ~= 0 then goto L197 end
  v3 = v3 + 1
  ::L197::
  i.dirty[v1][v2] = P.byte(24)
  i.layer[v1][v2] = bit.bor(bit.lshift(v3,8),3)
  do return end
  ::L220::
  i.dirty[v1][v2] = P.byte(0)
  do return end
end
end
