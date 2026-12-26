return function(P)
local f,h,i=P.f,P.h,P.i

-- i.java  1365   l()V
function i.ml_V(v0)
  local v1,r0,r1,r2
  if v0.e_I ~= 3 then goto L25 end
  r0,r1 = v0,{}
  r2 = r1
  P.initStringBuffer(r2)
  r2 = i.a_AString[82]
  goto L88
  ::L25::
  r0 = i.mb_Z_I(v0.e_I)
  r1 = r0
  v1 = r1
  if r0 == 0 then goto L54 end
  r0,r1 = v0,{}
  r2 = r1
  P.initStringBuffer(r2)
  r2 = i.a_AString[82]
  goto L88
  ::L54::
  r0,r1 = v0,{}
  r2 = r1
  P.initStringBuffer(r2)
  r2 = f.b_AI[v0.e_I]
  r1 = P.append(r1,r2)
  r2 = ""
  r1 = P.append(r1,r2)
  r2 = i.a_AString[114]
  r2 = P.toLowerCase(r2)
  ::L88::
  r1 = P.append(r1,r2)
  r2 = ""
  r1 = P.append(r1,r2)
  r2 = i.a_AString[79]
  r1 = P.append(r1,r2)
  r1 = P.toString(r1)
  r0.b_String = r1
  r0 = v0.e_I
  if r0 == 0 then goto L148 end
  if r0 == 1 then goto L157 end
  if r0 == 2 then goto L166 end
  if r0 == 3 then goto L175 end
  goto L185
  ::L148::
  r0,r1,r2 = v0,i.a_AString,28
  goto L181
  ::L157::
  r0,r1,r2 = v0,i.a_AString,29
  goto L181
  ::L166::
  r0,r1,r2 = v0,i.a_AString,30
  goto L181
  ::L175::
  r0,r1,r2 = v0,i.a_AString,31
  ::L181::
  r0.c_String = r1[r2]
  ::L185::
  do return end
end

-- i.java  1414   b(I)Z
function i.mb_Z_I(v0)
  local v1,r0,r1
  if v0 == 0 then goto L9 end
  if v0 ~= 3 then goto L11 end
  ::L9::
  do return 1 end
  ::L11::
  r0 = i.ma_I_AB_I(i.i_AB,6)
  r1 = r0
  v1 = r1
  if r0 < f.b_AI[v0] then goto L31 end
  do return 1 end
  ::L31::
  do return 0 end
end

-- i.java  1418   m()V
function i.mm_V(v0)
  local v1,r0,r1,r2,r3
  if v0.J_I > 0 then goto L14 end
  if v0.K_I <= 0 then goto L224 end
  ::L14::
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  v1 = r0
  if v0.J_I <= 0 then goto L140 end
  r0 = P.append(v1,i.a_AString[92])
  r0 = P.append(r0,"\n")
  r0 = v0.J_I
  if r0 == 1 then goto L76 end
  if r0 == 2 then goto L98 end
  goto L131
  ::L76::
  r0 = P.append(v1,i.a_AString[29])
  r0,r1 = i.i_AB,2
  r2,r3 = r0,r1
  r2,r3 = r2[r3],8
  goto L128
  ::L98::
  r0 = P.append(v1,i.a_AString[30])
  r0,r1 = i.i_AB,2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],8)))
  r0,r1 = i.i_AB,2
  r2,r3 = r0,r1
  r2,r3 = r2[r3],16
  ::L128::
  r0[r1] = P.byte(P.byte(bit.bor(r2,r3)))
  ::L131::
  i.writeProfile(v0)
  v0.J_I = 0
  ::L140::
  if v0.K_I <= 0 then goto L200 end
  r0 = P.length(v1)
  if r0 <= 0 then goto L162 end
  r0 = P.append(v1,"\n\n")
  ::L162::
  r0 = P.append(v1,i.a_AString[99])
  r0 = P.append(r0,"\n")
  r0 = P.append(r0,i.a_AString[bit.tobit(bit.tobit(85 + v0.K_I) - 1)])
  v0.K_I = 0
  ::L200::
  r0 = P.length(v1)
  if r0 <= 0 then goto L224 end
  r0,r1 = v0,v1
  r1 = P.toString(r1)
  i.ma_V_String_I_I_I_I_I(r0,r1,-1,-1,5000,4273165,0)
  ::L224::
  do return end
