return function(P)
local a,c,i=P.a,P.c,P.i

-- i.java  2186   x()V
function i.mx_V(v0)
  local r0,r1
  r0 = v0
  r1 = r0
  r0.bq_I = bit.tobit(r1.bq_I - 1)
  if v0.bq_I >= 0 then goto L34 end
  v0.bq_I = bit.tobit(bit.arshift(i.a_AAS[v0.bo_I].n,1) - 1)
  ::L34::
  do return end
end

-- i.java  2193   y()V
function i.my_V(v0)
  v0.bq_I = math.fmod(bit.tobit(v0.bq_I + 1),bit.arshift(i.a_AAS[v0.bo_I].n,1))
  do return end
end

-- i.java  2197   z()V
function i.mz_V(v0)
  local v1,v2
  v0.J_Z = 0
  if i.a_ALc == nil then goto L43 end
  v1 = i.a_ALc.n
  v2 = 0
  ::L18::
  if v2 >= v1 then goto L43 end
  i.ma_V_Lc(i.a_ALc[v2])
  i.a_ALc[v2] = nil
  v2 = v2 + 1
  goto L18
  ::L43::
  i.a_ALc = nil
  i.ma_V_La_Z(i.a_ALa[42],1)
  i.ma_V_La_Z(i.a_ALa[43],1)
  do return end
end

-- i.java  2214   a(Lc;)V
function i.ma_V_Lc(v0)
  local v1
  if v0 ~= nil then goto L5 end
  do return end
  ::L5::
  if c.a_ALa == nil then goto L42 end
  v1 = 0
  ::L13::
  if v1 >= c.a_ALa.n then goto L42 end
  i.ma_V_La_Z(c.a_ALa[v1],1)
  c.a_ALa[v1] = nil
  v1 = v1 + 1
  goto L13
  ::L42::
  if v0.a_AAB == nil then goto L81 end
  v1 = 0
  ::L51::
  if v1 >= v0.a_AAB.n then goto L73 end
  v0.a_AAB[v1] = nil
  v1 = v1 + 1
  goto L51
  ::L73::
  v0.a_AAB = nil
  ::L81::
  v0.a_AB = nil
  do return end
end

-- i.java  2235   a(La;Z)V
function i.ma_V_La_Z(v0,v1)
  if v0 ~= nil then goto L5 end
  do return end
  ::L5::
  a.ma_V_Z(v0,v1)
  do return end
end

-- i.java  2241   A()V
function i.releaseAssets(v0)
  local v1,v2,v3
  v0.I_Z = 0
  v0.m_Z = 1
  v0.C_Z = 0
  v0.dk_I = 0
  v0.e_String = nil
  i.m_AB = nil
  i.l_AB = nil
  v0.X_I = 0
  v0.Y_I = 0
  i.d_AB = nil
  i.e_AB = nil
  v0.a_InputStream = nil
  i.n_AB = nil
  i.g_Image = nil
  i.c_Graphics = nil
  i.b_Graphics = nil
  i.d_Image = nil
  i.p_AB = nil
  i.k_AB = nil
  if i.a_ALc == nil then goto L122 end
  v1 = i.a_ALc.n
  v2 = 0
  ::L97::
  if v2 >= v1 then goto L122 end
  i.ma_V_Lc(i.a_ALc[v2])
  i.a_ALc[v2] = nil
  v2 = v2 + 1
  goto L97
  ::L122::
  i.a_ALc = nil
  if v0.a_Lc == nil then goto L145 end
  i.ma_V_Lc(v0.a_Lc)
  v0.a_Lc = nil
  ::L145::
  if i.a_AAImage == nil then goto L207 end
  v1 = 0
  ::L153::
  if v1 >= 33 then goto L207 end
  if i.a_AAImage[v1] == nil then goto L201 end
  v2 = i.a_AAImage[v1].n
  v3 = 0
  ::L176::
  if v3 >= v2 then goto L195 end
  i.a_AAImage[v1][v3] = nil
  v3 = v3 + 1
  goto L176
  ::L195::
  i.a_AAImage[v1] = nil
  ::L201::
  v1 = v1 + 1
  goto L153
  ::L207::
  i.ma_V_La_Z(i.d_La,1)
  if i.a_ALa == nil then goto L274 end
  v1 = 0
  ::L225::
  if v1 >= 61 then goto L274 end
  if v1 == 41 then goto L268 end
  if v1 == 0 then goto L268 end
  if v1 == 9 then goto L268 end
  if v1 == 18 then goto L268 end
  i.ma_V_La_Z(i.a_ALa[v1],1)
  i.a_ALa[v1] = nil
  ::L268::
  v1 = v1 + 1
  goto L225
  ::L274::
  if i.a_ALg == nil then goto L329 end
  v1 = 0
  ::L282::
  if v1 >= 6 then goto L329 end
  if i.a_ALg[v1] == nil then goto L323 end
  i.ma_V_La_Z(i.a_ALg[v1].a_La,1)
  i.a_ALg[v1].a_La = nil
  i.a_ALg[v1] = nil
  ::L323::
  v1 = v1 + 1
  goto L282
  ::L329::
  i.params = nil
  i.layer = nil
  i.offsets = nil
  i.tiles = nil
  i.dirty = nil
  i.c_AAI = nil
  i.d_AAI = nil
  i.d_AAB = nil
  i.e_AAB = nil
  i.o_AB = nil
  v0.c_J = 0
  v0.bu_I = 0
  v0.ay_I = -1
  v0.aA_I = -1
  v0.aC_I = -1
  v0.aD_I = -1
  i.b_La = nil
  v0.bK_I = -1
  v0.d_String = nil
  v0.x_B = 3
  i.water = nil
  i.f_AAI = nil
  i.a_AJ = nil
  i.c_AJ = nil
  i.b_AJ = nil
  i.d_AJ = nil
  v0.am_Z = 0
  v0.ds_I = -1
  v0.dt_I = 0
  v0.du_I = 0
  v0.v_B = 0
  v0.dx_I = 0
  v0.dy_I = 0
  v0.dz_I = 0
  v0.w_B = 0
  v0.dA_I = 0
  v0.dB_I = -1
  v0.j_Z = 0
  i.e_AB = nil
  i.mak_V()
  do return end
