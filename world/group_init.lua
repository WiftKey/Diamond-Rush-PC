-- i.java 11600–12272, mbD_V
return function(P,world,ctx)
  local i=P.i
  local v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,v21,r0,r1,r2,r3,r4
  ::L3229::
  i.d_AB = P.array(0,bit.lshift(ctx.objects,1))
  v8 = 0
  ::L3241::
  if v8 >= i.d_AB.n then goto L3263 end
  i.d_AB[v8] = P.byte(0)
  v8 = v8 + 1
  goto L3241
  ::L3263::
  i.a_ALc = P.array(nil,ctx.scenes)
  i.p_AB = P.array(0,ctx.scenes)
  v8 = 0
  i.k_AB = P.array(0,bit.tobit(bit.tobit(ctx.beacons + 1) * 2))
  v9 = 31
  ::L3296::
  if v9 < 0 then goto L3317 end
  if bit.band(ctx.bits,bit.lshift(1,v9)) ~= 0 then goto L3317 end
  v9 = v9 + -1
  goto L3296
  ::L3317::
  v9 = v9 + 1
  if v9 <= 0 then goto L3339 end
  i.m_AB = P.array(0,v9)
  i.l_AB = P.array(0,v9)
  ::L3339::
  if world.al_I <= 0 then goto L3357 end
  i.e_AB = P.array(0,bit.tobit(world.al_I * 3))
  ::L3357::
  v10 = 0
  v11 = 0
  ::L3363::
  if v11 >= world.mapHeight then goto L4115 end
  v12 = 0
  ::L3375::
  if v12 >= world.mapWidth then goto L4109 end
  v13 = bit.band(i.layer[v12][v11],255)
  v14 = bit.arshift(i.layer[v12][v11],8)
  r0 = v13
  if r0 == 0 then goto L3472 end
  if r0 == 4 then goto L3692 end
  if r0 == 5 then goto L3722 end
  if r0 == 7 then goto L3486 end
  if r0 == 17 then goto L3748 end
  if r0 == 30 then goto L3472 end
  goto L3838
  ::L3472::
  r0,r1 = i.p_AB,v8
  v8 = v8 + 1
  r2 = P.byte(v14)
  goto L3837
  ::L3486::
  r0,r1 = ctx.counts,{}
  r2 = r1
  r3 = v14
  P.initInteger(r2,r3)
  r0 = P.get(r0,r1)
  v15 = r0
  v14 = bit.lshift(v14,8)
  if v15 == nil then goto L3529 end
  r0,r1 = bit.band(v14,-16),v15
  r1 = P.intValue(r1)
  v14 = bit.bor(r0,r1)
  ::L3529::
  if bit.band(i.layer[v12][bit.tobit(v11 - 1)],255) ~= 17 then goto L3553 end
  r0 = 1
  goto L3554
  ::L3553::
  r0 = 0
  ::L3554::
  v16 = r0
  if bit.band(i.layer[v12][bit.tobit(v11 + 1)],255) ~= 17 then goto L3620 end
  if bit.band(i.layer[bit.tobit(v12 + 1)][v11],255) == 26 then goto L3620 end
  if bit.band(i.layer[bit.tobit(v12 - 1)][v11],255) == 26 then goto L3620 end
  r0 = 1
  goto L3621
  ::L3620::
  r0 = 0
  ::L3621::
  v17 = r0
  if v16 ~= 0 then goto L3633 end
  if v17 == 0 then goto L3672 end
  ::L3633::
  v14 = bit.bor(bit.band(v14,-241),48)
  i.dirty[v12][v11] = P.byte(24)
  if v16 == 0 then goto L3672 end
  i.layer[v12][bit.tobit(v11 - 1)] = -1
  ::L3672::
  i.layer[v12][v11] = bit.bor(bit.lshift(v14,8),v13)
  goto L3838
  ::L3692::
  v18 = v14
  i.k_AB[bit.tobit(v18 * 2)] = P.byte(P.byte(v12))
  r0,r1,r2 = i.k_AB,bit.tobit(bit.tobit(v18 * 2) + 1),P.byte(v11)
  goto L3837
  ::L3722::
  i.k_AB[bit.tobit(ctx.beacons * 2)] = P.byte(P.byte(v12))
  r0,r1,r2 = i.k_AB,bit.tobit(bit.tobit(ctx.beacons * 2) + 1),P.byte(v11)
  goto L3837
  ::L3748::
  if v14 == -1 then goto L3838 end
  r0 = {}
  r1 = r0
  r2 = v14
  P.initInteger(r1,r2)
  v19 = r0
  r0 = P.get(ctx.links,v19)
  r1 = r0
  v20 = r1
  if r0 ~= nil then goto L3790 end
  r0 = {}
  r1 = r0
  r2 = 0
  P.initInteger(r1,r2)
  v20 = r0
  ::L3790::
  r0,r1,r2 = i.m_AB,v14,v20
  r2 = P.byteValue(r2)
  r0[r1] = P.byte(r2)
  r0 = P.get(ctx.styles,v19)
  r1 = r0
  v21 = r1
  if r0 ~= nil then goto L3827 end
  r0 = {}
  r1 = r0
  r2 = 59
  P.initInteger(r1,r2)
  v21 = r0
  ::L3827::
  r0,r1,r2 = i.l_AB,v14,v21
  r2 = P.byteValue(r2)
  ::L3837::
  r0[r1] = P.byte(r2)
  ::L3838::
  r0 = i.tiles[v12][v11]
  if r0 == 24 then goto L4066 end
  if r0 == 26 then goto L4040 end
  if r0 == 27 then goto L4079 end
  if r0 == 40 then goto L4092 end
  if r0 == 42 then goto L4053 end
  if r0 == 48 then goto L3904 end
  goto L4103
  ::L3904::
  if bit.band(i.params[v12][v11],8) == 0 then goto L4103 end
  r0 = v12
  if bit.band(i.params[v12][bit.tobit(v11 + 1)],16) ~= 0 then goto L3942 end
  r1 = 1
  goto L3943
  ::L3942::
  r1 = -1
  ::L3943::
  v15 = bit.tobit(r0 + r1)
  v16 = bit.tobit(v10 * 3)
  r0 = i.md_I_I_I(v15,v11)
  if r0 < 0 then goto L3997 end
  i.e_AB[bit.tobit(v16 + 0)] = P.byte(P.byte(v15))
  i.e_AB[bit.tobit(v16 + 1)] = P.byte(P.byte(v15))
  r0,r1,r2 = i.e_AB,bit.tobit(v16 + 2),P.byte(v11)
  goto L4005
  ::L3997::
  r0,r1,r2 = i.e_AB,bit.tobit(v16 + 2),-1
  ::L4005::
  r0[r1] = P.byte(r2)
  i.params[v12][v11] = bit.bor(bit.band(i.params[v12][v11],16777215),bit.lshift(v10,24))
  v10 = v10 + 1
  goto L4103
  ::L4040::
  r0,r1 = i.p_AB,v8
  v8 = v8 + 1
  r2 = 25
  goto L4102
  ::L4053::
  r0,r1 = i.p_AB,v8
  v8 = v8 + 1
  r2 = 11
  goto L4102
  ::L4066::
  r0,r1 = i.p_AB,v8
  v8 = v8 + 1
  r2 = 22
  goto L4102
  ::L4079::
  r0,r1 = i.p_AB,v8
  v8 = v8 + 1
  r2 = 23
  goto L4102
  ::L4092::
  r0,r1 = i.p_AB,v8
  v8 = v8 + 1
  r2 = 24
  ::L4102::
  r0[r1] = P.byte(r2)
  ::L4103::
  v12 = v12 + 1
  goto L3375
  ::L4109::
  v11 = v11 + 1
  goto L3363
  ::L4115::
  i.layer[bit.tobit(world.an_I - 2)][world.playerY] = bit.bor(bit.lshift(-193,8),7)
  if P.compare(P.long(bit.band(P.long(world.c_J),4294967296)),0) ~= 0 then goto L4163 end
  if i.i_AB[9] < 8 then goto L4322 end
  ::L4163::
  world.c_J = bit.bor(P.long(world.c_J),1099511627776)
  world.c_J = bit.bor(P.long(world.c_J),2)
  world.c_J = bit.bor(P.long(world.c_J),1)
  if P.compare(P.long(bit.band(P.long(world.c_J),131072)),0) == 0 then goto L4222 end
  world.c_J = bit.bor(P.long(world.c_J),262144)
  ::L4222::
  if P.compare(P.long(bit.band(P.long(world.c_J),32768)),0) == 0 then goto L4247 end
  world.c_J = bit.bor(P.long(world.c_J),65536)
  ::L4247::
  if P.compare(P.long(bit.band(P.long(world.c_J),34359738368)),0) == 0 then goto L4272 end
  world.c_J = bit.bor(P.long(world.c_J),68719476736)
  ::L4272::
  if P.compare(P.long(bit.band(P.long(world.c_J),137438953472)),0) == 0 then goto L4297 end
  world.c_J = bit.bor(P.long(world.c_J),274877906944)
  ::L4297::
  if P.compare(P.long(bit.band(P.long(world.c_J),2199023255552)),0) == 0 then goto L4322 end
  world.c_J = bit.bor(P.long(world.c_J),4398046511104)
  ::L4322::
end
