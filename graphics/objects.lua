return function(P)
local a,i=P.a,P.i

-- i.java  6145   aB()V
function i.maB_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  v1 = v0.bG_I
  v2 = v0.bH_I
  v3 = i.params[v1][v2]
  v4 = i.offsets[v1][v2]
  v5 = bit.band(v3,7)
  v0.bN_I = bit.tobit(v4 * i.g_AB[v5])
  v0.bO_I = bit.tobit(v4 * i.g_AB[bit.tobit(v5 + 8)])
  i.b_La = i.a_ALa[38]
  r0 = bit.arshift(bit.band(v3,28672),12)
  r1 = r0
  v6 = r1
  if r0 == 2 then goto L104 end
  if v6 == 4 then goto L104 end
  if v5 == 2 then goto L104 end
  if v5 ~= 4 then goto L128 end
  ::L104::
  if i.tiles[bit.tobit(v1 - 1)][v2] < 0 then goto L128 end
  if i.tiles[bit.tobit(v1 + 1)][v2] >= 0 then goto L176 end
  ::L128::
  if v6 == 1 then goto L152 end
  if v6 == 3 then goto L152 end
  if v5 == 1 then goto L152 end
  if v5 ~= 3 then goto L186 end
  ::L152::
  if i.tiles[v1][bit.tobit(v2 - 1)] < 0 then goto L186 end
  if i.tiles[v1][bit.tobit(v2 + 1)] < 0 then goto L186 end
  ::L176::
  v0.bK_I = 1
  r0,r1 = v0,0
  goto L228
  ::L186::
  if v5 == 1 then goto L198 end
  if v5 ~= 3 then goto L206 end
  ::L198::
  r0,r1 = v0,bit.tobit(v5 - 1)
  goto L208
  ::L206::
  r0,r1 = v0,0
  ::L208::
  r0.bK_I = r1
  r0,r1,r2,r3 = v0,bit.arshift(i.tick,1),i.b_La,v0.bK_I
  r2 = a.ma_I_I(r2,r3)
  r1 = math.fmod(r1,r2)
  ::L228::
  r0.bL_I = r1
  i.maa_V(v0)
  do return end
end

-- i.java  6180   c(B)V
function i.mc_V_B(v0,v1)
  local v2,v3,v4,v5,v6,r0,r1,r2,r3
  v2 = i.params[v0.bG_I][v0.bH_I]
  v3 = i.offsets[v0.bG_I][v0.bH_I]
  v4 = bit.band(v2,7)
  v0.bN_I = bit.tobit(v3 * i.g_AB[v4])
  v0.bO_I = bit.tobit(v3 * i.g_AB[bit.tobit(v4 + 8)])
  if v1 ~= 19 then goto L71 end
  r0 = 4
  goto L73
  ::L71::
  r0 = 21
  ::L73::
  v5 = r0
  i.b_La = i.a_ALa[v5]
  if v0.worldId ~= 1 then goto L125 end
  r0 = bit.arshift(bit.band(v2,248),3)
  r1 = r0
  v6 = r1
  if r0 <= 0 then goto L110 end
  r0,r1 = v0,2
  goto L112
  ::L110::
  r0,r1 = v0,0
  ::L112::
  r0.bK_I = r1
  r0,r1,r2 = v0,i.tick,i.b_La
  goto L192
  ::L125::
  r0 = bit.arshift(bit.band(v2,248),3)
  r1 = r0
  v6 = r1
  if r0 <= 0 then goto L143 end
  r0,r1 = v0,4
  goto L169
  ::L143::
  v0.bK_I = bit.tobit(v4 - 1)
  if v0.bK_I >= 0 then goto L172 end
  r0,r1 = v0,bit.tobit(bit.arshift(bit.band(v2,28672),12) - 1)
  ::L169::
  r0.bK_I = r1
  ::L172::
  r0,r1,r2 = v0,bit.arshift(i.tick,1),i.b_La
  if v0.bK_I >= 0 then goto L192 end
  r3 = 0
  goto L196
  ::L192::
  r3 = v0.bK_I
  ::L196::
  r2 = a.ma_I_I(r2,r3)
  r0.bL_I = math.fmod(r1,r2)
  i.maa_V(v0)
  do return end
end

