return function(P)
local a,c,g,h,i=P.a,P.c,P.g,P.h,P.i

-- i.java  1625   o()V
function i.mo_V(v0)
  local v1,v2,v3,r0,r1,r2,r3,r4,r5,r6,r7
  v1 = v0.bs_I
  if v0.B_Z == 0 then goto L15 end
  v1 = v1 + -5
  ::L15::
  r0 = v0
  r1 = r0
  r0.bs_I = bit.tobit(r1.bs_I + 1)
  r0 = v1
  if r0 == 0 then goto L84 end
  if r0 == 1 then goto L96 end
  if r0 == 2 then goto L108 end
  if r0 == 3 then goto L124 end
  if r0 == 4 then goto L145 end
  if r0 == 5 then goto L157 end
  if r0 == 6 then goto L169 end
  if r0 == 7 then goto L213 end
  if r0 == 8 then goto L218 end
  if r0 == 9 then goto L226 end
  if r0 == 10 then goto L231 end
  goto L304
  ::L84::
  if v0.M_Z == 0 then goto L95 end
  i.writeProfile(v0)
  ::L95::
  do return end
  ::L96::
  if v0.L_Z == 0 then goto L107 end
  i.mK_V(v0)
  ::L107::
  do return end
  ::L108::
  if v0.K_Z == 0 then goto L123 end
  v0.K_Z = 0
  ::L123::
  do return end
  ::L124::
  a.ma_V_I(i.a_ALa[41],1)
  a.ma_V_I(i.a_ALa[41],2)
  do return end
  ::L145::
  if v0.I_Z == 0 then goto L156 end
  i.releaseAssets(v0)
  ::L156::
  do return end
  ::L157::
  if v0.G_Z == 0 then goto L168 end
  i.mcs_V(v0)
  ::L168::
  do return end
  ::L169::
  r0 = i.mc_I()
  r1 = r0
  v2 = r1
  if r0 >= 1 then goto L183 end
  r0,r1 = v0,v2
  goto L199
  ::L183::
  if math.fmod(bit.tobit(v0.V_I + 9),9) >= 1 then goto L202 end
  r0,r1 = v0,1
  ::L199::
  r0.V_I = r1
  ::L202::
  i.mA_V_I(math.fmod(v0.V_I,9))
  do return end
  ::L213::
  i.mD_V(v0)
  do return end
  ::L218::
  i.mV_V()
  i.loadLevel(v0)
  do return end
  ::L226::
  i.initTiles(v0)
  do return end
  ::L231::
  r0 = {}
  r1 = r0
  r2 = "/"
  P.initStringBuffer(r1,r2)
  r0 = P.append(r0,v0.worldId)
  r0 = P.append(r0,".f")
  r0 = P.toString(r0)
  v2 = r0
  r0,r1 = v0,v0
  r2 = v2
  r1 = P.getResourceAsStream(r1,r2)
  r0.a_InputStream = r1
  r0,r1 = v0,v0.a_InputStream
  r1 = P.read(r1)
  r0.cc_I = r1
  i.n_AB = P.array(0,bit.lshift(v0.cc_I,3))
  r0 = P.read(v0.a_InputStream,i.n_AB)
  do return end
  ::L304::
  r0 = bit.tobit(bit.tobit(v1 - 10) - 1)
  r1 = r0
  v2 = r1
  if r0 >= 4 then goto L327 end
  i.me_V_I(v0,v2)
  v0.bt_I = 0
  do return end
  ::L327::
  v2 = v2 + -4
  if v2 < 0 then goto L346 end
  if v2 >= 43 then goto L346 end
  i.mg_V_I(v0,v2)
  do return end
  ::L346::
  v2 = v2 + -43
  if v2 < 0 then goto L386 end
  if v2 >= 8 then goto L386 end
  i.mf_V_I(v0,v2)
  if v2 ~= 7 then goto L385 end
  v0.a_InputStream = nil
  ::L385::
  do return end
  ::L386::
  v2 = v2 + -8
  if v2 < 0 then goto L492 end
  if v2 >= 16 then goto L492 end
  if v2 >= i.a_ALc.n then goto L433 end
  r0,r1,r2 = i.a_ALc,v2,P.newc()
  r3 = r2
  r4 = v0
  c.init_Li(r3,r4)
  r0[r1] = r2
  c.ma_V_I(i.a_ALc[v2],i.p_AB[v2])
  ::L433::
  if v2 ~= 15 then goto L491 end
  if i.a_ALc.n < 16 then goto L491 end
  v3 = 16
  ::L451::
  if v3 >= i.a_ALc.n then goto L491 end
  r0,r1,r2 = i.a_ALc,v3,P.newc()
  r3 = r2
  r4 = v0
  c.init_Li(r3,r4)
  r0[r1] = r2
  c.ma_V_I(i.a_ALc[v3],i.p_AB[v3])
  v3 = v3 + 1
  goto L451
  ::L491::
  do return end
  ::L492::
  v2 = v2 + -16
  if v2 < 0 then goto L760 end
  if v2 >= 3 then goto L760 end
  r0 = v0.i_B
  if r0 == 1 then goto L544 end
  if r0 == 3 then goto L567 end
  if r0 == 4 then goto L625 end
  if r0 == 5 then goto L690 end
  goto L759
  ::L544::
  i.mi_V_I(v0,v2)
  if v2 ~= 2 then goto L566 end
  v0.a_InputStream = nil
  ::L566::
  do return end
  ::L567::
  if v2 <= 0 then goto L572 end
  do return end
  ::L572::
  r0 = i.ma_La_String_I_I("/mmv.f",1,0)
  v3 = r0
  i.a_AAImage[31] = v3.a_AAImage[0]
  r0,r1,r2 = i.a_ALg,5,P.newg()
  r3 = r2
  r4,r5 = "/mm1.f",0
  r4 = i.ma_La_String_I(r4,r5)
  r5,r6,r7 = 0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  g.ma_V_I(i.a_ALg[5],0)
  do return end
  ::L625::
  if v2 < 2 then goto L631 end
  do return end
  ::L631::
  i.mh_V_I(v0,v2)
  r0 = i.ma_La_String_I_I("/mmv.f",3,0)
  v3 = r0
  i.a_AAImage[32] = v3.a_AAImage[0]
  r0,r1,r2,r3,r4 = i.a_ALa,20,"/gen0.f",7,0
  r2 = i.ma_La_String_I_I(r2,r3,r4)
  r0[r1] = r2
  if v2 ~= 1 then goto L689 end
  v0.a_InputStream = nil
  ::L689::
  do return end
  ::L690::
  r0 = i.ma_La_String_I_I("/mmv.f",2,0)
  v3 = r0
  i.a_AAImage[30] = v3.a_AAImage[0]
  r0,r1,r2,r3,r4 = i.a_ALa,20,"/gen0.f",7,0
  r2 = i.ma_La_String_I_I(r2,r3,r4)
  r0[r1] = r2
  r0,r1,r2 = i.a_ALg,5,P.newg()
  r3 = r2
  r4,r5 = "/b1.f",0
  r4 = i.ma_La_String_I(r4,r5)
  r5,r6,r7 = 0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  g.ma_V_I(i.a_ALg[5],10)
  do return end
  ::L759::
  do return end
  ::L760::
  v2 = v2 + -3
  r0 = v2
  if r0 == 0 then goto L812 end
  if r0 == 1 then goto L879 end
  if r0 == 2 then goto L930 end
  if r0 == 3 then goto L1008 end
  if r0 == 4 then goto L1015 end
  if r0 == 5 then goto L1037 end
  if r0 == 6 then goto L1102 end
  if r0 == 7 then goto L1119 end
  goto L1149
  ::L812::
  i.n_AB = nil
  r0 = v0
  if i.a_ALa[12] ~= nil then goto L868 end
  if i.a_AAImage[6] ~= nil then goto L868 end
  if i.a_ALa[58] ~= nil then goto L868 end
  if v0.i_B == 1 then goto L868 end
  if v0.i_B == 4 then goto L868 end
  if v0.i_B ~= 5 then goto L872 end
  ::L868::
  r1 = 1
  goto L873
  ::L872::
  r1 = 0
  ::L873::
  i.ma_V_Z(r0,r1)
  goto L1151
  ::L879::
  v0.c_J = 0
  v0.d_J = 0
  v0.bu_I = 0
  r0 = v0
  r1 = r0
  r0.V_I = bit.tobit(r1.V_I + 1)
  if v0.V_I >= 3 then goto L919 end
  r0 = v0.V_I
  goto L920
  ::L919::
  r0 = 3
  ::L920::
  i.mj_V_I(r0)
  i.writeProfile(v0)
  goto L1151
  ::L930::
  i.c_AAI = P.array(0,v0.mapWidth,v0.mapHeight)
  i.d_AAB = P.array(0,v0.mapWidth,v0.mapHeight)
  i.e_AAB = P.array(0,v0.mapWidth,v0.mapHeight)
  i.d_AAI = P.array(0,v0.mapWidth,v0.mapHeight)
  if i.m_AB == nil then goto L1149 end
  i.o_AB = P.array(0,i.m_AB.n)
  goto L1151
  ::L1008::
  i.mcm_V(v0)
  goto L1151
  ::L1015::
  v0.bl_I = 0
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.T_I = r3
  r0.S_I = r1
  i.storeCheckpoint(v0)
  goto L1151
  ::L1037::
  v0.bn_I = bit.tobit(i.tick + 60)
  r0,r1 = v0,{}
  r2 = r1
  r3 = i.a_AString[38]
  P.initStringBuffer(r2,r3)
  r2 = "\n"
  r1 = P.append(r1,r2)
  r2 = v0.gemsLeft
  r1 = P.append(r1,r2)
  r2 = ""
  r1 = P.append(r1,r2)
  r2 = i.a_AString[39]
  r1 = P.append(r1,r2)
  r1 = P.toString(r1)
  r0.d_String = r1
  i.mB_V(v0)
  goto L1151
  ::L1102::
  i.ma_V_La_Z(i.a_La,1)
  i.a_La = nil
  goto L1151
  ::L1119::
  v0.B_Z = 0
  i.f_AB = nil
  h.mb_V_I(v0.a_Lh,bit.tobit(16 + v0.worldId))
  i.state = 1
  ::L1149::
  do return end
  ::L1151::
  do return end
end
end
