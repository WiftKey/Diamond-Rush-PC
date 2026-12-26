local cfg=require("core.config")
return function(P)
local i=P.i

-- i.java  10994   a(IIZ)Z
function i.tryMove(player,dx,dy,probe)
  local blocked,flags,x,y,direction,busy,pushTimer,remaining,delay,targetX,targetY,allowed,v16,v17,v18,v19,v20,v21,v22,v23,v24,v25,v26,r0,r1,r2,r3
  blocked = 0
  flags = player.playerFlags
  x = player.playerX
  y = player.playerY
  direction = player.k_B
  busy = player.v_Z
  pushTimer = player.pushTimer
  remaining = player.moveLeft
  delay = player.aW_I
  if dx <= 0 then goto L64 end
  r0,r1 = bit.band(flags,-8),2
  goto L96
  ::L64::
  if dx >= 0 then goto L77 end
  r0,r1 = bit.band(flags,-8),4
  goto L96
  ::L77::
  if dy >= 0 then goto L90 end
  r0,r1 = bit.band(flags,-8),1
  goto L96
  ::L90::
  r0,r1 = bit.band(flags,-8),3
  ::L96::
  flags = bit.bor(r0,r1)
  targetX = bit.tobit(x + dx)
  targetY = bit.tobit(y + dy)
  allowed = 0
  v16 = 0
  if targetX < 0 then goto L145 end
  if targetX >= player.mapWidth then goto L145 end
  if targetY < 0 then goto L145 end
  if targetY < player.mapHeight then goto L151 end
  ::L145::
  allowed = 1
  goto L1950
  ::L151::
  if i.water == nil then goto L184 end
  if i.water[targetX][targetY] == 0 then goto L184 end
  if i.i_AB[10] ~= 0 then goto L184 end
  allowed = 0
  blocked = 1
  ::L184::
  r0 = P.byte(bit.band(i.layer[targetX][targetY],255))
  r1 = r0
  v17 = r1
  if r0 == 1 then goto L472 end
  if r0 == 2 then goto L625 end
  if r0 == 3 then goto L730 end
  if r0 == 4 then goto L536 end
  if r0 == 5 then goto L607 end
  if r0 == 6 then goto L727 end
  if r0 == 7 then goto L504 end
  if r0 == 19 then goto L328 end
  if r0 == 28 then goto L592 end
  goto L758
  ::L328::
  if probe ~= 0 then goto L758 end
  v19 = bit.tobit(targetX + 3)
  v20 = targetY
  ::L342::
  if i.tiles[v19][v20] == 39 then goto L362 end
  v20 = v20 + -1
  goto L342
  ::L362::
  if player.j_Z ~= 0 then goto L373 end
  i.mcn_V(player)
  ::L373::
  player.j_Z = 1
  player.am_Z = 0
  if i.water ~= nil then goto L404 end
  i.water = P.array(0,player.mapWidth,player.mapHeight)
  ::L404::
  r0 = i.ma_B_B_B_B_B(player,P.byte(i.params[v19][v20]),P.byte(v19),P.byte(v20),0)
  i.mv_V_I_I(player,v19,v20)
  v19 = targetX
  ::L438::
  v20 = v20 + 1
  if bit.band(i.layer[v19][v20],255) ~= 19 then goto L758 end
  i.layer[v19][v20] = -1
  goto L438
  ::L472::
  if probe ~= 0 then goto L758 end
  player.bj_I = 120
  r0 = player
  r1 = r0
  r0.ab_I = bit.tobit(r1.ab_I + 1)
  i.mb_V_I_I_B(player,targetX,targetY,1)
  goto L758
  ::L504::
  r0 = bit.arshift(i.layer[targetX][targetY],8)
  r1 = r0
  v18 = r1
  if bit.arshift(bit.band(r0,240),4) < 2 then goto L532 end
  goto L758
  ::L532::
  r0 = 1
  goto L756
  ::L536::
  if probe ~= 0 then goto L758 end
  r0 = bit.arshift(bit.band(i.layer[targetX][targetY],-256),8)
  r1 = r0
  v18 = r1
  if r0 < player.ax_I then goto L758 end
  player.u_Z = 1
  player.ax_I = bit.tobit(v18 + 1)
  player.Z_I = bit.tobit(i.tick + 13)
  goto L758
  ::L592::
  if probe ~= 0 then goto L758 end
  busy = 1
  player.au_Z = 0
  goto L758
  ::L607::
  allowed = 1
  if probe ~= 0 then goto L758 end
  busy = 1
  player.au_Z = 1
  goto L758
  ::L625::
  if probe ~= 0 then goto L758 end
  v16 = 1
  r0 = bit.arshift(i.layer[targetX][targetY],8)
  r1 = r0
  v18 = r1
  if r0 == 0 then goto L672 end
  if r0 == 1 then goto L697 end
  goto L724
  ::L672::
  if i.i_AB[9] < 1 then goto L693 end
  player.ay_I = 7
  r0,r1 = player,0
  goto L721
  ::L693::
  r0 = player
  goto L714
  ::L697::
  if i.i_AB[9] < 2 then goto L713 end
  r0,r1 = player,7
  goto L716
  ::L713::
  r0 = player
  ::L714::
  r1 = 13
  ::L716::
  r0.ay_I = r1
  r0,r1 = player,1
  ::L721::
  r0.az_I = r1
  ::L724::
  goto L758
  ::L727::
  goto L758
  ::L730::
  if bit.arshift(i.layer[targetX][targetY],8) >= 3 then goto L752 end
  allowed = 1
  goto L758
  ::L752::
  allowed = 0
  r0 = 1
  ::L756::
  blocked = r0
  ::L758::
  if blocked ~= 0 then goto L1950 end
  r0 = i.tiles[targetX][targetY]
  r1 = r0
  v19 = r1
  if r0 == -1 then goto L1690 end
  if r0 == 0 then goto L1066 end
  if r0 == 1 then goto L1020 end
  if r0 == 2 then goto L1020 end
  if r0 == 4 then goto L1020 end
  if r0 == 5 then goto L1020 end
  if r0 == 6 then goto L1020 end
  if r0 == 7 then goto L1020 end
  if r0 == 8 then goto L1066 end
  if r0 == 9 then goto L1066 end
  if r0 == 10 then goto L1026 end
  if r0 == 11 then goto L1020 end
  if r0 == 14 then goto L1020 end
  if r0 == 19 then goto L1020 end
  if r0 == 24 then goto L1020 end
  if r0 == 26 then goto L1020 end
  if r0 == 27 then goto L1020 end
  if r0 == 28 then goto L1904 end
  if r0 == 31 then goto L1014 end
  if r0 == 33 then goto L1020 end
  if r0 == 34 then goto L1008 end
  if r0 == 35 then goto L1008 end
  if r0 == 40 then goto L1020 end
  if r0 == 41 then goto L1020 end
  if r0 == 42 then goto L1020 end
  if r0 == 43 then goto L1020 end
  if r0 == 45 then goto L1020 end
  if r0 == 47 then goto L1066 end
  if r0 == 48 then goto L1362 end
  if r0 == 49 then goto L1014 end
  if r0 == 50 then goto L1020 end
  if r0 == 51 then goto L1020 end
  if r0 == 52 then goto L1020 end
  if r0 == 53 then goto L1020 end
  goto L1917
  ::L1008::
  allowed = probe
  goto L1950
  ::L1014::
  allowed = 0
  goto L1950
  ::L1020::
  allowed = 1
  goto L1950
  ::L1026::
  if player.x_B ~= 3 then goto L1950 end
  if probe ~= 0 then goto L1060 end
  if i.params[targetX][targetY] > 0 then goto L1060 end
  i.params[targetX][targetY] = 1
  ::L1060::
  allowed = 1
  goto L1950
  ::L1066::
  v20 = bit.tobit(x + bit.lshift(dx,1))
  v21 = bit.tobit(y + bit.lshift(dy,1))
  if player.i_B ~= 4 then goto L1154 end
  r0 = i.mg_I(player)
  v22 = r0
  if v20 == v22 then goto L1112 end
  if v20 ~= bit.tobit(v22 + 1) then goto L1154 end
  ::L1112::
  r0 = i.mh_I(player)
  v23 = r0
  if v21 < v23 then goto L1154 end
  flags = bit.bor(flags,8)
  r0 = player
  if bit.band(flags,7) ~= 2 then goto L1147 end
  r1 = 8
  goto L1149
  ::L1147::
  r1 = 9
  ::L1149::
  i.mn_V_I(r0,r1)
  do return 0 end
  ::L1154::
  pushTimer = pushTimer + -1
  v22 = bit.band(i.layer[v20][v21],255)
  v23 = bit.arshift(i.layer[v20][v21],8)
  v24 = i.tiles[targetX][bit.tobit(y + 1)]
  if pushTimer < 0 then goto L1208 end
  if probe == 0 then goto L1322 end
  ::L1208::
  if dx == 0 then goto L1322 end
  r0 = i.mf_Z_I_I(v20,v21)
  if r0 == 0 then goto L1322 end
  if v22 ~= 7 then goto L1238 end
  if bit.band(v23,240) == 0 then goto L1322 end
  ::L1238::
  if v24 == 19 then goto L1266 end
  if v24 == 45 then goto L1266 end
  if v24 == 49 then goto L1266 end
  if v24 ~= 43 then goto L1286 end
  ::L1266::
  if bit.band(i.layer[targetX][bit.tobit(y + 1)],255) ~= 35 then goto L1322 end
  ::L1286::
  if probe ~= 0 then goto L1309 end
  r0,r1,r2 = player,targetX,targetY
  if dx <= 0 then goto L1303 end
  r3 = 1
  goto L1304
  ::L1303::
  r3 = 0
  ::L1304::
  i.ma_V_I_I_Z_B(r0,r1,r2,r3,v19)
  ::L1309::
  allowed = 1
  flags = bit.bor(flags,8)
  goto L1950
  ::L1322::
  if dx == 0 then goto L1333 end
  flags = bit.bor(flags,8)
  ::L1333::
  direction = 0
  i.params[targetX][targetY] = bit.bor(bit.band(i.params[targetX][targetY],-8),0)
  goto L1950
  ::L1362::
  v20 = bit.tobit(x + bit.lshift(dx,1))
  v21 = bit.tobit(y + bit.lshift(dy,1))
  pushTimer = pushTimer + -1
  if bit.band(i.params[targetX][targetY],8) == 0 then goto L1403 end
  v25 = 0
  r0 = 1
  goto L1407
  ::L1403::
  v25 = -1
  r0 = 0
  ::L1407::
  v26 = r0
  if pushTimer < 0 then goto L1418 end
  if probe == 0 then goto L1673 end
  ::L1418::
  if dx == 0 then goto L1673 end
  if i.tiles[v20][bit.tobit(v21 + v25)] >= 0 then goto L1673 end
  if i.tiles[v20][bit.tobit(v21 + v26)] >= 0 then goto L1673 end
  if i.tiles[targetX][bit.tobit(bit.tobit(targetY + v26) + 1)] < 0 then goto L1673 end
  if probe ~= 0 then goto L1660 end
  i.tiles[v20][bit.tobit(v21 + v25)] = P.byte(v19)
  i.tiles[v20][bit.tobit(v21 + v26)] = P.byte(v19)
  i.tiles[targetX][bit.tobit(targetY + v25)] = P.byte(-1)
  i.tiles[targetX][bit.tobit(targetY + v26)] = P.byte(-1)
  i.params[v20][bit.tobit(v21 + v25)] = i.params[targetX][bit.tobit(targetY + v25)]
  r0,r1,r2 = i.params[v20],bit.tobit(v21 + v26),bit.band(i.params[targetX][bit.tobit(targetY + v26)],-16)
  if dx <= 0 then goto L1585 end
  r3 = 2
  goto L1586
  ::L1585::
  r3 = 4
  ::L1586::
  r0[r1] = bit.bor(r2,r3)
  i.offsets[v20][bit.tobit(v21 + v26)] = P.byte(18)
  i.dirty[v20][bit.tobit(bit.tobit(v21 + v25) - 1)] = P.byte(48)
  i.dirty[v20][bit.tobit(bit.tobit(v21 + v25) - 1)] = P.byte(48)
  i.dirty[v20][bit.tobit(bit.tobit(v21 + v25) - 1)] = P.byte(48)
  i.mq_V_I_I(v20,bit.tobit(v21 + v26))
  ::L1660::
  allowed = 1
  flags = bit.bor(flags,8)
  goto L1950
  ::L1673::
  if dx == 0 then goto L1684 end
  flags = bit.bor(flags,8)
  ::L1684::
  direction = 0
  goto L1950
  ::L1690::
  if targetX == 0 then goto L1722 end
  if targetY == 0 then goto L1722 end
  if targetX == bit.tobit(player.mapWidth - 1) then goto L1722 end
  if targetY ~= bit.tobit(player.mapHeight - 1) then goto L1726 end
  ::L1722::
  r0 = 1
  goto L1892
  ::L1726::
  if dx == 0 then goto L1762 end
  if i.tiles[targetX][bit.tobit(y + 1)] ~= 0 then goto L1762 end
  if bit.band(i.params[targetX][bit.tobit(y + 1)],7) == 3 then goto L1878 end
  ::L1762::
  if player.aI_I < 24 then goto L1837 end
  if i.tiles[targetX][bit.tobit(targetY - 1)] ~= 28 then goto L1804 end
  if bit.band(i.params[targetX][bit.tobit(targetY - 1)],8) == 0 then goto L1878 end
  ::L1804::
  if i.tiles[targetX][bit.tobit(targetY + 1)] ~= 28 then goto L1837 end
  if bit.band(i.params[targetX][bit.tobit(targetY + 1)],8) == 0 then goto L1878 end
  ::L1837::
  if player.aK_I < 24 then goto L1891 end
  if i.tiles[targetX][bit.tobit(targetY - 1)] == 28 then goto L1878 end
  if i.tiles[targetX][bit.tobit(targetY + 1)] ~= 28 then goto L1891 end
  ::L1878::
  if probe == 0 then goto L1885 end
  goto L1891
  ::L1885::
  direction = 0
  goto L1894
  ::L1891::
  r0 = 1
  ::L1892::
  allowed = r0
  ::L1894::
  flags = bit.band(flags,-9)
  goto L1950
  ::L1904::
  direction = 0
  flags = bit.band(flags,-9)
  goto L1950
  ::L1917::
  dx = 0
  allowed = 0
  if player.k_B == 4 then goto L1938 end
  if player.k_B ~= 2 then goto L1950 end
  ::L1938::
  i.mn_V_I(player,bit.tobit(bit.tobit(0 + player.k_B) - 1))
  ::L1950::
  if probe ~= 0 then goto L1969 end
  if allowed == 0 then goto L1969 end
  if v16 ~= 0 then goto L1969 end
  player.ay_I = -1
  ::L1969::
  if allowed == 0 then goto L2020 end
  if delay ~= 0 then goto L2020 end
  remaining = cfg.remaining
  x = bit.tobit(x + dx)
  y = bit.tobit(y + dy)
  if bit.band(flags,8) ~= 0 then goto L2035 end
  if probe ~= 0 then goto L2035 end
  i.mn_V_I(player,bit.tobit(bit.tobit(4 + direction) - 1))
  goto L2035
  ::L2020::
  if dx == 0 then goto L2035 end
  if probe ~= 0 then goto L2035 end
  flags = bit.bor(flags,8)
  ::L2035::
  if bit.band(flags,8) == 0 then goto L2067 end
  if probe ~= 0 then goto L2067 end
  r0 = player
  if bit.band(flags,7) ~= 2 then goto L2062 end
  r1 = 8
  goto L2064
  ::L2062::
  r1 = 9
  ::L2064::
  i.mn_V_I(r0,r1)
  ::L2067::
  if probe ~= 0 then goto L2119 end
  player.playerFlags = flags
  player.playerX = x
  player.playerY = y
  player.k_B = direction
  player.v_Z = busy
  player.pushTimer = pushTimer
  player.moveLeft = remaining
  player.aW_I = delay
  ::L2119::
  do return allowed end
end
end
