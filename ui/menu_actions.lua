return function(P)
local a,b,e,f,i=P.a,P.b,P.e,P.f,P.i

-- i.java  1199   c(I)V
function i.mc_V_I(v0,v1)
  local v2,v3,r0,r1,r2,r3
  r0 = v1
  if r0 == 0 then goto L60 end
  if r0 == 1 then goto L72 end
  if r0 == 2 then goto L84 end
  if r0 == 3 then goto L96 end
  if r0 == 4 then goto L112 end
  if r0 == 5 then goto L214 end
  if r0 == 6 then goto L282 end
  if r0 == 7 then goto L337 end
  if r0 == 8 then goto L360 end
  if r0 == 9 then goto L383 end
  if r0 == 10 then goto L496 end
  goto L774
  ::L60::
  if v0.J_Z == 0 then goto L774 end
  i.mz_V(v0)
  do return end
  ::L72::
  if v0.G_Z == 0 then goto L774 end
  i.mcs_V(v0)
  do return end
  ::L84::
  if v0.L_Z == 0 then goto L774 end
  i.mK_V(v0)
  do return end
  ::L96::
  if v0.K_Z == 0 then goto L774 end
  v0.K_Z = 0
  do return end
  ::L112::
  i.releaseAssets(v0)
  r0 = i.ma_AImage_String_I("/demoui.f",0)
  e.a_AImage = r0
  if i.a_ALa[10] ~= nil then goto L148 end
  r0,r1,r2,r3 = i.a_ALa,10,"/mmv.f",0
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L148::
  if i.a_ALa[46] ~= nil then goto L170 end
  r0,r1,r2,r3 = i.a_ALa,46,"/mmv.f",5
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L170::
  r0,r1,r2,r3 = v0,240,i.a_ALa[10],0
  r2 = i.mc_I_La_I(r2,r3)
  r0.o_I = bit.arshift(bit.tobit(r1 - r2),1)
  r0,r1,r2,r3 = v0,320,i.a_ALa[10],0
  r2 = i.mb_I_La_I(r2,r3)
  r0.p_I = bit.arshift(bit.tobit(bit.tobit(r1 - r2) - 48),1)
  do return end
  ::L214::
  if i.a_ALa[55] ~= nil then goto L259 end
  r0,r1,r2,r3 = i.a_ALa,55,"/mmv.f",4
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  r0,r1,r2 = v0,i.a_ALa[55],0
  r1 = i.ma_I_La_I(r1,r2)
  r0.m_I = r1
  i.b_La = i.a_ALa[55]
  ::L259::
  if i.a_ALa[18] ~= nil then goto L774 end
  r0,r1,r2,r3 = i.a_ALa,18,"/ui.f",3
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  do return end
  ::L282::
  if i.a_ALa[54] ~= nil then goto L304 end
  r0,r1,r2,r3 = i.a_ALa,54,"/mmv.f",1
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L304::
  r0,r1,r2 = v0,i.a_ALa[54],0
  r1 = i.mc_I_La_I(r1,r2)
  r0.v_I = bit.arshift(r1,1)
  r0,r1,r2 = v0,i.a_ALa[54],0
  r1 = i.mb_I_La_I(r1,r2)
  r0.w_I = bit.arshift(r1,1)
  do return end
  ::L337::
  if i.a_ALa[53] ~= nil then goto L774 end
  r0,r1,r2,r3 = i.a_ALa,53,"/mmv.f",2
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  do return end
  ::L360::
  if i.a_ALa[52] ~= nil then goto L774 end
  r0,r1,r2,r3 = i.a_ALa,52,"/mmv.f",3
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  do return end
  ::L383::
  r0 = {}
  r1 = r0
  r2 = "/"
  P.initStringBuffer(r1,r2)
  r0 = P.append(r0,0)
  r0 = P.append(r0,".f")
  r0 = P.toString(r0)
  r0 = i.ma_La_String_I_I(r0,3,0)
  v2 = r0
  i.a_AAImage[8] = v2.a_AAImage[0]
  r0 = i.ma_La_String_I_I("/cm.f",2,0)
  r1 = r0
  v2 = r1
  a.ma_V_I_I_I_I(r0,0,0,-1,-1)
  a.ma_V_I_I_I_I(v2,1,0,0,-1)
  i.a_ALa[59] = v2
  b.b_I = v2.a_AAImage[0].n
  v2.g_AB = nil
  if i.a_ALa[17] ~= nil then goto L493 end
  r0,r1,r2,r3 = i.a_ALa,17,"/ms.f",0
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L493::
  do return end
  ::L496::
  if i.a_ALa[9] ~= nil then goto L519 end
  r0,r1,r2,r3 = i.a_ALa,9,"/cm.f",7
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L519::
  r0,r1,r2 = v0,i.a_ALa[9],5
  r1 = i.ma_I_La_I(r1,r2)
  r0.y_I = r1
  v2 = i.i_AB[2]
  v3 = 0
  ::L541::
  if v3 >= 3 then goto L566 end
  if bit.band(v2,bit.lshift(1,v3)) == 0 then goto L560 end
  i.b_AZ[v3] = P.byte(1)
  ::L560::
  v3 = v3 + 1
  goto L541
  ::L566::
  v0.t_I = 10
  v0.u_I = 10
  r0 = i.i_AB[1]
  r1 = r0
  v2 = r1
  if bit.band(r0,1) == 0 then goto L598 end
  r0,r1,r2 = i.a_AZ,1,1
  goto L648
  ::L598::
  r0 = i.ma_I_AB_I(i.i_AB,6)
  r1 = r0
  v3 = r1
  if r0 < f.b_AI[1] then goto L643 end
  r0,r1 = i.i_AB,1
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],1)))
  i.writeProfile(v0)
  v0.q_I = 1
  v0.e_I = 1
  goto L649
  ::L643::
  r0,r1,r2 = i.a_AZ,1,0
  ::L648::
  r0[r1] = P.byte(r2)
  ::L649::
  if bit.band(v2,2) == 0 then goto L663 end
  r0,r1,r2 = i.a_AZ,2,1
  goto L713
  ::L663::
  r0 = i.ma_I_AB_I(i.i_AB,6)
  r1 = r0
  v3 = r1
  if r0 < f.b_AI[2] then goto L708 end
  r0,r1 = i.i_AB,1
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],2)))
  i.writeProfile(v0)
  v0.q_I = 2
  v0.e_I = 2
  goto L714
  ::L708::
  r0,r1,r2 = i.a_AZ,2,0
  ::L713::
  r0[r1] = P.byte(r2)
  ::L714::
  v0.f_I = f.d_AI[bit.lshift(v0.e_I,1)]
  v0.g_I = f.d_AI[bit.tobit(bit.lshift(v0.e_I,1) + 1)]
  v0.h_I = v0.f_I
  v0.i_I = v0.g_I
  i.ml_V(v0)
  v0.e_Z = 1
  v0.aw_Z = 1
  ::L774::
  do return end
end
end