end

-- i.java  2354   B()V
function i.mB_V(v0)
  v0.m_Z = 1
  do return end
end

-- i.java  2358   e(I)V
function i.me_V_I(v0,v1)
  local v2,v3,v4,r0,r1,r2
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
  r0 = v1
  if r0 == 0 then goto L80 end
  if r0 == 1 then goto L101 end
  if r0 == 2 then goto L124 end
  if r0 == 3 then goto L140 end
  goto L153
  ::L80::
  if P.compare(P.long(bit.band(P.long(v0.d_J),1)),0) == 0 then goto L153 end
  r0,r1,r2 = i.a_ALa,60,v4
  goto L152
  ::L101::
  if P.compare(P.long(bit.band(P.long(v0.d_J),2)),0) == 0 then goto L153 end
  r0,r1,r2 = i.a_ALa,16,v4
  goto L152
  ::L124::
  i.a_AAImage[0] = nil
  r0,r1,r2 = i.a_ALa,42,v4
  goto L152
  ::L140::
  r0,r1,r2 = i.a_AAImage,8,v4.a_AAImage[0]
  ::L152::
  r0[r1] = r2
  ::L153::
  v4.g_AB = nil
  do return end
end

-- i.java  2408   f(I)V
function i.mf_V_I(v0,v1)
  local v2,v3,v4,r0,r1,r2
  if v1 ~= 0 then goto L66 end
  v0.a_InputStream = nil
  r0,r1 = v0,v0
  r2 = "/cm.f"
  r1 = P.getResourceAsStream(r1,r2)
  r0.a_InputStream = r1
  r0,r1 = v0,v0.a_InputStream
  r1 = P.read(r1)
  r0.cc_I = r1
  i.n_AB = P.array(0,bit.lshift(v0.cc_I,3))
  r0 = P.read(v0.a_InputStream,i.n_AB)
  ::L66::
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
  r0 = v1
  if r0 == 0 then goto L295 end
  if r0 == 1 then goto L204 end
  if r0 == 2 then goto L185 end
  if r0 == 3 then goto L280 end
  if r0 == 4 then goto L303 end
  if r0 == 5 then goto L177 end
  if r0 == 6 then goto L160 end
  goto L315
  ::L160::
  i.a_ALa[43] = v4
  r0,r1,r2 = i.a_AAImage,20,nil
  goto L314
  ::L177::
  r0,r1 = i.a_AAImage,18
  goto L307
  ::L185::
  a.ma_V_I_I_I_I(v4,1,0,0,-1)
  r0,r1,r2 = i.a_ALa,59,v4
  goto L314
  ::L204::
  r0 = v0.worldId
  if r0 == 1 then goto L236 end
  if r0 == 2 then goto L236 end
  goto L270
  ::L236::
  if v0.worldId == 0 then goto L270 end
  a.ma_V_I_I_I_I(v4,v0.worldId,0,-1,-1)
  a.ma_V_I(v4,0)
  v4.b_I = v0.worldId
  ::L270::
  r0,r1,r2 = i.a_ALa,56,v4
  goto L314
  ::L280::
  i.a_ALa[13] = v4
  i.mC_V(v0)
  goto L315
  ::L295::
  r0,r1 = i.a_AAImage,11
  goto L307
  ::L303::
  r0,r1 = i.a_AAImage,5
  ::L307::
  r2 = v4.a_AAImage[0]
  ::L314::
  r0[r1] = r2
  ::L315::
  v4.g_AB = nil
  do return end
end
end
