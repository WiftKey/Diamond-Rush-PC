return function(P)
local a,i=P.a,P.i

-- i.java  17188   cs()V
function i.mcs_V(v0)
  v0.G_Z = 0
  i.ma_V_La_Z(i.a_ALa[23],1)
  i.a_ALa[23] = nil
  i.ma_V_La_Z(i.a_ALa[24],1)
  i.a_ALa[24] = nil
  i.ma_V_La_Z(i.a_ALa[25],1)
  i.a_ALa[25] = nil
  i.ma_V_La_Z(i.a_ALa[26],1)
  i.a_ALa[26] = nil
  i.ma_V_La_Z(i.a_ALa[17],1)
  i.a_ALa[17] = nil
  v0.c_AI = nil
  i.g_Image = nil
  i.c_Graphics = nil
  do return end
end

-- i.java  17206   ct()V
function i.mct_V(v0)
  local r0,r1,r2
  i.resetClock(v0)
  v0.av_Z = 1
  v0.aw_Z = 1
  v0.ao_Z = 1
  i.state = 21
  v0.bs_I = 0
  v0.br_I = 14
  v0.dM_I = 100
  r0,r1,r2 = v0.levelId,v0,v0.worldId
  r1 = i.mb_I_I(r1,r2)
  if r0 <= r1 then goto L68 end
  r0,r1,r2 = v0,v0,v0.worldId
  r1 = i.mb_I_I(r1,r2)
  r0.levelId = r1
  ::L68::
  i.mcu_V(v0)
  do return end
end

-- i.java  17222   cu()V
function i.mcu_V(v0)
  i.a_AAJ = P.array(0,12,12)
  v0.c_AI = P.array(0,20)
  do return end
end

-- i.java  17227   a(JBB)I
function i.ma_I_J_B_B(v0,v2,v3)
  local v1,r0,r1
  r0 = P.long(bit.rshift(P.long(v0),v2))
  r1 = r0
  v0 = r1
  r0 = P.long(bit.band(P.long(r0),P.long(bit.bxor(P.long(P.long(bit.lshift(P.long(-1),v3))),-1))))
  r1 = r0
  v0 = r1
  do return P.int(r0) end
end

-- i.java  17232   a(IIIBB)V
function i.ma_V_I_I_I_B_B(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,v10,r0,r1
  r0 = i.a_AAJ[v1][v2]
  r1 = r0
  v6 = r1
  r0 = i.ma_I_J_B_B(r0,v4,v5)
  r1 = r0
  v8 = r1
  v8 = P.long(bit.lshift(P.long(r0),v4))
  v6 = P.long(bit.bxor(P.long(v6),v8))
  r0 = v3
  r1 = r0
  v10 = r1
  v10 = P.long(bit.lshift(P.long(r0),v4))
  v6 = P.long(bit.bor(P.long(v6),v10))
  i.a_AAJ[v1][v2] = v6
  do return end
end

-- i.java  17242   cv()V
function i.mcv_V(v0)
  local r0
  if v0.av_Z == 0 then goto L19 end
  r0 = P.blank(186,226)
  i.g_Image = r0
  ::L19::
  if v0.aw_Z == 0 then goto L44 end
  v0.aw_Z = 0
  v0.ax_Z = 1
  i.mcB_V(v0)
  i.mcA_V(v0)
  ::L44::
  if v0.ax_Z == 0 then goto L82 end
  P.drawImage(v0.a_Graphics,i.g_Image,27,56,0)
  i.mcC_V(v0)
  i.mcz_V(v0)
  i.mcw_V(v0)
  i.mcx_V(v0)
  ::L82::
  if v0.ax_Z == 0 then goto L116 end
  if v0.dX_I ~= v0.dZ_I then goto L116 end
  if v0.dY_I ~= v0.ea_I then goto L116 end
  v0.ax_Z = 0
  ::L116::
  do return end
end

-- i.java  17267   cw()V
function i.mcw_V(v0)
  local v1,v2,v3,r0,r1,r2,r3
  r0 = i.a_AAJ[v0.dX_I][v0.dY_I]
  r1 = r0
  v1 = r1
  r0 = i.ma_I_J_B_B(r0,6,5)
  r1 = r0
  v3 = r1
  if r0 >= v0.dM_I then goto L60 end
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,{}
  r3 = r2
  P.initStringBuffer(r3)
  r3 = i.a_StringBuffer
  r3 = P.toString(r3)
  r2 = P.append(r2,r3)
  r3 = v3
  goto L92
  ::L60::
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,{}
  r3 = r2
  P.initStringBuffer(r3)
  r3 = i.b_StringBuffer
  r3 = P.toString(r3)
  r2 = P.append(r2,r3)
  r3 = bit.tobit(v3 - v0.dM_I)
  ::L92::
  r3 = bit.tobit(r3 + 1)
  r2 = P.append(r2,r3)
  r2 = P.toString(r2)
  P.display.stageName=P.toString(r2):gsub("(%a)(%d)","%1 %2")
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,8,45,6)
  do return end
