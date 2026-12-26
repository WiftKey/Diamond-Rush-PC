-- i.java 11600–12272, mbD_V
return function(P,world,ctx,x,y,layer,param)
  local i=P.i
  local v13,v14,v15,v16,v17,r0,r1,r2,r3,r4
  if layer == -1 then goto L1480 end
  r0 = bit.band(layer,255)
  if r0 == 0 then goto L1145 end
  if r0 == 1 then goto L1121 end
  if r0 == 2 then goto L877 end
  if r0 == 3 then goto L1231 end
  if r0 == 4 then goto L1172 end
  if r0 == 5 then goto L1211 end
  if r0 == 6 then goto L1268 end
  if r0 == 7 then goto L1062 end
  if r0 == 8 then goto L947 end
  if r0 == 9 then goto L952 end
  if r0 == 14 then goto L733 end
  if r0 == 17 then goto L369 end
  if r0 == 19 then goto L349 end
  if r0 == 26 then goto L1121 end
  if r0 == 28 then goto L1221 end
  if r0 == 30 then goto L1106 end
  if r0 == 31 then goto L320 end
  if r0 == 33 then goto L733 end
  if r0 == 34 then goto L1468 end
  goto L1362
  ::L320::
  world.c_J = bit.bor(P.long(world.c_J),1073741824)
  i.layer[x][y] = bit.bor(bit.lshift(param,8),31)
  ::L349::
  i.layer[x][y] = bit.bor(bit.lshift(param,8),19)
  goto L1480
  ::L369::
  r0 = bit.band(i.layer[x][bit.tobit(y - 1)],255)
  r1 = r0
  v13 = r1
  if r0 == 14 then goto L399 end
  if v13 ~= 33 then goto L416 end
  ::L399::
  i.layer[x][bit.tobit(y - 1)] = bit.bor(65280,v13)
  ::L416::
  r0 = i.tiles[x][bit.tobit(y - 1)]
  r1 = r0
  v14 = r1
  if r0 == 19 then goto L488 end
  if r0 == 36 then goto L488 end
  if r0 == 43 then goto L488 end
  if r0 == 45 then goto L488 end
  if r0 == 46 then goto L488 end
  if r0 == 49 then goto L488 end
  goto L699
  ::L488::
  r0 = {}
  r1 = r0
  r2 = param
  P.initInteger(r1,r2)
  v15 = r0
  r0 = P.get(ctx.links,v15)
  r1 = r0
  v16 = r1
  if r0 ~= nil then goto L525 end
  r0 = {}
  r1 = r0
  r2 = 1
  P.initInteger(r1,r2)
  goto L539
  ::L525::
  r0 = {}
  r1 = r0
  r2 = v16
  r2 = P.intValue(r2)
  r2 = bit.tobit(r2 + 1)
  P.initInteger(r1,r2)
  ::L539::
  v16 = r0
  r0 = P.put(ctx.links,v15,v16)
  i.layer[x][y] = -1
  r0 = P.get(ctx.styles,v15)
  v17 = r0
  if v14 ~= 36 then goto L602 end
  if v17 ~= nil then goto L716 end
  r0,r1,r2 = ctx.styles,v15,{}
  r3 = r2
  r4 = 58
  P.initInteger(r3,r4)
  r0 = P.put(r0,r1,r2)
  goto L716
  ::L602::
  r0,r1,r2 = ctx.styles,v15,{}
  r3 = r2
  r4 = 57
  P.initInteger(r3,r4)
  r0 = P.put(r0,r1,r2)
  if world.i_B ~= 4 then goto L645 end
  r0,r1,r2 = ctx.styles,v15,{}
  r3 = r2
  r4 = 93
  P.initInteger(r3,r4)
  r0 = P.put(r0,r1,r2)
  goto L716
  ::L645::
  if world.i_B ~= 5 then goto L672 end
  r0,r1,r2 = ctx.styles,v15,{}
  r3 = r2
  r4 = 94
  P.initInteger(r3,r4)
  r0 = P.put(r0,r1,r2)
  goto L716
  ::L672::
  if world.i_B ~= 3 then goto L716 end
  r0,r1,r2 = ctx.styles,v15,{}
  r3 = r2
  r4 = 95
  P.initInteger(r3,r4)
  r0 = P.put(r0,r1,r2)
  goto L716
  ::L699::
  i.layer[x][y] = bit.bor(bit.lshift(param,8),17)
  ::L716::
  if param < 0 then goto L1480 end
  ctx.bits = bit.bor(ctx.bits,bit.lshift(1,param))
  goto L1480
  ::L733::
  r0 = i.me_Z(world)
  if r0 ~= 0 then goto L751 end
  i.layer[x][y] = 33
  ::L751::
  r0 = world
  r1 = r0
  r1,r2 = r1.c_J,1
  if bit.band(i.layer[x][y],255) ~= 14 then goto L780 end
  r3 = 22
  goto L782
  ::L780::
  r3 = 33
  ::L782::
  r0.c_J = P.long(bit.bor(P.long(r1),P.long(bit.lshift(P.long(r2),r3))))
  r0 = i.ma_Z_I_I_I_I(world,world.worldId,world.levelId,x,y)
  if r0 == 0 then goto L1480 end
  r0 = i.me_Z(world)
  if r0 == 0 then goto L849 end
  i.tiles[x][y] = P.byte(41)
  i.params[x][y] = 10
  r0 = world
  r1 = r0
  r0.aY_I = bit.tobit(r1.aY_I + 10)
  goto L1480
  ::L849::
  i.tiles[x][y] = P.byte(-1)
  r0,r1 = i.layer[x],y
  r2,r3 = r0,r1
  r0[r1] = bit.bor(r2[r3],256)
  goto L1480
  ::L877::
  world.c_J = bit.bor(P.long(world.c_J),1048576)
  r0 = param
  if r0 == 0 then goto L916 end
  if r0 == 1 then goto L916 end
  goto L928
  ::L916::
  world.c_J = bit.bor(P.long(world.c_J),524288)
  ::L928::
  i.layer[x][y] = bit.bor(bit.lshift(param,8),2)
  goto L1480
  ::L947::
  world.ah_Z = 1
  ::L952::
  if bit.band(layer,255) == 8 then goto L968 end
  world.ag_Z = 1
  ::L968::
  world.c_J = bit.bor(P.long(world.c_J),268435456)
  r0 = {}
  r1 = r0
  r2 = param
  P.initInteger(r1,r2)
  v15 = r0
  r0 = P.get(ctx.counts,v15)
  r1 = r0
  v16 = r1
  if r0 ~= nil then goto L1017 end
  r0 = {}
  r1 = r0
  r2 = 1
  P.initInteger(r1,r2)
  goto L1031
  ::L1017::
  r0 = {}
  r1 = r0
  r2 = v16
  r2 = P.intValue(r2)
  r2 = bit.tobit(r2 + 1)
  P.initInteger(r1,r2)
  ::L1031::
  v16 = r0
  r0 = P.put(ctx.counts,v15,v16)
  i.layer[x][y] = bit.bor(bit.lshift(param,8),layer)
  goto L1480
  ::L1062::
  if param == -1 then goto L1086 end
  i.q_AB[param] = P.byte(P.byte(x))
  i.r_AB[param] = P.byte(P.byte(y))
  ::L1086::
  i.layer[x][y] = bit.bor(bit.lshift(param,8),layer)
  goto L1480
  ::L1106::
  world.c_J = bit.bor(P.long(world.c_J),1073741824)
  ctx.scenes = ctx.scenes + 1
  ::L1121::
  i.layer[x][y] = bit.bor(bit.lshift(param,8),bit.band(layer,255))
  goto L1480
  ::L1145::
  ctx.scenes = ctx.scenes + 1
  i.layer[x][y] = bit.bor(bit.lshift(param,8),bit.band(layer,255))
  goto L1480
  ::L1172::
  ctx.beacons = ctx.beacons + 1
  world.c_J = bit.bor(P.long(world.c_J),16)
  i.layer[x][y] = bit.bor(bit.lshift(param,8),bit.band(layer,255))
  goto L1480
  ::L1211::
  world.p_B = P.byte(param)
  goto L1480
  ::L1221::
  world.q_B = P.byte(param)
  goto L1480
  ::L1231::
  i.dirty[x][y] = P.byte(127)
  if param <= 0 then goto L1480 end
  i.layer[x][y] = bit.bor(bit.lshift(bit.tobit(param + 1),8),3)
  goto L1480
  ::L1268::
  r0 = {}
  r1 = r0
  r2 = param
  P.initInteger(r1,r2)
  v15 = r0
  r0 = P.get(ctx.counts,v15)
  r1 = r0
  v16 = r1
  if r0 ~= nil then goto L1305 end
  r0 = {}
  r1 = r0
  r2 = 1
  P.initInteger(r1,r2)
  goto L1319
  ::L1305::
  r0 = {}
  r1 = r0
  r2 = v16
  r2 = P.intValue(r2)
  r2 = bit.tobit(r2 + 1)
  P.initInteger(r1,r2)
  ::L1319::
  v16 = r0
  r0 = P.put(ctx.counts,v15,v16)
  world.c_J = bit.bor(P.long(world.c_J),536870912)
  i.layer[x][y] = bit.bor(bit.lshift(param,8),6)
  goto L1480
  ::L1362::
  if layer < 20 then goto L1442 end
  if layer >= 26 then goto L1442 end
  i.layer[x][y] = layer
  r0 = world.worldId
  if r0 == 0 then goto L1416 end
  if r0 == 1 then goto L1427 end
  goto L1439
  ::L1416::
  r0 = world
  r1 = r0
  r1,r2 = r1.c_J,16
  goto L1435
  ::L1427::
  r0 = world
  r1 = r0
  r1,r2 = r1.c_J,2097152
  ::L1435::
  r0.c_J = P.long(bit.bor(P.long(r1),r2))
  ::L1439::
  goto L1480
  ::L1442::
  if layer >= 80 then goto L1480 end
  if layer <= -1 then goto L1480 end
  i.layer[x][y] = -1
  goto L1480
  ::L1468::
  world.c_J = bit.bor(P.long(world.c_J),17179869184)
  ::L1480::
end
