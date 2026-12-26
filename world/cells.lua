local cfg=require("core.config")
local enemies={[16]=true,[19]=true,[43]=true,[45]=true,[46]=true,[49]=true}
return function(P)
local i=P.i

-- i.java  12498   bF()V
function i.updateCells(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2,r3
  local radius=P.settings.distance
  local px,py=v0.playerX,v0.playerY
  v2 = px-radius
  v3 = px+radius
  v4 = py+radius
  v5 = py-radius
  v6 = 0
  if i.a_ALg[4] == nil then goto L88 end
  r0 = i.a_ALg[4].g_I
  r1 = r0
  v7 = r1
  if r0 ~= 0 then goto L63 end
  r0 = 0
  goto L86
  ::L63::
  if v7 > 10 then goto L74 end
  r0 = 1
  goto L86
  ::L74::
  if v7 > 20 then goto L85 end
  r0 = 2
  goto L86
  ::L85::
  r0 = 3
  ::L86::
  v6 = r0
  ::L88::
  if v2 >= 1 then goto L95 end
  v2 = 1
  ::L95::
  if v3 <= bit.tobit(v0.mapWidth - 2) then goto L112 end
  v3 = bit.tobit(v0.mapWidth - 2)
  ::L112::
  if v5 >= 1 then goto L121 end
  v5 = 1
  ::L121::
  if v4 <= bit.tobit(v0.mapHeight - 2) then goto L140 end
  v4 = bit.tobit(v0.mapHeight - 2)
  ::L140::
  r0,r1 = v0,v4
  ::L143::
  r0.cellY = r1
  if v0.cellY < v5 then goto L1614 end
  r0,r1 = v0,v2
  ::L157::
  r0.cellX = r1
  if v0.cellX > v3 then goto L1604 end
  -- Extra cells only dispatch enemy AI. Leave trigger layers, dirty counts
  -- of other objects, timers, gravity and water at their original range.
  if radius>cfg.radius and (math.abs(v0.cellX-px)>cfg.radius or math.abs(v0.cellY-py)>cfg.radius) then
    if not enemies[i.tiles[v0.cellX][v0.cellY]] or i.dirty[v0.cellX][v0.cellY]<=0 then goto L1594 end
    if v0.bi_I~=0 and v0.cellX==v0.bg_I and v0.cellY==v0.bh_I then goto L1594 end
    i.dirty[v0.cellX][v0.cellY]=P.byte(i.dirty[v0.cellX][v0.cellY]-6)
    goto enemy
  end
  if v0.bi_I == 0 then goto L201 end
  if v0.cellX ~= v0.bg_I then goto L201 end
  if v0.cellY ~= v0.bh_I then goto L201 end
  r0 = 1
  goto L202
  ::L201::
  r0 = 0
  ::L202::
  v7 = r0
  if i.dirty[v0.cellX][v0.cellY] <= 0 then goto L1594 end
  if v7 ~= 0 then goto L1594 end
  r0,r1 = i.dirty[v0.cellX],v0.cellY
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.tobit(r2[r3] - 6)))
  r0 = P.byte(bit.band(i.layer[v0.cellX][v0.cellY],255))
  r1 = r0
  v1 = r1
  if r0 == 0 then goto L730 end
  if r0 == 2 then goto L514 end
  if r0 == 3 then goto L649 end
  if r0 == 6 then goto L489 end
  if r0 == 7 then goto L806 end
  if r0 == 8 then goto L813 end
  if r0 == 9 then goto L817 end
  if r0 == 14 then goto L505 end
  if r0 == 26 then goto L482 end
  if r0 == 30 then goto L656 end
  if r0 == 32 then goto L475 end
  if r0 == 33 then goto L496 end
  if r0 == 35 then goto L439 end
  if r0 == 36 then goto L432 end
  if r0 == 37 then goto L439 end
  goto L821
  ::L432::
  i.mbd_V(v0)
  goto L821
  ::L439::
  if v0.cellX ~= v0.bg_I then goto L468 end
  if v0.cellY ~= v0.bh_I then goto L468 end
  if v0.bi_I ~= 0 then goto L821 end
  ::L468::
  i.mbH_V(v0)
  goto L821
  ::L475::
  i.mbL_V(v0)
  goto L821
  ::L482::
  i.mbP_V(v0)
  goto L821
  ::L489::
  i.mbM_V(v0)
  goto L821
  ::L496::
  i.mz_V_I(v0,33)
  goto L821
  ::L505::
  i.mz_V_I(v0,14)
  goto L821
  ::L514::
  r0 = bit.arshift(i.layer[v0.cellX][v0.cellY],8)
  if r0 == 0 then goto L548 end
  goto L646
  ::L548::
  if i.tiles[bit.tobit(v0.cellX - 1)][v0.cellY] == 30 then goto L646 end
  if i.tiles[bit.tobit(v0.cellX + 1)][v0.cellY] == 30 then goto L646 end
  if i.tiles[v0.cellX][bit.tobit(v0.cellY - 1)] == 30 then goto L646 end
  if i.tiles[v0.cellX][bit.tobit(v0.cellY + 1)] == 30 then goto L646 end
  v0.ay_I = -1
  i.mb_V_I_I_B(v0,v0.cellX,v0.cellY,2)
  ::L646::
  goto L821
  ::L649::
  i.mce_V(v0)
  goto L821
  ::L656::
  if v0.a_Lc ~= nil then goto L821 end
  if v0.bm_I ~= -1 then goto L821 end
  r0 = i.md_Z_I_I(v0,v0.cellX,v0.cellY)
  if r0 == 0 then goto L821 end
  if v0.moveLeft > 0 then goto L821 end
  v0.bm_I = bit.arshift(i.layer[v0.cellX][v0.cellY],8)
  i.layer[v0.cellX][v0.cellY] = -1
  goto L821
  ::L730::
  if v0.a_Lc ~= nil then goto L821 end
  if v0.bm_I ~= -1 then goto L821 end
  r0 = i.md_Z_I_I(v0,v0.cellX,v0.cellY)
  if r0 == 0 then goto L821 end
  if v0.moveLeft > 6 then goto L821 end
  v0.bm_I = bit.arshift(i.layer[v0.cellX][v0.cellY],8)
  i.layer[v0.cellX][v0.cellY] = -1
  goto L821
  ::L806::
  i.mcd_V(v0)
  goto L821
  ::L813::
  r0 = v0
  goto L818
  ::L817::
  r0 = v0
  ::L818::
  i.mcc_V(r0)
  ::L821::
  r0 = bit.arshift(bit.band(i.layer[v0.cellX][v0.cellY],-268435456),28)
  r1 = r0
  v8 = r1
  if r0 <= 0 then goto L851 end
  i.mbR_V(v0)
  ::L851::
  ::enemy::
  r0 = i.tiles[v0.cellX][v0.cellY]
  r1 = r0
  v1 = r1
  if r0 == 0 then goto L1453 end
  if r0 == 1 then goto L1446 end
  if r0 == 2 then goto L1357 end
  if r0 == 4 then goto L1400 end
  if r0 == 5 then goto L1392 end
  if r0 == 6 then goto L1408 end
  if r0 == 7 then goto L1417 end
  if r0 == 8 then goto L1573 end
  if r0 == 9 then goto L1460 end
  if r0 == 10 then goto L1261 end
  if r0 == 11 then goto L1282 end
  if r0 == 14 then goto L1254 end
  if r0 == 16 then goto L1247 end
  if r0 == 19 then goto L1339 end
  if r0 == 21 then goto L1268 end
  if r0 == 22 then goto L1586 end
  if r0 == 23 then goto L1580 end
  if r0 == 24 then goto L1303 end
  if r0 == 26 then goto L1321 end
  if r0 == 27 then goto L1312 end
  if r0 == 28 then goto L1240 end
  if r0 == 30 then goto L1296 end
  if r0 == 32 then goto L1275 end
  if r0 == 36 then goto L1233 end
  if r0 == 37 then goto L1289 end
  if r0 == 40 then goto L1224 end
  if r0 == 41 then goto L1426 end
  if r0 == 42 then goto L1348 end
  if r0 == 43 then goto L1330 end
  if r0 == 44 then goto L1217 end
  if r0 == 45 then goto L1210 end
  if r0 == 46 then goto L1203 end
  if r0 == 47 then goto L1435 end
  if r0 == 48 then goto L1168 end
  if r0 == 49 then goto L1159 end
  if r0 == 50 then goto L1107 end
  if r0 == 51 then goto L1374 end
  if r0 == 52 then goto L1383 end
  if r0 == 53 then goto L1365 end
  if r0 == 54 then goto L1100 end
  goto L1594
  ::L1100::
  i.explode(v0)
  goto L1594
  ::L1107::
  if v0.moveLeft >= 12 then goto L1594 end
  r0 = i.md_Z_I_I(v0,v0.cellX,v0.cellY)
  if r0 == 0 then goto L1594 end
  if v0.h_Z ~= 0 then goto L1594 end
  i.hurt(v0,1,48,i.h_AB[bit.band(v0.playerFlags,7)])
  goto L1594
  ::L1159::
  i.chase(v0,49)
  goto L1594
  ::L1168::
  if bit.band(i.params[v0.cellX][v0.cellY],8) ~= 0 then goto L1196 end
  i.md_V_B(v0,48)
  goto L1594
  ::L1196::
  i.mbG_V(v0)
  goto L1594
  ::L1203::
  i.mbJ_V(v0)
  goto L1594
  ::L1210::
  i.maL_V(v0)
  goto L1594
  ::L1217::
  i.updateIcicle(v0)
  goto L1594
  ::L1224::
  i.pickup(v0,40)
  goto L1594
  ::L1233::
  i.updateBrazier(v0)
  goto L1594
  ::L1240::
  i.mcb_V(v0)
  goto L1594
  ::L1247::
  i.updateGuard(v0)
  goto L1594
  ::L1254::
  i.movingTrap(v0)
  goto L1594
  ::L1261::
  i.mbW_V(v0)
  goto L1594
  ::L1268::
  i.mbY_V(v0)
  goto L1594
  ::L1275::
  i.mbX_V(v0)
  goto L1594
  ::L1282::
  i.updateFire(v0)
  goto L1594
  ::L1289::
  i.mbU_V(v0)
  goto L1594
  ::L1296::
  i.mbT_V(v0)
  goto L1594
  ::L1303::
  i.my_V_I(v0,24)
  goto L1594
  ::L1312::
  i.my_V_I(v0,27)
  goto L1594
  ::L1321::
  i.my_V_I(v0,26)
  goto L1594
  ::L1330::
  i.chase(v0,43)
  goto L1594
  ::L1339::
  i.chase(v0,19)
  goto L1594
  ::L1348::
  i.pickup(v0,42)
  goto L1594
  ::L1357::
  i.pickup(v0,2)
  goto L1594
  ::L1365::
  i.pickup(v0,53)
  goto L1594
  ::L1374::
  i.pickup(v0,51)
  goto L1594
  ::L1383::
  i.pickup(v0,52)
  goto L1594
  ::L1392::
  i.pickup(v0,5)
  goto L1594
  ::L1400::
  i.pickup(v0,4)
  goto L1594
  ::L1408::
  i.pickup(v0,6)
  goto L1594
  ::L1417::
  i.pickup(v0,7)
  goto L1594
  ::L1426::
  i.pickup(v0,41)
  goto L1594
  ::L1435::
  i.updateGravity(v0)
  i.mbI_V(v0)
  goto L1594
  ::L1446::
  i.updateGravity(v0)
  goto L1594
  ::L1453::
  i.updateGravity(v0)
  goto L1594
  ::L1460::
  if bit.band(i.params[v0.cellX][v0.cellY],264241152) ~= 138412032 then goto L1566 end
  i.dirty[v0.cellX][v0.cellY] = P.byte(24)
  if v0.aj_I <= 0 then goto L1515 end
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.aj_I - 1)
  goto L1529
  ::L1515::
  if v0.aj_I >= 0 then goto L1532 end
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.aj_I + 1)
  ::L1529::
  r0.aj_I = r1
  ::L1532::
  if v0.ak_I <= 0 then goto L1549 end
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.ak_I - 1)
  goto L1563
  ::L1549::
  if v0.ak_I >= 0 then goto L1566 end
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.ak_I + 1)
  ::L1563::
  r0.ak_I = r1
  ::L1566::
  i.updateGravity(v0)
  goto L1594
  ::L1573::
  i.updateGravity(v0)
  goto L1594
  ::L1580::
  r0,r1 = v0,23
  goto L1589
  ::L1586::
  r0,r1 = v0,22
  ::L1589::
  i.mo_V_I_I(r0,r1,v6)
  ::L1594::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.cellX + 1)
  goto L157
  ::L1604::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.cellY - 1)
  goto L143
  ::L1614::
  do return end
end
end
