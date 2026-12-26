return function(P)
local i=P.i

-- Bits 3..5 encode one of the eight rotation frames of a boulder.
function i.stoneFrame(flags)
  return bit.band(bit.rshift(flags,3),7)
end

-- i.java  6013   aA()V
function i.maA_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,r0,r1,r2,r3,r4,r5
  v1 = v0.bG_I
  r0 = v0.bH_I
  r1 = r0
  v2 = r1
  v3 = bit.tobit(r0 + 1)
  v0.bz_I = 0
  v0.bA_I = 0
  v0.y_Z = 0
  r0 = i.params[v1][v2]
  r1 = r0
  v4 = r1
  v6 = bit.band(r0,7)
  v5 = i.offsets[v1][v2]
  if v4 ~= -1 then goto L62 end
  v4 = -1
  ::L62::
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I + bit.tobit(v5 * i.g_AB[v6]))
  r0 = v0
  r1 = r0
  r0.bO_I = bit.tobit(r1.bO_I + bit.tobit(v5 * i.g_AB[bit.tobit(v6 + 8)]))
  if i.water == nil then goto L121 end
  if i.water[v1][v2] == 0 then goto L121 end
  r0 = 1
  goto L122
  ::L121::
  r0 = 0
  ::L122::
  v7 = r0
  r0 = v0.bI_I
  if r0 == 0 then goto L369 end
  if r0 == 1 then goto L508 end
  if r0 == 2 then goto L526 end
  if r0 == 4 then goto L350 end
  if r0 == 5 then goto L281 end
  if r0 == 6 then goto L300 end
  if r0 == 7 then goto L313 end
  if r0 == 8 then goto L259 end
  if r0 == 9 then goto L326 end
  if r0 == 47 then goto L220 end
  goto L530
  ::L220::
  i.b_La = i.a_ALa[30]
  v0.bK_I = 0
  r0,r1,r2,r3,r4,r5 = v0,i.b_La,0,i.tick,i.b_La,0
  r4 = i.ma_I_La_I(r4,r5)
  r3 = math.fmod(r3,r4)
  r1 = i.ma_I_La_I_I(r1,r2,r3)
  r0.bL_I = r1
  goto L530
  ::L259::
  v0.aG_I = 16
  v0.aH_I = bit.tobit(0 + bit.band(bit.arshift(i.tick,1),1))
  goto L530
  ::L281::
  v0.aG_I = 25
  v0.aH_I = bit.tobit(0 + v0.bR_I)
  goto L530
  ::L300::
  v0.aG_I = 5
  v0.aH_I = 0
  goto L530
  ::L313::
  v0.aG_I = 5
  v0.aH_I = 1
  goto L530
  ::L326::
  i.b_La = i.a_ALa[bit.arshift(bit.band(v4,264241152),22)]
  v0.bL_I = 0
  goto L530
  ::L350::
  v0.aG_I = 24
  v0.aH_I = bit.tobit(0 + v0.bR_I)
  goto L530
  ::L369::
  v8 = i.stoneFrame(v4)
  v9 = bit.arshift(bit.band(v4,28672),12)
  if bit.band(v4,65536) ~= 0 then goto L402 end
  r0 = 1
  goto L403
  ::L402::
  r0 = 0
  ::L403::
  v10 = r0
  if v7 ~= 0 then goto L475 end
  if v6 ~= 0 then goto L475 end
  r0 = i.mj_Z_I_I(v1,v3)
  if r0 == 0 then goto L475 end
  v4 = bit.bor(bit.band(v4,-28673),bit.lshift(v9,12))
  if v10 == 0 then goto L453 end
  v4 = bit.band(v4,-65537)
  goto L466
  ::L453::
  v4 = bit.bor(v4,65536)
  v9 = P.neg(v9)
  ::L466::
  v0.bN_I = v9
  goto L483
  ::L475::
  v4 = bit.band(v4,-28673)
  ::L483::
  i.params[v1][v2] = v4
  v0.aG_I = 1
  v0.aH_I = bit.tobit(0 + v8)
  goto L530
  ::L508::
  v0.aG_I = 2
  v0.aH_I = bit.tobit(0 + v0.bR_I)
  goto L530
  ::L526::
  i.maD_V(v0)
  ::L530::
  if v7 ~= 0 then goto L559 end
  if i.water == nil then goto L600 end
  if i.water[v1][v3] == 0 then goto L600 end
  r0 = i.mj_Z_I_I(v1,v3)
  if r0 == 0 then goto L600 end
  ::L559::
  r0 = bit.tobit(bit.arshift(i.tick,1) + v1)
  r1 = r0
  v8 = r1
  v9 = math.fmod(r0,4)
  if bit.band(P.div(v8,4),1) ~= 1 then goto L589 end
  v9 = bit.tobit(4 - v9)
  ::L589::
  r0 = v0
  r1 = r0
  r0.bO_I = bit.tobit(r1.bO_I + v9)
  ::L600::
  if bit.band(v4,512) ~= 0 then goto L663 end
  if i.tiles[bit.tobit(v1 - i.g_AB[v6])][v3] >= 0 then goto L715 end
  r0 = i.mj_Z_I_I(v1,v3)
  if r0 == 0 then goto L715 end
  if bit.band(i.params[v1][v3],7) ~= 0 then goto L715 end
  if v1 == v0.bg_I then goto L715 end
  if v2 == v0.bh_I then goto L715 end
  ::L663::
  if bit.band(v0.playerFlags,8) ~= 0 then goto L715 end
  r0 = v0
  r1 = r0
  r0.bO_I = bit.tobit(r1.bO_I + P.div(bit.tobit(v5 * v5),24))
  if v0.bI_I == 9 then goto L715 end
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I + bit.tobit(-1 + math.fmod(i.tick,3)))
  ::L715::
  if bit.band(v4,512) == 0 then goto L733 end
  v0.bN_I = P.neg(v0.bN_I)
  ::L733::
  if v0.bI_I ~= 0 then goto L849 end
  v0.bD_I = bit.tobit(bit.arshift(bit.band(v4,448),6) - 1)
  if v0.bD_I < 0 then goto L849 end
  if v0.bD_I >= 5 then goto L849 end
  v0.y_Z = 1
  r0 = bit.band(v4,7)
  if r0 == 2 then goto L814 end
  if r0 == 4 then goto L808 end
  goto L820
  ::L808::
  r0,r1 = v0,24
  goto L822
  ::L814::
  r0,r1 = v0,-24
  goto L822
  ::L820::
  r0,r1 = v0,0
  ::L822::
  r0.bz_I = r1
  v0.bA_I = 13
  v0.bB_I = v0.bG_I
  v0.bC_I = bit.tobit(v0.bH_I - 1)
  ::L849::
  i.maa_V(v0)
  do return end
end
end
