return function(P)
local a,i=P.a,P.i

-- i.java  18695   cJ()V
function i.mcJ_V(v0)
  local r0,r1
  if i.es_I <= 0 then goto L41 end
  r0 = i.es_I
  r1 = P.currentTimeMillis()
  i.es_I = P.int((r0 - (r1 - v0.p_J)))
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.p_J = r1
  if i.es_I > 0 then goto L41 end
  i.mc_V_Z(v0,1)
  ::L41::
  do return end
end

-- i.java  18705   a(Ljava/lang/String;IIIII)V
function i.ma_V_String_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6)
  local r0,r1,r2
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.p_J = r1
  i.es_I = v4
  v0.et_I = v2
  v0.eu_I = v3
  r0,r1,r2 = v0,v1,220
  r1 = i.ma_String_String_I(r1,r2)
  r0.g_String = r1
  v0.ev_I = v5
  v0.ew_I = v6
  do return end
end

-- i.java  18715   c(Z)V
function i.mc_V_Z(v0,v1)
  i.es_I = 0
  if v1 == 0 then goto L13 end
  v0.aw_Z = 1
  ::L13::
  do return end
end

-- i.java  18722   h()Z
function i.mh_Z()
  if i.es_I <= 0 then goto L8 end
  do return 1 end
  ::L8::
  do return 0 end
end

-- i.java  18726   cK()V
function i.mcK_V(v0)
  local v1,v2,v3,v4
  v1 = i.a_ALa[41]
  if i.es_I > 0 then goto L14 end
  do return end
  ::L14::
  v2 = v1.e_I
  v1.e_I = 3
  a.ma_V_String(v1,v0.g_String)
  v3 = a.d_I
  v4 = a.c_I
  if v0.et_I ~= -1 then goto L61 end
  v0.et_I = bit.arshift(bit.tobit(240 - v4),1)
  ::L61::
  if v0.eu_I ~= -1 then goto L80 end
  v0.eu_I = bit.arshift(bit.tobit(320 - v3),1)
  ::L80::
  P.setClip(v0.a_Graphics,bit.tobit(v0.et_I - 6),bit.tobit(v0.eu_I - 3),bit.tobit(v4 + 12),bit.tobit(v3 + 6))
  i.ma_V_Graphics_I_I_I_I_I_I(v0.a_Graphics,bit.tobit(v0.et_I - 6),bit.tobit(v0.eu_I - 3),bit.tobit(v4 + 12),bit.tobit(v3 + 6),v0.ev_I,v0.ew_I)
  a.mb_V_Graphics_String_I_I_I(v1,v0.a_Graphics,v0.g_String,v0.et_I,v0.eu_I,0)
  v1.e_I = v2
  do return end
end
end
