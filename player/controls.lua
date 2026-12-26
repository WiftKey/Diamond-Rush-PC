local turn=require("player.turn")
local locks=require("mechanics.locks")
return function(P)
local c,i=P.c,P.i

-- i.java  7549   ba()V
function i.playerInput(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,r0,r1,r2,r3
  if v0.aa_Z == 0 then goto L29 end
  r0 = i.ma_Z_I(524288)
  if r0 ~= 0 then goto L25 end
  r0 = i.ma_Z_I(131072)
  if r0 == 0 then goto L29 end
  ::L25::
  i.maV_V(v0)
  ::L29::
  if v0.cl_I == 0 then goto L45 end
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L86 end
  ::L45::
  if v0.an_I ~= 0 then goto L86 end
  if v0.v_Z ~= 0 then goto L86 end
  if v0.health <= 0 then goto L86 end
  if i.a_ALg[0].f_I == 19 then goto L86 end
  if v0.C_Z == 0 then goto L91 end
  ::L86::
  i.keyMask = 0
  do return end
  ::L91::
  if v0.a_Lc == nil then goto L139 end
  r0 = i.ma_Z_I(32784)
  if r0 == 0 then goto L117 end
  c.ma_V(v0.a_Lc)
  goto L134
  ::L117::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L134 end
  v0.a_Lc.b_Z = 1
  ::L134::
  i.keyMask = 0
  do return end
  ::L139::
  if v0.freezeTicks <= 0 then goto L379 end
  v1 = 1
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L166 end
  v0.ak_I = -5
  goto L252
  ::L166::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L183 end
  v0.ak_I = 5
  goto L252
  ::L183::
  r0 = i.ma_Z_I(16388)
  if r0 == 0 then goto L201 end
  v0.aj_I = -5
  goto L252
  ::L201::
  r0 = i.ma_Z_I(65544)
  if r0 == 0 then goto L218 end
  v0.aj_I = 5
  goto L252
  ::L218::
  r0 = i.ma_Z_I(32784)
  if r0 == 0 then goto L230 end
  goto L252
  ::L230::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L250 end
  i.openPause(v0)
  i.keyMask = 0
  goto L252
  ::L250::
  v1 = 0
  ::L252::
  if v1 == 0 then goto L2055 end
  r0 = v0
  r1 = r0
  r0.freezeTicks = bit.tobit(r1.freezeTicks - 1)
  if v0.freezeTicks ~= 0 then goto L374 end
  if P.byte(bit.band(i.layer[v0.playerX][v0.playerY],255)) >= 0 then goto L309 end
  i.layer[v0.playerX][v0.playerY] = 32
  ::L309::
  if i.tiles[v0.playerX][v0.playerY] ~= 9 then goto L341 end
  i.tiles[v0.playerX][v0.playerY] = P.byte(-1)
  ::L341::
  v0.b_J = 40
  v0.moveLeft = 0
  v0.playerFlags = bit.bor(bit.band(v0.playerFlags,-113),0)
  r0,r1 = v0,v0
  r1 = i.mf_I(r1)
  i.mn_V_I(r0,r1)
  ::L374::
  i.keyMask = 0
  do return end
  ::L379::
  if turn.direction(P,v0) then return end
  ::L447::
  r0 = i.ma_Z_I(32784)
  if r0 == 0 then goto L1811 end
  i.keyMask = 0
  -- The automatic key animation owns the target until the key is used.
  if locks.busy(i,v0) then return end
  if v0.bS_I ~= v0.playerX then goto L516 end
  if v0.bT_I ~= v0.playerY then goto L516 end
  if bit.band(i.layer[v0.playerX][v0.playerY],255) ~= 4 then goto L516 end
  i.playSound(v0,9)
  i.restoreCheckpoint(v0)
  goto L2007
  ::L516::
  if i.water ~= nil then goto L526 end
  r0 = 0
  goto L545
  ::L526::
  r0 = i.ma_I_I_B_B_B(i.water[v0.playerX][v0.playerY],0,3,4)
  ::L545::
  r1 = r0
  v1 = r1
  if r0 == 8 then goto L2007 end
  if v1 == 7 then goto L2007 end
  v2 = bit.band(v0.playerFlags,7)
  v3 = -1
  v4 = -1
  v5 = 0
  if i.i_AB[9] < 2 then goto L944 end
  v6 = 0
  v7 = 0
  ::L590::
  if v7 >= 2 then goto L944 end
  if v7 ~= 0 then goto L605 end
  r0 = 1
  goto L606
  ::L605::
  r0 = -1
  ::L606::
  r1 = r0
  v8 = r1
  if r0 <= 0 then goto L625 end
  if v0.playerX < bit.tobit(v0.mapWidth - 3) then goto L638 end
  ::L625::
  if v8 >= 0 then goto L938 end
  if v0.playerX <= 3 then goto L938 end
  ::L638::
  v9 = 1
  ::L641::
  if v9 > 3 then goto L938 end
  v10 = bit.tobit(v0.playerX + bit.tobit(v8 * v9))
  v11 = i.tiles[v10][v0.playerY]
  r0 = bit.band(i.layer[v10][v0.playerY],255)
  r1 = r0
  v12 = r1
  if r0 ~= 7 then goto L719 end
  if bit.band(bit.arshift(i.layer[v10][v0.playerY],8),240) ~= 0 then goto L719 end
  goto L929
  ::L719::
  if v11 ~= 48 then goto L743 end
  if bit.band(i.params[v10][v0.playerY],8) ~= 0 then goto L932 end
  ::L743::
  r0 = v11
  if r0 == -1 then goto L926 end
  if r0 == 0 then goto L866 end
  if r0 == 1 then goto L866 end
  if r0 == 8 then goto L866 end
  if r0 == 9 then goto L866 end
  if r0 == 11 then goto L844 end
  if r0 == 14 then goto L866 end
  if r0 == 19 then goto L844 end
  if r0 == 43 then goto L844 end
  if r0 == 47 then goto L866 end
  if r0 == 48 then goto L866 end
  goto L929
  ::L844::
  if v8 <= 0 then goto L855 end
  r0,r1 = v6,2
  goto L863
  ::L855::
  if v8 >= 0 then goto L866 end
  r0,r1 = v6,4
  ::L863::
  v6 = bit.bor(r0,r1)
  ::L866::
  if v9 == 1 then goto L922 end
  if v4 >= 0 then goto L892 end
  if v8 <= 0 then goto L886 end
  r0 = 2
  goto L887
  ::L886::
  r0 = 4
  ::L887::
  v4 = r0
  goto L929
  ::L892::
  v5 = 1
  if v6 ~= 2 then goto L905 end
  r0 = 2
  goto L916
  ::L905::
  if v6 ~= 4 then goto L915 end
  r0 = 4
  goto L916
  ::L915::
  r0 = -1
  ::L916::
  v4 = r0
  r0 = 4
  goto L930
  ::L922::
  r0 = 4
  goto L930
  ::L926::
  goto L932
  ::L929::
  r0 = 4
  ::L930::
  v9 = r0
  ::L932::
  v9 = v9 + 1
  goto L641
  ::L938::
  v7 = v7 + 1
  goto L590
  ::L944::
  if i.i_AB[9] < 1 then goto L1606 end
  v0.j_B = 5
  v6 = 0
  r0 = P.array(0,12)
  r1 = r0
  r2,r3 = 0,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 1,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 2,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 3,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 4,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 5,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 6,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 7,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 8,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 9,2
  r1[r2] = r3
  r1 = r0
  r2,r3 = 10,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 11,-2
  r1[r2] = r3
  v7 = r0
  r0 = P.array(0,12)
  r1 = r0
  r2,r3 = 0,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 1,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 2,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 3,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 4,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 5,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 6,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 7,-1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 8,-2
  r1[r2] = r3
  r1 = r0
  r2,r3 = 9,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 10,2
  r1[r2] = r3
  r1 = r0
  r2,r3 = 11,0
  r1[r2] = r3
  v8 = r0
  r0 = P.array(0,12)
  r1 = r0
  r2,r3 = 0,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 1,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 2,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 3,0
  r1[r2] = r3
  r1 = r0
  r2,r3 = 4,3
  r1[r2] = r3
  r1 = r0
  r2,r3 = 5,6
  r1[r2] = r3
  r1 = r0
  r2,r3 = 6,12
  r1[r2] = r3
  r1 = r0
  r2,r3 = 7,9
  r1[r2] = r3
  r1 = r0
  r2,r3 = 8,1
  r1[r2] = r3
  r1 = r0
  r2,r3 = 9,2
  r1[r2] = r3
  r1 = r0
  r2,r3 = 10,4
  r1[r2] = r3
  r1 = r0
  r2,r3 = 11,8
  r1[r2] = r3
  v13 = r0
  v14 = 0
  ::L1151::
  if v14 >= v7.n then goto L1606 end
  v15 = bit.tobit(v0.playerX + v7[v14])
  v16 = bit.tobit(v0.playerY + v8[v14])
  if v15 < 0 then goto L1600 end
  if v15 >= v0.mapWidth then goto L1600 end
  if v16 < 0 then goto L1600 end
  if v16 < v0.mapHeight then goto L1214 end
  goto L1600
  ::L1214::
  v17 = bit.band(i.params[v15][v16],7)
  v18 = 0
  v19 = -1
  v20 = 0
  r0 = i.tiles[v15][v16]
  if r0 == 9 then goto L1328 end
  if r0 == 18 then goto L1328 end
  if r0 == 19 then goto L1359 end
  if r0 == 30 then goto L1328 end
  if r0 == 43 then goto L1359 end
  if r0 == 45 then goto L1378 end
  if r0 == 46 then goto L1342 end
  if r0 == 49 then goto L1342 end
  if r0 == 50 then goto L1342 end
  goto L1398
  ::L1328::
  if v13[v14] ~= 0 then goto L1398 end
  v20 = 1
  goto L1398
  ::L1342::
  if v13[v14] ~= 0 then goto L1398 end
  v6 = v6 + 1
  v20 = 1
  goto L1398
  ::L1359::
  if bit.band(i.params[v15][v16],248) ~= 0 then goto L1398 end
  goto L1395
  ::L1378::
  if bit.band(i.params[v15][v16],15) == 10 then goto L1398 end
  ::L1395::
  v18 = 1
  ::L1398::
  if v18 == 0 then goto L1548 end
  if v13[v14] ~= 0 then goto L1418 end
  r0 = bit.tobit(v14 + 1)
  goto L1534
  ::L1418::
  if i.offsets[v15][v16] < 12 then goto L1536 end
  if bit.band(v13[v14],1) == 0 then goto L1484 end
  if v17 ~= 3 then goto L1484 end
  if v7[v14] ~= 0 then goto L1460 end
  r0 = 1
  goto L1534
  ::L1460::
  if v7[v14] >= 0 then goto L1472 end
  r0 = 4
  goto L1534
  ::L1472::
  if v7[v14] <= 0 then goto L1536 end
  r0 = 2
  goto L1534
  ::L1484::
  if bit.band(v13[v14],8) == 0 then goto L1536 end
  if v17 ~= 2 then goto L1536 end
  if v8[v14] ~= 0 then goto L1513 end
  r0 = 4
  goto L1534
  ::L1513::
  if v8[v14] >= 0 then goto L1525 end
  r0 = 1
  goto L1534
  ::L1525::
  if v8[v14] <= 0 then goto L1536 end
  r0 = 3
  ::L1534::
  v19 = r0
  ::L1536::
  if v19 == -1 then goto L1548 end
  v20 = 1
  v6 = v6 + 1
  ::L1548::
  if v20 == 0 then goto L1600 end
  if v6 ~= 0 then goto L1583 end
  if v2 ~= bit.tobit(v14 + 1) then goto L1571 end
  v3 = v2
  goto L1600
  ::L1571::
  if v3 >= 0 then goto L1600 end
  v3 = bit.tobit(v14 + 1)
  goto L1600
  ::L1583::
  if v6 ~= 1 then goto L1595 end
  v3 = v19
  goto L1600
  ::L1595::
  v3 = v2
  goto L1606
  ::L1600::
  v14 = v14 + 1
  goto L1151
  ::L1606::
  if v3 <= 0 then goto L1634 end
  if v4 ~= v2 then goto L1634 end
  v0.j_B = 6
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),v2
  goto L1736
  ::L1634::
  if v3 <= 0 then goto L1660 end
  if v4 >= 0 then goto L1660 end
  if v5 ~= 0 then goto L1660 end
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),v3
  goto L1736
  ::L1660::
  if v3 >= 0 then goto L1677 end
  if v4 <= 0 then goto L1677 end
  if v5 ~= 0 then goto L1677 end
  goto L1720
  ::L1677::
  if v5 == 0 then goto L1710 end
  if v2 == 2 then goto L1692 end
  if v2 ~= 4 then goto L1710 end
  ::L1692::
  v0.j_B = 6
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),v2
  goto L1736
  ::L1710::
  if v5 == 0 then goto L1740 end
  if v4 <= 0 then goto L1740 end
  ::L1720::
  v0.j_B = 6
  r0,r1,r2 = v0,bit.band(v0.playerFlags,-8),v4
  ::L1736::
  r0.playerFlags = bit.bor(r1,r2)
  ::L1740::
  if v0.j_B ~= 6 then goto L2007 end
  if bit.band(i.layer[v0.playerX][v0.playerY],255) ~= 2 then goto L2007 end
  if bit.arshift(i.layer[v0.playerX][v0.playerY],8) ~= 1 then goto L2007 end
  v0.ay_I = -1
  i.mb_V_I_I_B(v0,v0.playerX,v0.playerY,2)
  goto L2007
  ::L1811::
  r0 = i.ma_Z_I(256)
  if r0 == 0 then goto L1990 end
  v0.ay_I = -1
  r0 = i.a_ALg[0].f_I
  r1 = r0
  v1 = r1
  if r0 ~= bit.tobit(bit.tobit(36 + bit.band(v0.playerFlags,7)) - 1) then goto L1889 end
  if bit.band(i.layer[v0.playerX][v0.playerY],255) ~= 4 then goto L1878 end
  i.restoreCheckpoint(v0)
  goto L1889
  ::L1878::
  i.playSound(v0,2)
  i.mn_V_I(v0,19)
  ::L1889::
  r0 = v1
  if r0 == 0 then goto L1948 end
  if r0 == 1 then goto L1948 end
  if r0 == 2 then goto L1948 end
  if r0 == 3 then goto L1948 end
  if r0 == 34 then goto L1948 end
  if r0 == 35 then goto L1948 end
  goto L1987
  ::L1948::
  if bit.band(i.layer[v0.playerX][v0.playerY],255) ~= 4 then goto L1976 end
  i.restoreCheckpoint(v0)
  goto L2007
  ::L1976::
  i.playSound(v0,2)
  i.mn_V_I(v0,19)
  ::L1987::
  goto L2007
  ::L1990::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L2007 end
  i.openPause(v0)
  i.keyMask = 0
  ::L2007::
  if v0.j_B == 5 then goto L2055 end
  if v0.k_B ~= 0 then goto L2055 end
  if v0.b_I ~= 0 then goto L2055 end
  if v0.j_B == bit.band(v0.playerFlags,7) then goto L2055 end
  v0.playerFlags = bit.bor(v0.playerFlags,4096)
  ::L2055::
  do return end
end
end
