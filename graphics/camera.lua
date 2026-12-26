return function(P)
local i=P.i

-- i.java  10871   c()V
function i.mc_V(v0)
  local v1,v2,v3,v4,v5,r0,r1,r2,r3
  if bit.band(v0.playerFlags,4096) ~= 0 then goto L18 end
  r0 = v0.k_B
  goto L19
  ::L18::
  r0 = 0
  ::L19::
  v1 = r0
  v2 = bit.tobit(bit.tobit(v0.playerX * 24) + bit.tobit(v0.moveLeft * i.g_AB[v1]))
  v4 = bit.tobit(bit.tobit(24 * v0.mapWidth) - 240)
  v5 = bit.tobit(bit.tobit(24 * v0.mapHeight) - 240)
  if v2 >= bit.tobit(v0.at_I + 96) then goto L103 end
  v0.at_I = bit.arshift(bit.tobit(bit.tobit(v0.at_I - 96) + v2),1)
  if v0.at_I >= 0 then goto L144 end
  r0,r1 = v0,0
  goto L141
  ::L103::
  if v2 <= bit.tobit(v0.at_I + 120) then goto L144 end
  v0.at_I = bit.arshift(bit.tobit(bit.tobit(v0.at_I - 120) + v2),1)
  if v0.at_I <= v4 then goto L144 end
  r0,r1 = v0,v4
  ::L141::
  r0.at_I = r1
  ::L144::
  r0 = bit.tobit(bit.tobit(bit.tobit(v0.playerY * 24) + bit.tobit(v0.moveLeft * i.g_AB[bit.tobit(v1 + 8)])) + 40)
  r1 = r0
  v2 = r1
  if r0 >= bit.tobit(v0.au_I + 96) then goto L207 end
  v0.au_I = bit.arshift(bit.tobit(bit.tobit(v0.au_I - 96) + v2),1)
  if v0.au_I >= 0 then goto L207 end
  v0.au_I = 0
  ::L207::
  if v2 <= bit.tobit(v0.au_I + 160) then goto L250 end
  v0.au_I = bit.arshift(bit.tobit(bit.tobit(v0.au_I - 160) + v2),1)
  if v0.au_I <= v5 then goto L250 end
  v0.au_I = v5
  ::L250::
  v0.cameraX = v0.at_I
  v0.cameraY = v0.au_I
  if v0.cameraX >= 0 then goto L278 end
  r0,r1 = v0,0
  goto L290
  ::L278::
  if v0.cameraX <= v4 then goto L293 end
  r0,r1 = v0,v4
  ::L290::
  r0.cameraX = r1
  ::L293::
  if v0.cameraY >= 0 then goto L306 end
  r0,r1,r2 = v0,v0,0
  goto L319
  ::L306::
  if v0.cameraY <= v5 then goto L326 end
  r0,r1,r2 = v0,v0,v5
  ::L319::
  r1,r2,r3 = r2,r1,r2
  r2.au_I = r3
  r0.cameraY = r1
  ::L326::
  do return end
end

-- i.java  10962   a(IIZB)V
function i.ma_V_I_I_Z_B(v0,v1,v2,v3,v4)
  local v5,v6,r0,r1
  if v3 == 0 then goto L10 end
  r0 = bit.tobit(v1 + 1)
  goto L13
  ::L10::
  r0 = bit.tobit(v1 - 1)
  ::L13::
  v5 = r0
  v6 = i.params[v1][v2]
  i.tiles[v5][v2] = P.byte(v4)
  i.tiles[v1][v2] = P.byte(-1)
  i.offsets[v5][v2] = P.byte(18)
  if v3 == 0 then goto L76 end
  r0 = bit.bor(bit.band(v6,-8),2)
  r1 = r0
  v6 = r1
  r0,r1 = bit.band(r0,-3073),1024
  goto L93
  ::L76::
  r0 = bit.bor(bit.band(v6,-8),4)
  r1 = r0
  v6 = r1
  r0,r1 = bit.band(r0,-3073),2048
  ::L93::
  v6 = bit.bor(r0,r1)
  i.params[v5][v2] = bit.bor(bit.band(v6,-513),-2147483648)
  i.mq_V_I_I(v5,v2)
  i.mb_V_I_I(v0,v1,v2)
  do return end
end

-- i.java  10984   b(IIB)V
function i.mb_V_I_I_B(v0,v1,v2,v3)
  if bit.band(i.layer[v1][v2],255) ~= v3 then goto L59 end
  i.layer[v1][v2] = -1
  i.mb_V_I_I_B(v0,bit.tobit(v1 - 1),v2,v3)
  i.mb_V_I_I_B(v0,bit.tobit(v1 + 1),v2,v3)
  i.mb_V_I_I_B(v0,v1,bit.tobit(v2 - 1),v3)
  i.mb_V_I_I_B(v0,v1,bit.tobit(v2 + 1),v3)
  ::L59::
  do return end
end
end