-- i.java  6241   aC()V
function i.maC_V(v0)
  local v1,v2,r0,r1
  v1 = v0.bG_I
  v2 = v0.bH_I
  v0.aE_I = 26
  v0.aF_I = 0
  r0 = i.mj_Z_I_I(v1,v2)
  if r0 == 0 then goto L56 end
  if i.offsets[v1][v2] > 12 then goto L56 end
  r0,r1 = v0,P.neg(bit.tobit(i.offsets[v1][v2] - 12))
  goto L170
  ::L56::
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L103 end
  if bit.band(v0.playerFlags,4096) ~= 0 then goto L97 end
  if v0.moveLeft > 12 then goto L173 end
  r0,r1 = v0,P.neg(bit.tobit(v0.moveLeft - 12))
  goto L170
  ::L97::
  r0,r1 = v0,12
  goto L170
  ::L103::
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 - 1),v2)
  if r0 == 0 then goto L134 end
  if v0.bQ_I ~= 4 then goto L173 end
  if v0.moveLeft <= 12 then goto L173 end
  goto L162
  ::L134::
  r0 = i.md_Z_I_I(v0,bit.tobit(v1 + 1),v2)
  if r0 == 0 then goto L173 end
  if v0.bQ_I ~= 2 then goto L173 end
  if v0.moveLeft <= 12 then goto L173 end
  ::L162::
  r0,r1 = v0,bit.tobit(v0.moveLeft - 12)
  ::L170::
  r0.bO_I = r1
  ::L173::
  r0 = v0
  r1 = r0
  r0.bO_I = bit.tobit(r1.bO_I + 24)
  v0.bP_I = 36
  do return end
end

-- i.java  6280   aD()V
function i.maD_V(v0)
  local v1,v2,r0,r1,r2
  v1 = bit.band(i.layer[v0.bG_I][v0.bH_I],255)
  v2 = bit.arshift(i.layer[v0.bG_I][v0.bH_I],8)
  if v1 == 14 then goto L47 end
  if v1 ~= 33 then goto L53 end
  ::L47::
  if v2 <= 11 then goto L106 end
  ::L53::
  v0.aG_I = 3
  v0.aH_I = bit.tobit(0 + v0.bR_I)
  if v1 ~= 14 then goto L83 end
  r0,r1,r2 = v0,i.a_ALa,8
  goto L95
  ::L83::
  if v1 ~= 33 then goto L106 end
  r0,r1,r2 = v0,i.a_ALa,22
  ::L95::
  r1,r2 = r1[r2],0
  r1 = a.ma_I_I(r1,r2)
  r0.bO_I = P.neg(bit.tobit(r1 - v2))
  ::L106::
  do return end
end

-- i.java  6307   aE()V
function i.maE_V(v0)
  local v1,v2,v3,v4,r0,r1
  v1 = v0.bG_I
  v2 = v0.bH_I
  v0.aG_I = 6
  r0 = bit.arshift(bit.band(i.params[v1][v2],3840),8)
  r1 = r0
  v3 = r1
  if r0 < 4 then goto L42 end
  v0.aG_I = -1
  do return end
  ::L42::
  if v3 ~= 0 then goto L59 end
  r0,r1 = v0,bit.tobit(0 + math.fmod(bit.arshift(i.tick,1),3))
  goto L65
  ::L59::
  r0,r1 = v0,bit.tobit(bit.tobit(3 + v3) - 1)
  ::L65::
  r0.aH_I = r1
  v4 = bit.band(i.params[v1][v2],7)
  v0.bN_I = bit.tobit(bit.tobit(i.offsets[v1][v2] * i.g_AB[v4]) + 2)
  v0.bO_I = bit.tobit(bit.tobit(i.offsets[v1][v2] * i.g_AB[bit.tobit(v4 + 8)]) + 2)
  if bit.band(i.params[v1][v2],16) ~= 0 then goto L215 end
  r0 = v4
  if r0 == 1 then goto L168 end
  if r0 == 2 then goto L181 end
  if r0 == 3 then goto L191 end
  if r0 == 4 then goto L204 end
  goto L214
  ::L168::
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I + 4)
  goto L290
  ::L181::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.bO_I + 4)
  goto L211
  ::L191::
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I - 4)
  goto L290
  ::L204::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.bO_I - 4)
  ::L211::
  r0.bO_I = r1
  ::L214::
  do return end
  ::L215::
  r0 = v4
  if r0 == 1 then goto L248 end
  if r0 == 2 then goto L259 end
  if r0 == 3 then goto L269 end
  if r0 == 4 then goto L280 end
  goto L290
  ::L248::
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I - 4)
  do return end
  ::L259::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.bO_I - 4)
  goto L287
  ::L269::
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I + 4)
  do return end
  ::L280::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.bO_I + 4)
  ::L287::
  r0.bO_I = r1
  ::L290::
  do return end
end
end