end

-- i.java  1470   n()V
function i.mn_V(v0)
  local v1,v2,r0,r1
  if v0.t_Z ~= 0 then goto L23 end
  v0.h_I = v0.f_I
  v0.i_I = v0.g_I
  ::L23::
  if v0.d_Z == 0 then goto L146 end
  i.keyMask = 0
  v1 = bit.tobit(v0.k_I - v0.f_I)
  v2 = bit.tobit(v0.l_I - v0.g_I)
  r0 = v0
  r1 = r0
  r0.f_I = bit.tobit(r1.f_I + P.div(v1,bit.tobit(8 - v0.a_B)))
  r0 = v0
  r1 = r0
  r0.g_I = bit.tobit(r1.g_I + P.div(v2,bit.tobit(8 - v0.a_B)))
  r0 = v0
  r1 = r0
  r0.a_B = P.byte(bit.tobit(r1.a_B + 1))
  if v0.a_B ~= 8 then goto L508 end
  v0.f_I = v0.k_I
  v0.g_I = v0.l_I
  v0.d_Z = 0
  v0.a_B = 0
  v0.e_Z = 1
  i.ml_V(v0)
  do return end
  ::L146::
  r0 = v0.j_I
  if r0 == -1 then goto L176 end
  if r0 == 4 then goto L179 end
  goto L444
  ::L176::
  goto L503
  ::L179::
  r0 = v0.e_I
  if r0 == 0 then goto L212 end
  if r0 == 1 then goto L262 end
  if r0 == 2 then goto L349 end
  if r0 == 3 then goto L436 end
  goto L441
  ::L212::
  v0.F_Z = 1
  v0.G_Z = 1
  h.me_V(v0.a_Lh)
  v0.worldId = 0
  v0.j_Z = 0
  i.state = 15
  r0 = i.mb_I_I(v0,v0.worldId)
  i.eb_I = r0
  i.mct_V(v0)
  goto L503
  ::L262::
  r0 = i.mb_Z_I(v0.e_I)
  if r0 == 0 then goto L441 end
  v0.F_Z = 1
  v0.G_Z = 1
  h.me_V(v0.a_Lh)
  v0.worldId = 1
  v0.levelId = 0
  i.state = 15
  r0 = i.mb_I_I(v0,v0.worldId)
  i.eb_I = r0
  i.mct_V(v0)
  v0.n_Z = 1
  v0.j_Z = 0
  if i.i_AB[9] >= 1 then goto L441 end
  i.i_AB[9] = P.byte(1)
  goto L503
  ::L349::
  r0 = i.mb_Z_I(v0.e_I)
  if r0 == 0 then goto L441 end
  v0.F_Z = 1
  v0.G_Z = 1
  h.me_V(v0.a_Lh)
  v0.worldId = 2
  v0.levelId = 0
  v0.j_Z = 0
  i.state = 15
  r0 = i.mb_I_I(v0,v0.worldId)
  i.eb_I = r0
  i.mct_V(v0)
  v0.n_Z = 1
  if i.i_AB[9] >= 2 then goto L441 end
  i.i_AB[9] = P.byte(2)
  goto L503
  ::L436::
  i.state = 18
  ::L441::
  goto L503
  ::L444::
  r0 = f.a_AAB[v0.j_I][v0.e_I]
  r1 = r0
  v1 = r1
  if r0 == -1 then goto L503 end
  v0.e_I = v1
  v0.d_Z = 1
  v0.k_I = f.d_AI[bit.tobit(v0.e_I * 2)]
  v0.l_I = f.d_AI[bit.tobit(bit.tobit(v0.e_I * 2) + 1)]
  ::L503::
  v0.j_I = -1
  ::L508::
  do return end
end
end
