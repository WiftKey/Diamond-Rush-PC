return function(P)
local a,i=P.a,P.i

-- i.java  18446   cG()V
function i.mcG_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,r0,r1,r2,r3,r4
  if v0.c_I ~= v0.ep_I then goto L19 end
  if v0.aw_Z ~= 0 then goto L19 end
  do return end
  ::L19::
  if v0.c_I == v0.ep_I then goto L35 end
  v0.aw_Z = 1
  ::L35::
  P.setClip(v0.a_Graphics,0,0,240,320)
  if v0.aw_Z == 0 then goto L267 end
  i.ma_V_Graphics_Z(v0,v0.a_Graphics,1)
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,0,240,15)
  P.setColor(v0.a_Graphics,16777215)
  P.drawLine(v0.a_Graphics,0,15,240,15)
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[72],120,0,17)
  i.ma_V_Graphics_I_I_I_I_I_I(v0.a_Graphics,10,35,220,90,4273165,0)
  if v0.d_I == -1 then goto L195 end
  r0,r1,r2,r3 = i.a_ALa[41],v0.a_Graphics,v0.a_String,200
  r2 = i.ma_String_String_I(r2,r3)
  a.mb_V_Graphics_String_I_I_I(r0,r1,r2,120,280,17)
  ::L195::
  if v0.Z_Z == 0 then goto L230 end
  v0.Z_Z = 0
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,v0.a_String,120,191,1)
  ::L230::
  a.mb_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,v0.f_String,120,260,17)
  i.ma_V(v0)
  i.mb_V(v0)
  v0.aw_Z = 0
  ::L267::
  if v0.c_I == v0.ep_I then goto L327 end
  P.setColor(v0.a_Graphics,4273165)
  r0,r1,r2 = v0.a_Graphics,20,43
  if v0.ep_I < 0 then goto L310 end
  r3 = v0.ep_I
  goto L314
  ::L310::
  r3 = v0.c_I
  ::L314::
  P.fillRect(r0,r1,bit.tobit(bit.tobit(r2 + bit.tobit(r3 * 20)) + 2),7,9)
  ::L327::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,14,20,bit.tobit(bit.tobit(43 + bit.tobit(v0.c_I * 20)) + 2),0,0,0)
  i.ma_V_Graphics_I_I_I_I_I_I(v0.a_Graphics,10,155,220,70,4273165,0)
  if v0.d_I == -1 then goto L468 end
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,i.a_AString[74])
  r0 = P.append(r0,"")
  r1 = v0.d_StringBuffer
  r1 = P.toString(r1)
  r0 = P.append(r0,r1)
  r0 = P.append(r0,"\n")
  r0 = P.append(r0,i.a_AString[42])
  r0 = P.toString(r0)
  v1 = r0
  i.a_ALa[41].e_I = 0
  r0,r1,r2,r3,r4 = i.a_ALa[41],v0.a_Graphics,v1,120,185
  goto L487
  ::L468::
  r0,r1,r2,r3,r4 = i.a_ALa[41],v0.a_Graphics,v0.a_String,120,191
  ::L487::
  a.mb_V_Graphics_String_I_I_I(r0,r1,r2,r3,r4,1)
  v1 = 0
  v2 = 0
  ::L495::
  if v2 >= 4 then goto L561 end
  v1 = bit.tobit(43 + bit.tobit(20 * v2))
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[46],v0.a_Graphics,bit.tobit(0 + v2),27,v1,0,0,0)
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[bit.tobit(85 + v2)],53,v1,0)
  v2 = v2 + 1
  goto L495
  ::L561::
  r0 = i.a_ALa[0].a_AAImage[0]
  r1 = r0
  v2 = r1
  r0 = P.getWidth(r0[11])
  v3 = r0
  r0 = P.getWidth(v2[15])
  v4 = r0
  P.drawImage(v0.a_Graphics,v2[11],100,160,0)
  v7 = 0
  ::L609::
  if v7 >= 8 then goto L661 end
  if v7 < 4 then goto L627 end
  r0 = 13
  goto L629
  ::L627::
  r0 = 15
  ::L629::
  v8 = r0
  P.drawImage(v0.a_Graphics,v2[v8],bit.tobit(100 + v3),160,0)
  v3 = bit.tobit(v3 + v4)
  v7 = v7 + 1
  goto L609
  ::L661::
  v7 = v0.c_I
  v8 = v3
  v3 = bit.tobit(v3 - bit.tobit(v4 * 4))
  v9 = 0
  ::L680::
  if v9 > v7 then goto L717 end
  P.drawImage(v0.a_Graphics,v2[15],bit.tobit(100 + v3),160,0)
  v3 = bit.tobit(v3 + v4)
  v9 = v9 + 1
  goto L680
  ::L717::
  P.drawImage(v0.a_Graphics,v2[17],bit.tobit(100 + v8),160,0)
  if v0.c_I == v0.ep_I then goto L756 end
  v0.ep_I = v0.c_I
  ::L756::
  do return end
end

-- i.java  18539   a(IIS)V
function i.ma_V_I_I_S(v0,v1,v2)
  local v3
  v3 = 0
  ::L2::
  if v3 >= i.a_AAS[v0].n then goto L40 end
  if v1 ~= i.a_AAS[v0][v3] then goto L34 end
  i.a_AAS[v0][bit.tobit(v3 + 1)] = P.short(v2)
  do return end
  ::L34::
  v3 = v3 + 2
  goto L2
  ::L40::
  do return end
end
end
