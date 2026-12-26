return function(P)
local a,g,i=P.a,P.g,P.i

-- i.java  2497   g(I)V
function i.mg_V_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,r0,r1,r2,r3,r4,r5,r6,r7
  if math.fmod(v1,10) ~= 0 then goto L106 end
  v0.a_InputStream = nil
  r0 = {}
  r1 = r0
  r2 = "/gen"
  P.initStringBuffer(r1,r2)
  r0 = P.append(r0,v0.bt_I)
  r0 = P.append(r0,".f")
  v2 = r0
  r0,r1 = v0,v0
  r2 = v2
  r2 = P.toString(r2)
  r1 = P.getResourceAsStream(r1,r2)
  r0.a_InputStream = r1
  r0,r1 = v0,v0.a_InputStream
  r1 = P.read(r1)
  r0.cc_I = r1
  i.n_AB = P.array(0,bit.lshift(v0.cc_I,3))
  r0 = P.read(v0.a_InputStream,i.n_AB)
  v0.cd_I = 0
  r0 = v0
  r1 = r0
  r0.bt_I = bit.tobit(r1.bt_I + 1)
  ::L106::
  v2 = bit.tobit(v1 - bit.tobit(bit.tobit(v0.bt_I - 1) * 10))
  r0 = i.mb_I_AB_I(i.n_AB,bit.tobit(bit.tobit(v2 * 8) + 4))
  v3 = r0
  if P.compare(P.long(bit.band(P.long(v0.c_J),P.long(bit.lshift(P.long(1),v1)))),0) == 0 then goto L984 end
  if v0.cd_I == 0 then goto L169 end
  r0 = P.skip(v0.a_InputStream,v0.cd_I)
  v0.cd_I = 0
  ::L169::
  v4 = P.array(0,v3)
  r0 = P.read(v0.a_InputStream,v4)
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  r1 = r0
  v5 = r1
  a.ma_V_AB_I(r0,v4,0)
  if v1 ~= 28 then goto L213 end
  if v0.ag_Z == 0 then goto L235 end
  ::L213::
  if v1 ~= 24 then goto L226 end
  if v0.ai_Z == 0 then goto L235 end
  ::L226::
  a.ma_V_I_I_I_I(v5,0,0,-1,-1)
  ::L235::
  v6 = -1
  v7 = -1
  r0 = v1
  if r0 == 0 then goto L442 end
  if r0 == 1 then goto L456 end
  if r0 == 2 then goto L565 end
  if r0 == 3 then goto L647 end
  if r0 == 4 then goto L709 end
  if r0 == 5 then goto L640 end
  if r0 == 6 then goto L617 end
  if r0 == 7 then goto L726 end
  if r0 == 8 then goto L661 end
  if r0 == 9 then goto L799 end
  if r0 == 10 then goto L770 end
  if r0 == 11 then goto L926 end
  if r0 == 12 then goto L938 end
  if r0 == 13 then goto L920 end
  if r0 == 14 then goto L765 end
  if r0 == 15 then goto L806 end
  if r0 == 16 then goto L470 end
  if r0 == 17 then goto L806 end
  if r0 == 18 then goto L470 end
  if r0 == 19 then goto L933 end
  if r0 == 20 then goto L704 end
  if r0 == 21 then goto L709 end
  if r0 == 22 then goto L697 end
  if r0 == 23 then goto L490 end
  if r0 == 24 then goto L667 end
  if r0 == 25 then goto L635 end
  if r0 == 26 then goto L627 end
  if r0 == 27 then goto L622 end
  if r0 == 28 then goto L537 end
  if r0 == 29 then goto L560 end
  if r0 == 30 then goto L530 end
  if r0 == 31 then goto L525 end
  if r0 == 32 then goto L483 end
  if r0 == 33 then goto L518 end
  if r0 == 34 then goto L511 end
  if r0 == 35 then goto L504 end
  if r0 == 36 then goto L449 end
  if r0 == 37 then goto L497 end
  if r0 == 38 then goto L463 end
  if r0 == 39 then goto L654 end
  if r0 == 40 then goto L477 end
  if r0 == 41 then goto L428 end
  if r0 == 42 then goto L435 end
  goto L942
  ::L428::
  v6 = 38
  goto L942
  ::L435::
  v6 = 39
  goto L942
  ::L442::
  v6 = 33
  goto L942
  ::L449::
  v6 = 35
  goto L942
  ::L456::
  v6 = 34
  goto L942
  ::L463::
  v6 = 36
  goto L942
  ::L470::
  v6 = 37
  goto L942
  ::L477::
  v6 = 2
  goto L942
  ::L483::
  v6 = 32
  goto L942
  ::L490::
  v6 = 30
  goto L942
  ::L497::
  v6 = 29
  goto L942
  ::L504::
  v6 = 28
  goto L942
  ::L511::
  v6 = 27
  goto L942
  ::L518::
  v6 = 22
  goto L942
  ::L525::
  r0 = 29
  goto L940
  ::L530::
  v6 = 15
  goto L942
  ::L537::
  if v0.ah_Z == 0 then goto L553 end
  a.ma_V_I_I_I_I(v5,1,0,-1,-1)
  ::L553::
  v6 = 45
  goto L942
  ::L560::
  r0 = 26
  goto L940
  ::L565::
  if v0.ag_Z == 0 then goto L585 end
  i.a_AAImage[24] = v5.a_AAImage[0]
  ::L585::
  if v0.ah_Z == 0 then goto L942 end
  a.ma_V_I_I_I_I(v5,1,0,-1,-1)
  i.a_AAImage[25] = v5.a_AAImage[1]
  goto L942
  ::L617::
  r0 = 21
  goto L940
  ::L622::
  r0 = 19
  goto L940
  ::L627::
  i.d_La = v5
  goto L942
  ::L635::
  r0 = 17
  goto L940
  ::L640::
  v6 = 58
  goto L942
  ::L647::
  v6 = 7
  goto L942
  ::L654::
  v6 = 6
  goto L942
  ::L661::
  v6 = 5
  goto L942
  ::L667::
  i.a_AAImage[15] = nil
  a.ma_V_I_I_I_I(v5,1,0,-1,-1)
  v6 = 57
  i.a_AAImage[14] = nil
  goto L942
  ::L697::
  v6 = 8
  goto L942
  ::L704::
  r0 = 13
  goto L940
  ::L709::
  if v0.worldId ~= 2 then goto L720 end
  goto L942
  ::L720::
  v6 = 3
  goto L942
  ::L726::
  if v0.worldId ~= 2 then goto L758 end
  v5.a_AAImage = nil
  a.ma_V_I_I_I_I(v5,1,0,-1,-1)
  v5.b_I = 1
  ::L758::
  v6 = 20
  goto L942
  ::L765::
  r0 = 6
  goto L940
  ::L770::
  r0,r1,r2 = i.a_ALg,4,P.newg()
  r3 = r2
  r4,r5,r6,r7 = v5,0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  g.ma_V_I(i.a_ALg[4],0)
  goto L942
  ::L799::
  v6 = 12
  goto L942
  ::L806::
  if bit.band(v0.bu_I,2) == 0 then goto L850 end
  if v0.worldId ~= 2 then goto L847 end
  v5.a_AAImage = nil
  a.ma_V_I_I_I_I(v5,2,0,-1,-1)
  v5.b_I = 2
  ::L847::
  v6 = 4
  ::L850::
  if bit.band(v0.bu_I,1) == 0 then goto L942 end
  r0,r1,r2 = i.a_ALa,21,P.newa()
  r3 = r2
  a.init(r3)
  r0[r1] = r2
  a.ma_V_AB_I(i.a_ALa[21],v4,0)
  a.ma_V_I_I_I_I(i.a_ALa[21],1,0,-1,-1)
  i.a_ALa[21].b_I = 1
  i.a_ALa[21].g_AB = nil
  goto L942
  ::L920::
  v6 = 1
  goto L942
  ::L926::
  v6 = 11
  goto L942
  ::L933::
  r0 = 7
  goto L940
  ::L938::
  r0 = 10
  ::L940::
  v7 = r0
  ::L942::
  if v6 == -1 then goto L956 end
  i.a_ALa[v6] = v5
  ::L956::
  if v7 == -1 then goto L975 end
  i.a_AAImage[v7] = v5.a_AAImage[0]
  ::L975::
  v5.g_AB = nil
  goto L996
  ::L984::
  r0 = v0
  r1 = r0
  r0.cd_I = bit.tobit(r1.cd_I + v3)
  do return end
  ::L996::
  do return end
