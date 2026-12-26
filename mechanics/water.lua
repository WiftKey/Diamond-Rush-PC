return function(P)
local i=P.i

-- i.java  15699   ck()V
function i.mck_V(v0)
  local v1
  if v0.j_Z ~= 0 then goto L8 end
  do return end
  ::L8::
  if i.f_AAI ~= nil then goto L29 end
  i.f_AAI = P.array(0,v0.mapWidth,v0.mapHeight)
  ::L29::
  v1 = 0
  ::L31::
  if v1 >= v0.mapWidth then goto L64 end
  P.arraycopy(i.water[v1],0,i.f_AAI[v1],0,v0.mapHeight)
  v1 = v1 + 1
  goto L31
  ::L64::
  if i.c_AJ ~= nil then goto L77 end
  i.c_AJ = P.array(0,15)
  ::L77::
  P.arraycopy(i.a_AJ,0,i.c_AJ,0,i.a_AJ.n)
  if i.d_AJ ~= nil then goto L105 end
  i.d_AJ = P.array(0,15)
  ::L105::
  P.arraycopy(i.b_AJ,0,i.d_AJ,0,i.b_AJ.n)
  v0.y_B = v0.x_B
  v0.dC_I = v0.ds_I
  v0.dD_I = v0.dt_I
  v0.dE_I = v0.du_I
  v0.z_B = v0.v_B
  v0.dF_I = v0.dx_I
  v0.dG_I = v0.dy_I
  v0.dH_I = v0.dz_I
  v0.A_B = v0.w_B
  v0.dI_I = v0.dA_I
  v0.dJ_I = v0.dB_I
  i.an_Z = v0.am_Z
  v0.dK_I = v0.dv_I
  v0.dL_I = v0.dw_I
  do return end
end

-- i.java  15736   cl()V
function i.mcl_V(v0)
  local v1
  v0.am_Z = i.an_Z
  v0.dv_I = v0.dK_I
  v0.dw_I = v0.dL_I
  v1 = 0
  ::L25::
  if v1 >= v0.mapWidth then goto L58 end
  P.arraycopy(i.f_AAI[v1],0,i.water[v1],0,v0.mapHeight)
  v1 = v1 + 1
  goto L25
  ::L58::
  P.arraycopy(i.c_AJ,0,i.a_AJ,0,i.a_AJ.n)
  P.arraycopy(i.d_AJ,0,i.b_AJ,0,i.b_AJ.n)
  v0.x_B = v0.y_B
  v0.ds_I = v0.dC_I
  v0.dt_I = v0.dD_I
  v0.du_I = v0.dE_I
  v0.v_B = v0.z_B
  v0.dx_I = v0.dF_I
  v0.dy_I = v0.dG_I
  v0.dz_I = v0.dH_I
  v0.w_B = v0.A_B
  v0.dA_I = v0.dI_I
  v0.dB_I = v0.dJ_I
  do return end
end

-- i.java  15760   cm()V
function i.mcm_V(v0)
  if v0.j_Z == 0 then goto L30 end
  i.mcn_V(v0)
  i.water = P.array(0,v0.mapWidth,v0.mapHeight)
  i.mbC_V(v0)
  ::L30::
  do return end
end

-- i.java  15768   cn()V
function i.mcn_V(v0)
  if v0.j_Z == 0 then goto L105 end
  i.a_AJ = P.array(0,15)
  i.c_AJ = P.array(0,15)
  i.b_AJ = P.array(0,15)
  i.d_AJ = P.array(0,15)
  v0.x_B = 3
  v0.am_Z = 1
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
  v0.dv_I = 0
  v0.dw_I = 0
  ::L105::
  do return end
end

-- i.java  15791   a(BBBB)B
function i.ma_B_B_B_B_B(v0,v1,v2,v3,v4)
  local v5,r0,r1
  r0 = 0
  ::L1::
  r1 = r0
  v5 = r1
  if r0 >= 15 then goto L30 end
  r0 = i.ma_I_B_B_B(v5,0,4)
  if r0 ~= 0 then goto L22 end
  goto L30
  ::L22::
  r0 = P.byte(bit.tobit(v5 + 1))
  goto L1
  ::L30::
  if v5 >= 15 then goto L103 end
  i.ma_V_B_B_B_B(v0,v5,1,0,4)
  i.ma_V_B_B_B_B(v0,v5,v4,4,2)
  i.ma_V_B_B_B_B(v0,v5,v1,6,7)
  i.ma_V_B_B_B_B(v0,v5,v1,27,7)
  i.ma_V_B_B_B_B(v0,v5,v2,13,7)
  i.ma_V_B_B_B_B(v0,v5,v3,20,7)
  do return v5 end
  ::L103::
  do return -1 end
end

-- i.java  15814   a(IBBB)I
function i.ma_I_I_B_B_B(v0,v1,v2,v3)
  local r0,r1
  r0 = bit.tobit(bit.rshift(v0,bit.tobit(bit.tobit(v1 * 9) + v2)))
  r1 = r0
  v0 = r1
  r0 = bit.band(r0,bit.bxor(bit.lshift(-1,v3),-1))
  r1 = r0
  v0 = r1
  do return r0 end