end

-- i.java  17288   cx()V
function i.mcx_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,r0,r1,r2
  if v0.dX_I ~= v0.dZ_I then goto L22 end
  if v0.dY_I == v0.ea_I then goto L23 end
  ::L22::
  do return end
  ::L23::
  r0 = i.a_AAJ[v0.dX_I][v0.dY_I]
  r1 = r0
  v1 = r1
  r0 = i.ma_I_J_B_B(r0,6,5)
  v3 = r0
  v4 = 0
  r0 = i.mb_I_I_I(v0,v0.worldId,v3)
  v4 = r0
  r0 = i.mc_I_I_I(v0,v0.worldId,v3)
  v5 = r0
  if v4 <= v5 then goto L81 end
  v4 = v5
  ::L81::
  r0,r1,r2 = i.c_StringBuffer,0,i.c_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = P.append(i.c_StringBuffer,v4)
  r0 = P.appendChar(i.c_StringBuffer,47)
  r0 = P.append(i.c_StringBuffer,v5)
  r0,r1 = i.a_ALa[41],i.c_StringBuffer
  r1 = P.toString(r1)
  a.ma_V_String(r0,r1)
  v7 = bit.tobit(bit.tobit(a.c_I + 6) + 14)
  v9 = bit.tobit(bit.tobit(37 + bit.tobit(v0.dX_I * 13)) + 6)
  v10 = bit.tobit(bit.tobit(73 + bit.tobit(v0.dY_I * 13)) + 6)
  v11 = bit.tobit(bit.tobit(v9 - bit.arshift(v7,1)) + 0)
  r0 = bit.tobit(bit.tobit(v10 - 17) + -31)
  r1 = r0
  v12 = r1
  if r0 > 63 then goto L236 end
  v12 = 63
  r0 = bit.tobit(v9 + 20)
  r1 = r0
  v11 = r1
  if bit.tobit(r0 + v7) < 200 then goto L236 end
  v11 = bit.tobit(bit.tobit(v9 - v7) + -20)
  ::L236::
  if v11 > 35 then goto L247 end
  v11 = 35
  ::L247::
  if bit.tobit(v11 + v7) < 200 then goto L263 end
  v11 = 150
  ::L263::
  i.ma_V_Graphics_I_I_I_I_I_I(v0.a_Graphics,v11,v12,v7,17,37042,0)
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.c_StringBuffer
  r2 = P.toString(r2)
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,bit.tobit(v11 + 2),bit.tobit(bit.tobit(v12 + 2) - 1),20)
  if i.a_ALa[17] == nil then goto L356 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,10,bit.tobit(bit.tobit(bit.tobit(v11 + v7) - 2) - 14),bit.tobit(bit.tobit(v12 + 2) - 1),0,0,0)
  ::L356::
  do return end
end

-- i.java  17331   cy()V
function i.mcy_V(v0)
  v0.en_I = 0
  v0.ek_I = 0
  v0.el_I = 0
  v0.as_Z = 0
  v0.ar_Z = 1
  v0.aq_Z = 0
  v0.em_I = 2
  v0.eo_I = 2
  v0.at_Z = 0
  do return end
end
end
