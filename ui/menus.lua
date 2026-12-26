return function(P)
local a,g,i=P.a,P.g,P.i

-- i.java  5290   aj()V
function i.maj_V(v0)
  local v1,v2,r0,r1,r2,r3,r4,r5
  if i.params[v0.bG_I][v0.bH_I] ~= 1 then goto L21 end
  r0 = 1
  goto L22
  ::L21::
  r0 = 0
  ::L22::
  v1 = r0
  r0 = i.a_ALa[5]
  r1 = r0
  v2 = r1
  r1,r2,r3,r4,r5 = v0.a_Graphics,v1,bit.arshift(i.tick,1),v2,v1
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),v0.bx_I,v0.by_I,0,0,0)
  do return end
end

-- i.java  5296   b(B)V
function i.mb_V_B(v0,v1)
  local v2,r0,r1
  v2 = i.a_ALg[4]
  if v1 ~= 23 then goto L33 end
  v2.a_I = v0.bx_I
  r0 = v2
  r1 = r0
  r0.e_I = bit.bor(r1.e_I,1)
  goto L55
  ::L33::
  v2.e_I = bit.band(v2.e_I,-2)
  v2.a_I = bit.tobit(v0.bx_I + 24)
  ::L55::
  v2.b_I = v0.by_I
  g.ma_V(v2)
  g.ma_V_Graphics(v2,v0.a_Graphics)
  do return end
end

-- i.java  5311   m(I)V
function i.mm_V_I(v0,v1)
  local r0,r1,r2,r3
  r0 = v1
  if r0 == 0 then goto L48 end
  if r0 == 1 then goto L55 end
  if r0 == 2 then goto L56 end
  if r0 == 3 then goto L68 end
  if r0 == 4 then goto L69 end
  if r0 == 5 then goto L70 end
  if r0 == 6 then goto L71 end
  if r0 == 7 then goto L120 end
  goto L142
  ::L48::
  i.mcL_V()
  do return end
  ::L55::
  do return end
  ::L56::
  i.a_ALa[41].e_I = 15
  do return end
  ::L68::
  do return end
  ::L69::
  do return end
  ::L70::
  do return end
  ::L71::
  if i.a_Image ~= nil then goto L87 end
  r0 = i.ma_Image_String_I("/spl.f",0)
  i.a_Image = r0
  ::L87::
  if i.b_Image ~= nil then goto L103 end
  r0 = i.ma_Image_String_I("/spl.f",1)
  i.b_Image = r0
  ::L103::
  if i.c_Image ~= nil then goto L142 end
  r0 = i.ma_Image_String_I("/spl.f",2)
  i.c_Image = r0
  do return end
  ::L120::
  if i.a_ALa[18] ~= nil then goto L142 end
  r0,r1,r2,r3 = i.a_ALa,18,"/ui.f",3
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L142::
  do return end
end

-- i.java  5349   ak()V
function i.mak_V()
  i.a_Image = nil
  i.b_Image = nil
  i.c_Image = nil
  i.g_Image = nil
  i.f_Image = nil
  i.c_Graphics = nil
  do return end
end

-- i.java  5359   al()V
function i.mal_V(v0)
  local v1,v2,r0
  v0.cX_I = bit.arshift(i.a_AAS[v0.bo_I].n,1)
  v0.cY_I = 0
  v1 = 0
  ::L22::
  if v1 >= v0.cX_I then goto L93 end
  r0 = i.ma_I_La_String_I(i.a_ALa[41],i.a_AString[i.a_AAS[v0.bo_I][bit.tobit(bit.tobit(v1 * 2) + 1)]],0)
  v2 = r0
  if v2 <= v0.cY_I then goto L87 end
  v0.cY_I = v2
  ::L87::
  v1 = v1 + 1
  goto L22
  ::L93::
  v0.db_I = 0
  v0.cW_I = 0
  do return end
end

-- i.java  5374   e(II)V
function i.me_V_I_I(v0,v1,v2)
  local v3
  if i.state ~= 4 then goto L54 end
  i.mb_V_Graphics_Z(v0,v0.a_Graphics,0)
  v3 = bit.tobit(v1 - 1)
  ::L20::
  if v3 >= bit.tobit(v2 - 2) then goto L54 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[18],v0.a_Graphics,4,math.fmod(v3,2),v3,0,0,0)
  v3 = v3 + 1
  goto L20
  ::L54::
  if i.state ~= 2 then goto L90 end
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,bit.tobit(v1 - 1),240,bit.tobit(bit.tobit(v2 - 2) - bit.tobit(v1 - 1)))
  ::L90::
  P.setColor(v0.a_Graphics,16777215)
  P.drawLine(v0.a_Graphics,0,bit.tobit(bit.tobit(v1 - 1) - 1),240,bit.tobit(bit.tobit(v1 - 1) - 1))
  P.drawLine(v0.a_Graphics,0,bit.tobit(v2 - 1),240,bit.tobit(v2 - 1))
  P.setColor(v0.a_Graphics,0)
  P.drawLine(v0.a_Graphics,0,bit.tobit(bit.tobit(v1 - 1) - 2),240,bit.tobit(bit.tobit(v1 - 1) - 2))
  P.drawLine(v0.a_Graphics,0,bit.tobit(v2 - 2),240,bit.tobit(v2 - 2))
  do return end
end

-- i.java  5396   am()V
function i.mam_V(v0)
  local r0,r1
  v0.X_Z = 0
  r0 = v0
  r1 = i.ma_Z()
  r0.W_Z = r1
  do return end
end
end
