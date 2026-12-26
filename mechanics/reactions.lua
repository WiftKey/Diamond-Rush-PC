local locks=require("mechanics.locks")
return function(P)
local i=P.i

-- i.java  9182   r(I)V
function i.mr_V_I(v0,v1)
  local gate,v2,v3 = locks.gate(i,v1)
  if not gate then return end
  local v4,v5 = bit.band(gate,255),bit.arshift(gate,8)
  if bit.band(v5,240)~=0 then return end
  local v6,v7,r0,r1
  v6 = bit.band(v5,15)
  v6 = v6 + -1
  if v6 ~= 0 then goto L189 end
  v5 = bit.bor(bit.band(v5,-241),16)
  i.ma_V_I_I_I_I_I(v0,v2,bit.tobit(v3 - 1),1,0,1)
  i.ma_V_I_I_I_I_I(v0,v2,bit.tobit(v3 - 1),-1,0,1)
  r0 = bit.arshift(i.layer[v2][bit.tobit(v3 - 1)],8)
  r1 = r0
  v7 = r1
  v7 = bit.bor(r0,512)
  i.layer[v2][bit.tobit(v3 - 1)] = bit.bor(bit.lshift(v7,8),bit.band(i.layer[v2][bit.tobit(v3 - 1)],255))
  i.dirty[v2][v3] = P.byte(24)
  goto L199
  ::L189::
  v5 = bit.bor(bit.band(v5,-16),v6)
  ::L199::
  i.layer[v2][v3] = bit.bor(bit.lshift(v5,8),v4)
  i.playSound(v0,8)
  do return end
end

-- i.java  9211   i(II)V
function i.mi_V_I_I(v0,v1)
  local v2,r0,r1
  r0 = bit.arshift(i.layer[v0][v1],8)
  r1 = r0
  v2 = r1
  if bit.band(r0,240) ~= 0 then goto L47 end
  v2 = bit.bor(v2,16)
  i.layer[v0][v1] = bit.bor(bit.lshift(v2,8),7)
  i.dirty[v0][v1] = P.byte(24)
  ::L47::
  do return end
end

-- i.java  9220   j(II)V
function i.mj_V_I_I(v0,v1,v2)
  local v3,r0
  v3 = bit.arshift(i.layer[v1][v2],8)
  if bit.band(i.layer[v1][v2],255) == 7 then goto L28 end
  do return end
  ::L28::
  if bit.band(v3,240) ~= 0 then goto L37 end
  do return end
  ::L37::
  if i.tiles[v1][v2] ~= 32 then goto L50 end
  do return end
  ::L50::
  i.playSound(v0,14)
  v3 = bit.band(v3,-241)
  i.layer[v1][v2] = bit.bor(bit.lshift(v3,8),7)
  i.ma_V_I_I_I_I_I(v0,v1,bit.tobit(v2 - 1),1,0,0)
  i.ma_V_I_I_I_I_I(v0,v1,bit.tobit(v2 - 1),-1,0,0)
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L138 end
  v0.b_J = 0
  v0.bi_I = 0
  i.hurt(v0,i.i_AB[8],48,0)
  i.playSound(v0,2)
  goto L216
  ::L138::
  r0 = i.tiles[v1][v2]
  if r0 == 0 then goto L196 end
  if r0 == 1 then goto L196 end
  if r0 == 19 then goto L196 end
  if r0 == 43 then goto L196 end
  if r0 == 45 then goto L196 end
  goto L216
  ::L196::
  i.tiles[v1][v2] = P.byte(-1)
  i.mb_V_I_I(v0,v1,v2)
  i.mp_V_I_I(v0,v1,v2)
  ::L216::
  i.dirty[v1][v2] = P.byte(24)
  do return end
end

-- i.java  9254   s(I)V
function i.ms_V_I(v0,v1)
  if v1 >= 0 then goto L5 end
  do return end
  ::L5::
  i.mj_V_I_I(v0,i.q_AB[v1],i.r_AB[v1])
  do return end
end
end
