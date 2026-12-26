return function(P)
local a,i=P.a,P.i

-- i.java  6546   aL()V
function i.maL_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,r0,r1,r2,r3
  v1 = v0.cellX
  v2 = v0.cellY
  i.dirty[v1][v2] = P.byte(24)
  v3 = bit.arshift(bit.band(i.params[v1][v2],7168),10)
  v4 = bit.band(i.params[v1][v2],15)
  v5 = 0
  if bit.band(i.layer[v1][v2],255) ~= 35 then goto L69 end
  r0 = 1
  goto L70
  ::L69::
  r0 = 0
  ::L70::
  v6 = r0
  if v4 ~= 10 then goto L86 end
  v5 = 100
  goto L133
  ::L86::
  r0 = a.ma_I_I(i.a_ALa[28],v4)
  v7 = r0
  v8 = 0
  ::L102::
  if v8 >= v7 then goto L133 end
  r0,r1,r2,r3 = v5,i.a_ALa[28],v4,v8
  r1 = a.ma_I_I_I(r1,r2,r3)
  v5 = bit.tobit(r0 + r1)
  v8 = v8 + 1
  goto L102
  ::L133::
  v7 = bit.arshift(bit.band(i.params[v1][v2],2088960),13)
  v7 = v7 + 1
  i.params[v1][v2] = bit.bor(bit.band(i.params[v1][v2],-2088961),bit.lshift(v7,13))
  if v4 < 4 then goto L200 end
  if v4 > 9 then goto L200 end
  r0,r1,r2 = i.offsets[v1],v2,12
  goto L207
  ::L200::
  r0,r1,r2 = i.offsets[v1],v2,0
  ::L207::
  r0[r1] = P.byte(r2)
  if v7 <= bit.arshift(v5,1) then goto L773 end
  if v6 ~= 0 then goto L342 end
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L318 end
  if v4 == 10 then goto L318 end
  r0 = v4
  if r0 == 4 then goto L280 end
  if r0 == 5 then goto L280 end
  if r0 == 6 then goto L284 end
  if r0 == 7 then goto L288 end
  if r0 == 8 then goto L288 end
  if r0 == 9 then goto L292 end
  goto L296
  ::L280::
  r0 = 1
  goto L307
  ::L284::
  r0 = 2
  goto L307
  ::L288::
  r0 = 3
  goto L307
  ::L292::
  r0 = 4
  goto L307
  ::L296::
  r0 = i.h_AB[bit.band(v0.playerFlags,7)]
  ::L307::
  v8 = r0
  i.hurt(v0,1,48,v8)
  ::L318::
  r0 = i.mi_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L342 end
  i.tiles[v1][v2] = P.byte(-1)
  i.mp_V_I_I(v0,v1,v2)
  do return end
  ::L342::
  if v7 < v5 then goto L773 end
  i.mq_V_I_I(v1,v2)
  r0 = i.ma_I_I_I_I_I_Z(v0,v1,v2,v0.playerX,v0.playerY,1)
  v10 = r0
  v11 = 0
  r0 = v4
  if r0 == 0 then goto L432 end
  if r0 == 3 then goto L432 end
  if r0 == 4 then goto L432 end
  if r0 == 7 then goto L432 end
  if r0 == 9 then goto L432 end
  goto L435
  ::L432::
  v11 = 1
  ::L435::
  if v10 ~= 4 then goto L445 end
  r0 = 1
  goto L446
  ::L445::
  r0 = 0
  ::L446::
  v12 = r0
  if v11 == v12 then goto L476 end
  if v12 == 0 then goto L464 end
  r0 = 3
  goto L465
  ::L464::
  r0 = 2
  ::L465::
  v9 = r0
  v13 = v1
  v14 = v2
  goto L657
  ::L476::
  v13 = bit.tobit(v1 - i.g_AB[v10])
  v14 = bit.tobit(v2 - i.g_AB[bit.tobit(8 + v10)])
  if v12 == 0 then goto L582 end
  r0 = i.md_Z_I_I(v0,v13,v14)
  if r0 == 0 then goto L532 end
  if v4 == 0 then goto L532 end
  v9 = 0
  v13 = v1
  v14 = v2
  goto L657
  ::L532::
  r0 = v10
  if r0 == 1 then goto L564 end
  if r0 == 3 then goto L573 end
  if r0 == 4 then goto L568 end
  goto L578
  ::L564::
  r0 = 4
  goto L655
  ::L568::
  r0 = 9
  goto L655
  ::L573::
  r0 = 7
  goto L655
  ::L578::
  r0 = 0
  goto L655
  ::L582::
  r0 = i.md_Z_I_I(v0,v13,v14)
  if r0 == 0 then goto L611 end
  if v4 == 1 then goto L611 end
  v9 = 1
  v13 = v1
  v14 = v2
  goto L657
  ::L611::
  r0 = v10
  if r0 == 1 then goto L640 end
  if r0 == 2 then goto L644 end
  if r0 == 3 then goto L649 end
  goto L654
  ::L640::
  r0 = 5
  goto L655
  ::L644::
  r0 = 6
  goto L655
  ::L649::
  r0 = 8
  goto L655
  ::L654::
  r0 = 1
  ::L655::
  v9 = r0
  ::L657::
  if i.tiles[v13][v14] >= 0 then goto L673 end
  r0 = 1
  goto L674
  ::L673::
  r0 = 0
  ::L674::
  r1 = r0
  v15 = r1
  if r0 == 0 then goto L685 end
  if v6 == 0 then goto L706 end
  ::L685::
  if v13 ~= v1 then goto L697 end
  if v14 == v2 then goto L700 end
  ::L697::
  v9 = 0
  ::L700::
  v13 = v1
  v14 = v2
  ::L706::
  i.tiles[v1][v2] = P.byte(-1)
  i.offsets[v13][v14] = P.byte(0)
  i.params[v13][v14] = bit.bor(bit.lshift(v3,10),v9)
  i.params[v13][v14] = bit.band(i.params[v13][v14],-2088961)
  i.tiles[v13][v14] = P.byte(45)
  ::L773::
  if v6 == 0 then goto L797 end
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L926 end
  if v4 == 10 then goto L926 end
  goto L908
  ::L797::
  v9 = v1
  v10 = v2
  r0 = v4
  if r0 == 0 then goto L891 end
  if r0 == 1 then goto L891 end
  if r0 == 2 then goto L891 end
  if r0 == 3 then goto L891 end
  if r0 == 4 then goto L894 end
  if r0 == 5 then goto L894 end
  if r0 == 6 then goto L885 end
  if r0 == 7 then goto L864 end
  if r0 == 8 then goto L864 end
  if r0 == 9 then goto L879 end
  if r0 == 10 then goto L870 end
  goto L897
  ::L864::
  v10 = v10 + -1
  goto L897
  ::L870::
  v9 = -1
  v10 = -1
  goto L897
  ::L879::
  v9 = v9 + 1
  goto L897
  ::L885::
  v9 = v9 + -1
  goto L897
  ::L891::
  goto L897
  ::L894::
  v10 = v10 + 1
  ::L897::
  r0 = i.md_Z_I_I(v0,v9,v10)
  if r0 == 0 then goto L926 end
  ::L908::
  i.hurt(v0,1,48,i.h_AB[bit.band(v0.playerFlags,7)])
  ::L926::
  do return end
end
end