end

-- i.java  2719   h(I)V
function i.mh_V_I(v0,v1)
  local v2,v3,v4,r0,r1,r2,r3,r4,r5,r6,r7
  if v1 ~= 0 then goto L52 end
  r0,r1 = v0,v0
  r2 = "/b0.f"
  r1 = P.getResourceAsStream(r1,r2)
  r0.a_InputStream = r1
  r0,r1 = v0,v0.a_InputStream
  r1 = P.read(r1)
  r0.cc_I = r1
  i.n_AB = P.array(0,bit.tobit(v0.cc_I * 8))
  r0 = P.read(v0.a_InputStream,i.n_AB)
  ::L52::
  r0 = i.mb_I_AB_I(i.n_AB,bit.tobit(bit.tobit(v1 * 8) + 4))
  r1 = r0
  v2 = r1
  v3 = P.array(0,r0)
  r0 = P.read(v0.a_InputStream,v3)
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  r1 = r0
  v4 = r1
  a.ma_V_AB_I(r0,v3,0)
  a.ma_V_I_I_I_I(v4,0,0,-1,-1)
  v4.g_AB = nil
  r0 = v1
  if r0 == 0 then goto L136 end
  if r0 == 1 then goto L156 end
  goto L164
  ::L136::
  r0,r1,r2 = i.a_ALg,5,P.newg()
  r3 = r2
  r4,r5,r6,r7 = v4,0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  goto L166
  ::L156::
  i.a_ALa[40] = v4
  ::L164::
  do return end
  ::L166::
  do return end
