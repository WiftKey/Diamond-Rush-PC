return function(P)
local g,i=P.g,P.i

-- i.java  10795   bz()V
function i.mbz_V(v0)
  local v1,r0,r1
  if i.tiles[18][63] ~= 0 then goto L47 end
  if i.offsets[18][63] > 0 then goto L47 end
  if v0.ab_I ~= 0 then goto L47 end
  v0.bj_I = 120
  r0 = v0
  r1 = r0
  r0.ab_I = bit.tobit(r1.ab_I + 1)
  ::L47::
  if v0.ab_I ~= 3 then goto L130 end
  if i.a_ALg[2].f_I ~= 0 then goto L75 end
  r0,r1 = i.a_ALg[2],1
  goto L147
  ::L75::
  if i.a_ALg[2].f_I ~= 1 then goto L150 end
  r0 = g.ma_Z(i.a_ALg[2])
  if r0 == 0 then goto L150 end
  g.ma_V_I(i.a_ALg[2],2)
  if v0.playerY ~= bit.tobit(v0.mapHeight - 4) then goto L150 end
  v0.aa_I = 817
  goto L150
  ::L130::
  if i.a_ALg[2].f_I == 0 then goto L150 end
  r0,r1 = i.a_ALg[2],0
  ::L147::
  g.ma_V_I(r0,r1)
  ::L150::
  g.mb_V(i.a_ALg[2])
  if i.a_ALg[2].f_I ~= 2 then goto L341 end
  g.mb_V(i.a_ALg[1])
  if v0.bj_I ~= 10 then goto L193 end
  v0.bj_I = 60
  ::L193::
  if i.a_ALg[1].f_I ~= 0 then goto L321 end
  if v0.a_Lc == nil then goto L220 end
  if v0.aa_I >= 46 then goto L273 end
  ::L220::
  if v0.aa_I >= 1704 then goto L273 end
  r0 = v0
  r1 = r0
  r0.aa_I = bit.tobit(r1.aa_I + 1)
  v1 = bit.tobit(bit.tobit(v0.mapHeight * 24) - bit.tobit(bit.tobit(v0.cameraY + 320) - 80))
  if v0.aa_I >= v1 then goto L273 end
  v0.aa_I = v1
  ::L273::
  if bit.tobit(bit.tobit(v0.mapHeight * 24) - v0.aa_I) > bit.tobit(bit.tobit(v0.playerY * 24) + 18) then goto L341 end
  if v0.playerX >= 17 then goto L341 end
  i.hurt(v0,i.i_AB[8],64,1)
  do return end
  ::L321::
  r0 = g.ma_Z(i.a_ALg[1])
  if r0 == 0 then goto L341 end
  g.ma_V_I(i.a_ALg[1],0)
  ::L341::
  do return end
end

-- i.java  10855   bA()V
function i.mbA_V(v0)
  local v1,r0,r1
  if i.layer == nil then goto L75 end
  r0 = i.mb_Z(v0)
  if r0 == 0 then goto L75 end
  if bit.band(i.layer[v0.playerX][v0.playerY],255) ~= 0 then goto L75 end
  r0 = bit.arshift(i.layer[v0.playerX][v0.playerY],8)
  r1 = r0
  v1 = r1
  if r0 ~= 13 then goto L64 end
  v0.o_Z = 1
  goto L75
  ::L64::
  if v1 ~= 16 then goto L75 end
  v0.p_Z = 1
  ::L75::
  if v0.q_Z ~= 0 then goto L110 end
  if v0.moveLeft > 0 then goto L110 end
  r0 = i.md_Z_I_I(v0,46,7)
  if r0 == 0 then goto L110 end
  v0.r_Z = 1
  v0.q_Z = 1
  ::L110::
  do return end
end
end