end

-- i.java  15819   a(IIBBBB)V
function i.ma_V_I_I_B_B_B_B(v0,v1,v2,v3,v4,v5,v6)
  local v7,v8,v9,v10,r0,r1
  r0 = i.water[v1][v2]
  r1 = r0
  v7 = r1
  r0 = i.ma_I_I_B_B_B(r0,v3,v5,v6)
  v8 = r0
  v9 = P.byte(bit.tobit(bit.tobit(v3 * 9) + v5))
  v8 = bit.lshift(v8,v9)
  v7 = bit.bxor(v7,v8)
  r0 = v4
  r1 = r0
  v10 = r1
  v10 = bit.lshift(r0,v9)
  v7 = bit.bor(v7,v10)
  i.water[v1][v2] = v7
  i.dirty[v1][v2] = P.byte(24)
  i.dirty[v1][bit.tobit(v2 + 1)] = P.byte(24)
  do return end
end

-- i.java  15832   a(IBB)I
function i.readFluid(v0,v1,v2)
  do return P.int(P.long(bit.band(P.long(P.long(bit.rshift(P.long(i.a_AJ[bit.tobit(v0 - 1)]),v1))),P.long(bit.bxor(P.long(P.long(bit.lshift(P.long(-1),v2))),-1))))) end
end

-- i.java  15836   a(IBBB)V
function i.writeFluid(v0,v1,v2,v3,v4)
  local v5,v6,v7,v8,v9,r0,r1
  r0 = i.readFluid(v1,v3,v4)
  v5 = r0
  v1 = v1 + -1
  v7 = i.a_AJ[v1]
  v5 = P.long(bit.lshift(P.long(v5),v3))
  v7 = P.long(bit.bxor(P.long(v7),v5))
  r0 = v2
  r1 = r0
  v9 = r1
  v9 = P.long(bit.lshift(P.long(r0),v3))
  v7 = P.long(bit.bor(P.long(v7),v9))
  i.a_AJ[v1] = v7
  do return end
end

-- i.java  15847   a(BBB)I
function i.ma_I_B_B_B(v0,v1,v2)
  local v3,r0,r1
  r0 = i.b_AJ[v0]
  r1 = r0
  v3 = r1
  r0 = P.long(bit.rshift(P.long(r0),v1))
  r1 = r0
  v3 = r1
  r0 = P.long(bit.band(P.long(r0),P.long(bit.bxor(P.long(P.long(bit.lshift(P.long(-1),v2))),-1))))
  r1 = r0
  v3 = r1
  do return P.int(r0) end
end

-- i.java  15852   a(BBBB)V
function i.ma_V_B_B_B_B(v0,v1,v2,v3,v4)
  local v5,v6,v7,v8,v9,r0,r1
  r0 = i.ma_I_B_B_B(v1,v3,v4)
  v5 = r0
  v7 = i.b_AJ[v1]
  v5 = P.long(bit.lshift(P.long(v5),v3))
  v7 = P.long(bit.bxor(P.long(v7),v5))
  r0 = v2
  r1 = r0
  v9 = r1
  v9 = bit.lshift(r0,v3)
  v7 = P.long(bit.bor(P.long(v7),v9))
  i.b_AJ[v1] = v7
  do return end
end

-- i.java  15862   b(II)B
function i.mb_B_I_I(v0,v1,v2)
  local v3,r0,r1,r2,r3
  r0 = 0
  ::L1::
  r1 = r0
  v3 = r1
  if r0 >= 15 then goto L41 end
  r0,r1,r2,r3 = v1,v3,13,7
  r1 = i.ma_I_B_B_B(r1,r2,r3)
  if r0 ~= r1 then goto L34 end
  r0,r1,r2,r3 = v2,v3,20,7
  r1 = i.ma_I_B_B_B(r1,r2,r3)
  if r0 ~= r1 then goto L34 end
  do return v3 end
  ::L34::
  r0 = P.byte(bit.tobit(v3 + 1))
  goto L1
  ::L41::
  do return -1 end
end

-- i.java  15879   a(IIB)B
function i.ma_B_I_I_B(v0,v1,v2,v3)
  local v4,r0,r1
  r0 = i.mb_B_I_I(v0,v1,v2)
  r1 = r0
  v4 = r1
  if r0 < 0 then goto L65 end
  i.ma_V_B_B_B_B(v0,v4,v3,0,4)
  r0 = v3
  if r0 == 1 then goto L53 end
  if r0 == 2 then goto L58 end
  if r0 == 3 then goto L48 end
  goto L62
  ::L48::
  r0 = 39
  goto L60
  ::L53::
  r0 = 38
  goto L60
  ::L58::
  r0 = 39
  ::L60::
  v4 = r0
  ::L62::
  do return v4 end
  ::L65::
  do return -1 end
end
end