end

-- i.java  2747   i(I)V
function i.mi_V_I(v0,v1)
  local v2,v3,v4,r0,r1,r2,r3,r4,r5,r6,r7
  if v1 ~= 0 then goto L52 end
  r0,r1 = v0,v0
  r2 = "/mm0.f"
  r1 = P.getResourceAsStream(r1,r2)
  r0.a_InputStream = r1
  r0,r1 = v0,v0.a_InputStream
  r1 = P.read(r1)
  r0.cc_I = r1
  i.n_AB = P.array(0,bit.tobit(v0.cc_I * 8))
  r0 = P.read(v0.a_InputStream,i.n_AB)
  ::L52::
  r0 = i.mb_I_AB_I(i.n_AB,bit.tobit(bit.tobit(v1 * 8) + 4))
  r1 = r0
  v2 = r1
  v3 = P.array(0,r0)
  r0 = P.read(v0.a_InputStream,v3)
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  r1 = r0
  v4 = r1
  a.ma_V_AB_I(r0,v3,0)
  a.ma_V_I_I_I_I(v4,0,0,-1,-1)
  v4.g_AB = nil
  r0 = v1
  if r0 == 0 then goto L181 end
  if r0 == 1 then goto L152 end
  if r0 == 2 then goto L136 end
  goto L207
  ::L136::
  i.a_AAImage[27] = v4.a_AAImage[0]
  goto L209
  ::L152::
  r0,r1,r2 = i.a_ALg,2,P.newg()
  r3 = r2
  r4,r5,r6,r7 = v4,0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  g.ma_V_I(i.a_ALg[2],0)
  goto L209
  ::L181::
  r0,r1,r2 = i.a_ALg,1,P.newg()
  r3 = r2
  r4,r5,r6,r7 = v4,0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  g.ma_V_I(i.a_ALg[1],2)
  ::L207::
  do return end
  ::L209::
  do return end
end
end
