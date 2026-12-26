return function(P)
local i=P.i
local GloftDIRU=P.app

-- i.java  9557   f()I
function i.mf_I(v0)
  local v1
  v1 = 0
  if v0.health > 0 then goto L26 end
  i.playSound(v0,2)
  v1 = 12
  v0.aW_I = 80
  goto L58
  ::L26::
  v1 = bit.tobit(bit.tobit(0 + bit.band(v0.playerFlags,7)) - 1)
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-113),0)
  v0.b_J = 40
  ::L58::
  v0.k_B = 0
  do return v1 end
end

-- i.java  9573   t(I)V
function i.mt_V_I(v0)
  local r0
  if i.k_Z == 0 then goto L17 end
  r0 = P.vibrate(i.a_LGloftDIRU.a_Display,v0)
  ::L17::
  do return end
end

-- i.java  9579   bn()V
function i.mbn_V(v0)
  local v1,v2,v3,v4,r0,r1
  if v0.o_B > 0 then goto L458 end
  if v0.bi_I <= 0 then goto L18 end
  r0 = 1
  goto L19
  ::L18::
  r0 = -1
  ::L19::
  v1 = r0
  r0 = v0
  r1 = r0
  r0.bi_I = bit.tobit(r1.bi_I - v1)
  if v0.bi_I == 0 then goto L332 end
  if i.tiles[v0.bg_I][v0.bh_I] ~= 48 then goto L221 end
  v2 = i.params[v0.bg_I][v0.bh_I]
  r0 = v0.bh_I
  if bit.band(v2,8) ~= 0 then goto L84 end
  r1 = -1
  goto L85
  ::L84::
  r1 = 1
  ::L85::
  v3 = bit.tobit(r0 + r1)
  if i.tiles[bit.tobit(v0.bg_I + v1)][v3] >= 0 then goto L174 end
  i.tiles[bit.tobit(v0.bg_I + v1)][v3] = P.byte(i.tiles[v0.bg_I][v3])
  i.tiles[v0.bg_I][v3] = P.byte(-1)
  i.params[bit.tobit(v0.bg_I + v1)][v3] = i.params[v0.bg_I][v3]
  i.offsets[v0.bg_I][v3] = P.byte(v0.o_B)
  goto L221
  ::L174::
  r0 = v0.playerX
  ::L178::
  v4 = bit.tobit(r0 - v1)
  if i.tiles[v4][v0.playerY] ~= 32 then goto L215 end
  i.tiles[v4][v0.playerY] = P.byte(-1)
  r0 = v4
  goto L178
  ::L215::
  v0.bi_I = 0
  do return end
  ::L221::
  i.tiles[bit.tobit(v0.bg_I + v1)][v0.bh_I] = P.byte(i.tiles[v0.bg_I][v0.bh_I])
  i.tiles[v0.bg_I][v0.bh_I] = P.byte(-1)
  i.mb_V_I_I(v0,v0.bg_I,v0.bh_I)
  r0 = v0
  r1 = r0
  r0.bg_I = bit.tobit(r1.bg_I + v1)
  i.params[v0.bg_I][v0.bh_I] = bit.bor(v0.be_I,-2147483648)
  v0.o_B = 18
  i.offsets[v0.bg_I][v0.bh_I] = P.byte(v0.o_B)
  goto L444
  ::L332::
  if i.tiles[v0.bg_I][v0.bh_I] ~= 48 then goto L396 end
  v2 = i.params[v0.bg_I][v0.bh_I]
  r0 = v0.bh_I
  if bit.band(v2,8) ~= 0 then goto L379 end
  r1 = -1
  goto L380
  ::L379::
  r1 = 1
  ::L380::
  v3 = bit.tobit(r0 + r1)
  i.offsets[v0.bg_I][v3] = P.byte(0)
  goto L413
  ::L396::
  i.params[v0.bg_I][v0.bh_I] = v0.bf_I
  ::L413::
  i.offsets[v0.bg_I][v0.bh_I] = P.byte(0)
  v0.bf_I = -1
  i.mc_V_I_I(v0,v0.bg_I,v0.bh_I)
  ::L444::
  i.mq_V_I_I(bit.tobit(v0.bg_I - v1),v0.bh_I)
  do return end
  ::L458::
  r0 = v0
  r1 = r0
  r0.o_B = P.byte(bit.tobit(r1.o_B - 6))
  i.offsets[v0.bg_I][v0.bh_I] = P.byte(v0.o_B)
  if v0.bi_I == 1 then goto L503 end
  if v0.bi_I ~= -1 then goto L544 end
  ::L503::
  if v0.o_B > 6 then goto L544 end
  if bit.band(v0.playerFlags,112) ~= 0 then goto L544 end
  r0 = v0
  if bit.band(v0.playerFlags,7) ~= 4 then goto L539 end
  r1 = 23
  goto L541
  ::L539::
  r1 = 21
  ::L541::
  i.mn_V_I(r0,r1)
  ::L544::
  do return end
end
end
