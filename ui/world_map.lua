return function(P)
local a,b,f,i=P.a,P.b,P.f,P.i

-- i.java  3470   P()V
function i.mP_V(v0)
  local v1,v2,r0,r1
  P.display.sealFlash=nil
  if v0.aw_Z == 0 then goto L150 end
  i.ma_V_Graphics_Z_I_I(v0,v0.a_Graphics,0,v0.N_I,v0.O_I)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,11,bit.tobit(bit.tobit(120 + f.c_AI[6]) + v0.N_I),bit.tobit(bit.tobit(136 + f.c_AI[7]) + v0.O_I),0,0,0)
  v1 = 0
  v2 = 0
  ::L75::
  if v2 >= 3 then goto L150 end
  v1 = bit.tobit(52 + v2)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[v1],v0.a_Graphics,0,bit.tobit(bit.tobit(bit.tobit(f.c_AI[bit.lshift(v2,1)] + 120) - v0.v_I) + v0.N_I),bit.tobit(bit.tobit(bit.tobit(f.c_AI[bit.tobit(bit.lshift(v2,1) + 1)] + 136) - v0.w_I) + v0.O_I),0,0,0)
  v2 = v2 + 1
  goto L75
  ::L150::
  r0 = v0.L_I
  if r0 == 1 then goto L208 end
  if r0 == 2 then goto L308 end
  if r0 == 3 then goto L309 end
  if r0 == 4 then goto L310 end
  if r0 == 5 then goto L311 end
  if r0 == 6 then goto L312 end
  if r0 == 7 then goto L313 end
  if r0 == 8 then goto L314 end
  if r0 == 9 then goto L322 end
  if r0 == 10 then goto L322 end
  goto L477
  ::L208::
  if v0.aw_Z ~= 0 then goto L477 end
  P.setColor(v0.a_Graphics,v0.M_I)
  P.display.sealFlash=v0.a_Graphics.c
  v2 = 0
  ::L243::
  if v2 >= 3 then goto L477 end
  v1 = bit.tobit(52 + v2)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[v1],v0.a_Graphics,0,bit.tobit(bit.tobit(f.c_AI[bit.lshift(v2,1)] + 120) - v0.v_I),bit.tobit(bit.tobit(f.c_AI[bit.tobit(bit.lshift(v2,1) + 1)] + 136) - v0.w_I),0,0,0)
  v2 = v2 + 1
  goto L243
  ::L308::
  do return end
  ::L309::
  do return end
  ::L310::
  do return end
  ::L311::
  do return end
  ::L312::
  do return end
  ::L313::
  do return end
  ::L314::
  ::L322::
  -- Advance the original rain animation exactly once and project its 12 columns.
  do
  local d=P.display
  if not d.rain then d.rain=P.getGraphics(P.blank(288,288)) end
  love.graphics.setCanvas(d.rain.target.tex)
  love.graphics.setScissor()
  love.graphics.clear(0,0,0,0)
  b.ma_V_Graphics(d.rain)
  end
  ::L477::
  do return end
end

