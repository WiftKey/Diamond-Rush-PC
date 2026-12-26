-- i.java 11600–12272, mbD_V
return function(P,world,ctx,x,y,tile,param)
  local i=P.i
  local v13,r0,r1,r2,r3,r4
  ::L1480::
  r0 = tile
  if r0 == 0 then goto L3117 end
  if r0 == 1 then goto L3151 end
  if r0 == 2 then goto L3114 end
  if r0 == 4 then goto L3087 end
  if r0 == 5 then goto L3102 end
  if r0 == 6 then goto L2974 end
  if r0 == 7 then goto L2985 end
  if r0 == 8 then goto L3063 end
  if r0 == 10 then goto L2892 end
  if r0 == 11 then goto L2616 end
  if r0 == 12 then goto L2204 end
  if r0 == 14 then goto L2443 end
  if r0 == 16 then goto L2917 end
  if r0 == 18 then goto L2263 end
  if r0 == 19 then goto L2756 end
  if r0 == 22 then goto L2805 end
  if r0 == 23 then goto L2805 end
  if r0 == 24 then goto L3022 end
  if r0 == 26 then goto L3010 end
  if r0 == 27 then goto L3022 end
  if r0 == 28 then goto L2496 end
  if r0 == 30 then goto L2842 end
  if r0 == 31 then goto L2377 end
  if r0 == 33 then goto L2377 end
  if r0 == 34 then goto L2300 end
  if r0 == 35 then goto L2336 end
  if r0 == 36 then goto L2225 end
  if r0 == 37 then goto L2867 end
  if r0 == 38 then goto L2400 end
  if r0 == 39 then goto L2380 end
  if r0 == 40 then goto L2158 end
  if r0 == 41 then goto L2115 end
  if r0 == 42 then goto L2074 end
  if r0 == 43 then goto L2688 end
  if r0 == 44 then goto L2038 end
  if r0 == 45 then goto L2002 end
  if r0 == 46 then goto L1956 end
  if r0 == 47 then goto L1920 end
  if r0 == 48 then goto L1816 end
  if r0 == 49 then goto L2663 end
  if r0 == 51 then goto L3188 end
  if r0 == 52 then goto L3191 end
  if r0 == 53 then goto L3185 end
  if r0 == 79 then goto L2556 end
  goto L3194
  ::L1816::
  if bit.band(param,7) ~= 4 then goto L1838 end
  r0,r1,r2 = i.params[x],y,16
  goto L1847
  ::L1838::
  r0,r1,r2 = i.params[x],y,0
  ::L1847::
  r0[r1] = r2
  r0 = world
  r1 = r0
  r0.al_I = bit.tobit(r1.al_I + 1)
  world.c_J = bit.bor(P.long(world.c_J),1099511627776)
  world.c_J = bit.bor(P.long(world.c_J),4294967296)
  v13 = bit.tobit(y - 1)
  i.tiles[x][v13] = P.byte(48)
  i.params[x][v13] = 8
  i.mq_V_I_I(x,v13)
  goto L3217
  ::L1920::
  i.dirty[x][y] = P.byte(48)
  i.params[x][y] = 0
  world.c_J = bit.bor(P.long(world.c_J),8388608)
  goto L3217
  ::L1956::
  i.params[x][y] = 0
  i.dirty[x][y] = P.byte(24)
  i.offsets[x][y] = P.byte(0)
  world.c_J = bit.bor(P.long(world.c_J),137438953472)
  goto L3217
  ::L2002::
  i.params[x][y] = 0
  i.dirty[x][y] = P.byte(24)
  world.c_J = bit.bor(P.long(world.c_J),34359738368)
  goto L3217
  ::L2038::
  i.dirty[x][y] = P.byte(24)
  i.params[x][y] = 0
  world.c_J = bit.bor(P.long(world.c_J),17179869184)
  goto L3217
  ::L2074::
  ctx.scenes = ctx.scenes + 1
  ctx.objects = ctx.objects + 1
  world.c_J = bit.bor(P.long(world.c_J),2147483648)
  world.c_J = bit.bor(P.long(world.c_J),1073741824)
  i.mn_V_I_I(world,x,y)
  goto L3217
  ::L2115::
  if i.params[x][y] > 0 then goto L2137 end
  i.params[x][y] = 1
  ::L2137::
  r0 = world
  r1 = r0
  r0.aY_I = bit.tobit(r1.aY_I + i.params[x][y])
  goto L3217
  ::L2158::
  world.c_J = bit.bor(P.long(world.c_J),1073741824)
  ctx.scenes = ctx.scenes + 1
  world.j_Z = 1
  world.c_J = bit.bor(P.long(world.c_J),134217728)
  i.mn_V_I_I(world,x,y)
  ctx.objects = ctx.objects + 1
  goto L3217
  ::L2204::
  world.Q_I = x
  world.R_I = y
  world.gemsLeft = param
  goto L3217
  ::L2225::
  if i.params[x][y] == 1 then goto L2248 end
  i.params[x][y] = 0
  ::L2248::
  world.c_J = bit.bor(P.long(world.c_J),256)
  goto L3217
  ::L2263::
  world.ce_I = 0
  world.cf_I = 0
  world.c_J = bit.bor(P.long(world.c_J),549755813888)
  world.c_J = bit.bor(P.long(world.c_J),128)
  goto L3217
  ::L2300::
  i.tiles[x][y] = P.byte(-1)
  i.layer[x][y] = 15
  world.c_J = bit.bor(P.long(world.c_J),16777216)
  goto L3217
  ::L2336::
  i.tiles[x][y] = P.byte(35)
  i.layer[x][y] = -1
  world.c_J = bit.bor(P.long(world.c_J),16777216)
  world.ai_Z = 1
  goto L3217
  ::L2377::
  goto L3217
  ::L2380::
  world.j_Z = 1
  world.c_J = bit.bor(P.long(world.c_J),67108864)
  goto L3217
  ::L2400::
  world.j_Z = 1
  world.c_J = bit.bor(P.long(world.c_J),67108864)
  i.layer[x][y] = 27
  world.c_J = bit.bor(P.long(world.c_J),64)
  goto L3217
  ::L2443::
  world.c_J = bit.bor(P.long(world.c_J),4096)
  r0,r1 = i.params[x],y
  if i.params[x][y] ~= 4 then goto L2481 end
  r2 = 8
  goto L2482
  ::L2481::
  r2 = 0
  ::L2482::
  r0[r1] = r2
  r0,r1,r2 = i.dirty[x],y,24
  goto L3216
  ::L2496::
  world.c_J = bit.bor(P.long(world.c_J),2048)
  if param <= 10 then goto L2543 end
  r0,r1 = i.params[x],y
  r2,r3 = r0,r1
  r0[r1] = P.div(r2[r3],11)
  r0,r1 = i.params[x],y
  r2,r3 = r0,r1
  r0[r1] = bit.bor(r2[r3],8)
  ::L2543::
  r0,r1,r2 = i.dirty[x],y,24
  goto L3216
  ::L2556::
  world.playerX = 0
  world.playerY = y
  world.an_I = x
  i.tiles[x][y] = P.byte(-1)
  r0,r1,r2 = world,world,0
  r1,r2,r3 = r2,r1,r2
  r2.at_I = r3
  r0.cameraX = r1
  r0,r1,r2 = world,world,bit.tobit(bit.tobit(world.playerY * 24) - 160)
  r1,r2,r3 = r2,r1,r2
  r2.au_I = r3
  r0.cameraY = r1
  goto L3217
  ::L2616::
  r0,r1 = i.params[x],y
  if param ~= 1 then goto L2635 end
  r2 = 16
  goto L2636
  ::L2635::
  r2 = 0
  ::L2636::
  r0[r1] = r2
  i.dirty[x][y] = P.byte(48)
  world.c_J = bit.bor(P.long(world.c_J),16384)
  goto L3217
  ::L2663::
  world.c_J = bit.bor(P.long(world.c_J),2199023255552)
  r0,r1,r2 = i.dirty[x],y,48
  goto L3216
  ::L2688::
  r0 = world
  r1 = r0
  r1,r2 = r1.c_J,1
  if world.worldId ~= 1 then goto L2707 end
  r3 = 17
  goto L2709
  ::L2707::
  r3 = 15
  ::L2709::
  r0.c_J = P.long(bit.bor(P.long(r1),P.long(bit.lshift(P.long(r2),r3))))
  r0 = world
  r1 = r0
  r0.bu_I = bit.bor(r1.bu_I,1)
  i.params[x][y] = bit.bor(bit.band(param,-98305),65536)
  r0,r1,r2 = i.dirty[x],y,48
  goto L3216
  ::L2756::
  r0 = world
  r1 = r0
  r1,r2 = r1.c_J,1
  if world.worldId ~= 1 then goto L2775 end
  r3 = 17
  goto L2777
  ::L2775::
  r3 = 15
  ::L2777::
  r0.c_J = P.long(bit.bor(P.long(r1),P.long(bit.lshift(P.long(r2),r3))))
  r0 = world
  r1 = r0
  r0.bu_I = bit.bor(r1.bu_I,2)
  r0,r1,r2 = i.dirty[x],y,48
  goto L3216
  ::L2805::
  world.c_J = bit.bor(P.long(world.c_J),512)
  world.c_J = bit.bor(P.long(world.c_J),1024)
  r0,r1,r2 = i.dirty[x],y,48
  goto L3216
  ::L2842::
  world.c_J = bit.bor(P.long(world.c_J),128)
  i.params[x][y] = 0
  goto L3217
  ::L2867::
  world.c_J = bit.bor(P.long(world.c_J),33554432)
  i.params[x][y] = 0
  goto L3217
  ::L2892::
  i.params[x][y] = 0
  r0 = world
  r1 = r0
  r0.d_J = P.long(bit.bor(P.long(r1.d_J),2))
  goto L3217
  ::L2917::
  if i.tiles[x][bit.tobit(y + 1)] == 16 then goto L2959 end
  i.tiles[x][bit.tobit(y - 1)] = P.byte(16)
  i.params[x][bit.tobit(y - 1)] = param
  ::L2959::
  world.c_J = bit.bor(P.long(world.c_J),8192)
  goto L3217
  ::L2974::
  ctx.objects = ctx.objects + 1
  i.mn_V_I_I(world,x,y)
  ::L2985::
  world.c_J = bit.bor(P.long(world.c_J),16)
  i.params[x][y] = 0
  goto L3217
  ::L3010::
  world.c_J = bit.bor(P.long(world.c_J),1099511627776)
  ::L3022::
  ctx.scenes = ctx.scenes + 1
  ctx.objects = ctx.objects + 1
  world.c_J = bit.bor(P.long(world.c_J),1073741824)
  world.c_J = bit.bor(P.long(world.c_J),524288)
  i.mn_V_I_I(world,x,y)
  goto L3217
  ::L3063::
  world.c_J = bit.bor(P.long(world.c_J),32)
  world.c_J = bit.bor(P.long(world.c_J),8)
  ::L3087::
  if tile == 8 then goto L3102 end
  i.mn_V_I_I(world,x,y)
  ::L3102::
  world.c_J = bit.bor(P.long(world.c_J),4)
  ::L3114::
  ctx.objects = ctx.objects + 1
  ::L3117::
  i.dirty[x][y] = P.byte(48)
  i.params[x][y] = 0
  r0 = world
  r1 = r0
  r0.d_J = P.long(bit.bor(P.long(r1.d_J),1))
  goto L3217
  ::L3151::
  r0 = world
  r1 = r0
  r0.aY_I = bit.tobit(r1.aY_I + 1)
  i.dirty[x][y] = P.byte(48)
  i.params[x][y] = 0
  goto L3217
  ::L3185::
  goto L3217
  ::L3188::
  goto L3217
  ::L3191::
  goto L3217
  ::L3194::
  if tile >= 80 then goto L3217 end
  if tile <= -1 then goto L3217 end
  r0,r1,r2 = i.tiles[x],y,-1
  ::L3216::
  r0[r1] = P.byte(r2)
  ::L3217::
end
