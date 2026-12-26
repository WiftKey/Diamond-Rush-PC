local cfg=require("core.config")
return function(P)
local i=P.i

-- i.java  672   a(III)V
function i.hurt(v0,v1,v2,v3)
  local v4,v5,v6,v7,v8,r0,r1,r2,r3
  v0.aA_I = -1
  v0.aD_I = -1
  v0.aC_I = -1
  r0 = i.a_ALg
  if bit.band(v0.playerFlags,16384) ~= 0 then goto L33 end
  r1 = 0
  goto L34
  ::L33::
  r1 = 3
  ::L34::
  r0 = r0[r1]
  r1 = r0
  v4 = r1
  r0 = r0.f_I
  r1 = r0
  v5 = r1
  if r0 ~= 40 then goto L50 end
  do return end
  ::L50::
  if v5 ~= 48 then goto L58 end
  do return end
  ::L58::
  if v5 ~= 47 then goto L66 end
  do return end
  ::L66::
  if P.compare(v0.b_J,0) > 0 then goto L108 end
  if v0.aW_I ~= 0 then goto L108 end
  if v0.bi_I ~= 0 then goto L108 end
  if v0.k_B == 6 then goto L108 end
  if bit.band(v0.playerFlags,112) == 0 then goto L115 end
  ::L108::
  if v0.freezeTicks <= 0 then goto L439 end
  ::L115::
  r0 = v0
  r1 = r0
  r0.bc_I = bit.tobit(r1.bc_I + 1)
  i.setHealth(v0,P.byte(bit.tobit(v0.health - v1)))
  if v0.bl_I ~= 0 then goto L175 end
  if v0.health ~= 0 then goto L175 end
  v0.l_J = 0
  v0.co_I = v0.cellX
  v0.cp_I = v0.cellY
  i.c_La = nil
  ::L175::
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-113),v2)
  i.playSound(v0,5)
  r0 = v2
  if r0 == 16 then goto L220 end
  if r0 == 64 then goto L295 end
  goto L303
  ::L220::
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.ak_I = r3
  r0.aj_I = r1
  v0.freezeTicks = 5
  i.tiles[v0.playerX][v0.playerY] = P.byte(9)
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-113),0)
  i.params[v0.playerX][v0.playerY] = 138412032
  i.dirty[v0.playerX][v0.playerY] = P.byte(24)
  do return end
  ::L295::
  i.mn_V_I(v0,1000)
  do return end
  ::L303::
  i.mn_V_I(v0,10)
  if v3 == 0 then goto L439 end
  v6 = P.byte(v3)
  ::L317::
  v7 = bit.tobit(v0.playerX - i.g_AB[v6])
  v8 = bit.tobit(v0.playerY - i.g_AB[bit.tobit(v6 + 8)])
  if i.tiles[v7][v8] >= 0 then goto L417 end
  if P.byte(bit.band(i.layer[v7][v8],255)) >= 0 then goto L417 end
  v0.playerX = v7
  v0.playerY = v8
  v0.moveLeft = cfg.remaining
  v0.j_B = 0
  v0.playerFlags = bit.bor(bit.bor(bit.band(v0.playerFlags,-8),v6),2048)
  do return end
  ::L417::
  if v6 < 4 then goto L427 end
  r0 = 1
  goto L432
  ::L427::
  r0 = P.byte(bit.tobit(v6 + 1))
  ::L432::
  r1 = r0
  v6 = r1
  if r0 ~= v3 then goto L317 end
  ::L439::
  do return end
end

-- i.java  730   a(B)V
function i.setHealth(v0,v1)
  local r0,r1
  v0.health = v1
  if v0.health > 0 then goto L17 end
  r0,r1 = v0,0
  goto L37
  ::L17::
  if v0.health <= i.i_AB[8] then goto L40 end
  r0,r1 = v0,i.i_AB[8]
  ::L37::
  r0.health = r1
  ::L40::
  i.mB_V(v0)
  do return end
end
end