-- i.java  3522   Q()V
function i.mQ_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,r0,r1,r2
  P.display.sealFlash=nil
  -- Redraw the full emblem to erase the old pointer, including its shadow.
  P.setClip(v0.a_Graphics,0,0,240,320)
  i.ma_V_Graphics_Z(v0,v0.a_Graphics,0)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,11,bit.tobit(120 + f.c_AI[6]),bit.tobit(136 + f.c_AI[7]),0,0,0)
  i.ma_V(v0)
  i.mb_V(v0)
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.a_AString[27]
  r2 = P.toLowerCase(r2)
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,222,311,10)
  v0.aw_Z = 0
  ::L172::
  if v0.q_I == 0 then goto L438 end
  v0.e_Z = 0
  v0.aw_Z = 1
  v1 = 0
  ::L191::
  if v1 >= v0.q_I then goto L239 end
  r0 = i.mb_Z_I(v1)
  if r0 == 0 then goto L233 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[10],v0.a_Graphics,bit.tobit(v1 + 1),v0.o_I,v0.p_I,0,0,0)
  ::L233::
  v1 = v1 + 1
  goto L191
  ::L239::
  P.setClip(v0.a_Graphics,0,0,240,320)
  if v0.z_I >= v0.y_I then goto L330 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[9],v0.a_Graphics,5,v0.z_I,bit.tobit(bit.tobit(f.c_AI[bit.lshift(v0.q_I,1)] + 120) - 12),bit.tobit(f.c_AI[bit.tobit(bit.lshift(v0.q_I,1) + 1)] + 124),0,0,0)
  r0 = v0
  r1 = r0
  r0.z_I = bit.tobit(r1.z_I + 1)
  goto L486
  ::L330::
  if math.fmod(v0.n_I,v0.m_I) < bit.arshift(v0.m_I,1) then goto L388 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[10],v0.a_Graphics,bit.tobit(v0.q_I + 1),v0.o_I,v0.p_I,0,0,0)
  r0 = v0
  r1 = r0
  r0.r_I = bit.tobit(r1.r_I + 1)
  ::L388::
  if v0.r_I < 15 then goto L486 end
  i.a_AZ[v0.q_I] = P.byte(1)
  v0.r_I = 0
  v0.q_I = 0
  v0.z_I = 0
  i.ml_V(v0)
  v0.e_Z = 1
  v0.aw_Z = 0
  goto L486
  ::L438::
  v1 = 0
  ::L440::
  if v1 >= 3 then goto L486 end
  if i.a_AZ[v1] == 0 then goto L480 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[10],v0.a_Graphics,bit.tobit(v1 + 1),v0.o_I,v0.p_I,0,0,0)
  ::L480::
  v1 = v1 + 1
  goto L440
  ::L486::
  v2 = 0
  ::L488::
  if v2 >= 3 then goto L569 end
  if i.b_AZ[v2] == 0 then goto L563 end
  v1 = bit.tobit(52 + v2)
  if v0.s_I == v2 then goto L563 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[v1],v0.a_Graphics,0,bit.tobit(bit.tobit(f.c_AI[bit.lshift(v2,1)] + 120) - v0.v_I),bit.tobit(bit.tobit(f.c_AI[bit.tobit(bit.lshift(v2,1) + 1)] + 136) - v0.w_I),0,0,0)
  ::L563::
  v2 = v2 + 1
  goto L488
  ::L569::
  if v0.s_I == -1 then goto L642 end
  v0.aw_Z = 1
  r0 = i.mc_Z_I(v0,v0.s_I)
  if r0 == 0 then goto L641 end
  v0.s_I = -1
  if i.b_AZ[0] == 0 then goto L641 end
  if i.b_AZ[1] == 0 then goto L641 end
  if i.b_AZ[2] == 0 then goto L641 end
  i.resetClock(v0)
  v0.aw_Z = 1
  v0.g_Z = 1
  i.state = 29
  ::L641::
  do return end
  ::L642::
  v0.n_I = math.fmod(v0.n_I,v0.m_I)
  P.setClip(v0.a_Graphics,bit.tobit(v0.f_I + 120),bit.tobit(136 + v0.g_I),14,22)
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[55],v0.a_Graphics,0,v0.n_I,bit.tobit(120 + v0.f_I),bit.tobit(136 + v0.g_I),0,0,0)
  r0 = v0
  r1 = r0
  r0.n_I = bit.tobit(r1.n_I + 1)
  if v0.e_Z == 0 then goto L914 end
  v2 = i.a_ALa[41].e_I
  i.a_ALa[41].e_I = 1
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,v0.b_String)
  r0 = P.append(r0,"\n")
  r0 = P.append(r0,v0.c_String)
  r0 = P.toString(r0)
  r1 = r0
  v3 = r1
  r0 = i.ma_String_String_I(r0,220)
  v3 = r0
  a.ma_V_String(i.a_ALa[41],v3)
  v4 = bit.tobit(bit.arshift(bit.tobit(240 - a.c_I),1) - 3)
  v5 = bit.tobit(bit.tobit(250 - bit.arshift(a.d_I,1)) - 3)
  v6 = bit.tobit(a.c_I + 6)
  v7 = bit.tobit(a.d_I + 6)
  P.setClip(v0.a_Graphics,v4,v5,v6,v7)
  i.ma_V_Graphics_I_I_I_I_I_I(v0.a_Graphics,v4,v5,v6,v7,7096587,0)
  a.mb_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,v3,120,250,3)
  i.a_ALa[41].e_I = v2
  v0.e_Z = 0
  ::L914::
  do return end
end
end
