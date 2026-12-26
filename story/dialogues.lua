return function(P)
local a,c,i=P.a,P.c,P.i

-- c.java  979   a(Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;IIII)V
function c.ma_V_Graphics_String_I_I_I_I(v0,v1,v2,v3,v4,v5,v6)
  local v7,v8,r0
  if require("localization.captions").dialog(P,v1,v2,v3,v4,v5,v6) then return end
  v7 = bit.tobit(i.a_ALa[41].e_I + bit.band(i.a_ALa[41].a_AB[1],255))
  if v6 <= v0.h_I then goto L42 end
  v6 = v0.h_I
  ::L42::
  v8 = v5
  ::L46::
  if v8 >= v6 then goto L116 end
  if v8 <= 0 then goto L72 end
  r0 = bit.tobit(v0.a_AS[bit.tobit(v8 - 1)] + 1)
  goto L73
  ::L72::
  r0 = 0
  ::L73::
  a.f_I = r0
  a.g_I = v0.a_AS[v8]
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v1,v2,v3,bit.tobit(v4 + bit.tobit(bit.tobit(v8 - v5) * v7)),4)
  v8 = v8 + 1
  goto L46
  ::L116::
  a.f_I = -1
  a.g_I = -1
  do return end
end

-- c.java  995   a(Ljava/lang/String;I)V
function c.ma_V_String_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,r0,r1,r2,r3
  v0.h_I = 0
  r0 = P.length(v1)
  v3 = r0
  v4 = 0
  v5 = 0
  v6 = 0
  ::L19::
  if v6 >= v3 then goto L436 end
  r0 = P.charAt(v1,v6)
  r1 = r0
  v7 = r1
  if r0 <= 32 then goto L126 end
  v8 = bit.band(a.h_AB[v7],255)
  v9 = bit.lshift(bit.band(i.a_ALa[41].d_AB[bit.lshift(v8,2)],255),1)
  v4 = bit.tobit(v4 + bit.tobit(bit.tobit(bit.band(i.a_ALa[41].a_AB[v9],255) - i.a_ALa[41].d_AB[bit.tobit(bit.lshift(v8,2) + 1)]) + i.a_ALa[41].d_AB[1]))
  goto L379
  ::L126::
  if v7 ~= 32 then goto L305 end
  if bit.tobit(v6 + 1) >= v3 then goto L305 end
  r0 = P.charAt(v1,bit.tobit(v6 + 1))
  if r0 == 63 then goto L180 end
  r0 = P.charAt(v1,bit.tobit(v6 + 1))
  if r0 == 33 then goto L180 end
  r0 = P.charAt(v1,bit.tobit(v6 + 1))
  if r0 ~= 58 then goto L305 end
  ::L180::
  v4 = bit.tobit(v4 + bit.tobit(bit.band(i.a_ALa[41].a_AB[0],255) + i.a_ALa[41].d_AB[1]))
  r0,r1,r2 = a.h_AB,v1,bit.tobit(v6 + 1)
  r1 = P.charAt(r1,r2)
  v9 = bit.band(r0[r1],255)
  v10 = bit.lshift(bit.band(i.a_ALa[41].d_AB[bit.lshift(v9,2)],255),1)
  v4 = bit.tobit(v4 + bit.tobit(bit.tobit(bit.band(i.a_ALa[41].a_AB[v10],255) - i.a_ALa[41].d_AB[bit.tobit(bit.lshift(v9,2) + 1)]) + i.a_ALa[41].d_AB[1]))
  goto L379
  ::L305::
  if v7 ~= 32 then goto L347 end
  v4 = bit.tobit(v4 + bit.tobit(bit.band(i.a_ALa[41].a_AB[0],255) + i.a_ALa[41].d_AB[1]))
  goto L424
  ::L347::
  if v7 ~= 10 then goto L430 end
  v4 = 0
  r0,r1 = v0.a_AS,v0
  r2 = r1
  r2 = r2.h_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.h_I = r3
  r0[r1] = P.short(P.short(v6))
  goto L430
  ::L379::
  if v4 <= v2 then goto L413 end
  v6 = bit.tobit(v5 - 1)
  r0,r1 = v0.a_AS,v0
  r2 = r1
  r2 = r2.h_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.h_I = r3
  r0[r1] = P.short(P.short(v6))
  v4 = 0
  ::L413::
  r0 = P.charAt(v1,v6)
  if r0 ~= 32 then goto L430 end
  ::L424::
  v5 = bit.tobit(v6 + 1)
  ::L430::
  v6 = v6 + 1
  goto L19
  ::L436::
  r0,r1 = v0.a_AS,v0
  r2 = r1
  r2 = r2.h_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.h_I = r3
  r0[r1] = P.short(P.short(v3))
  do return end
end

-- c.java  1045   a([BIS)V
function c.ma_V_AB_I_S(v0,v1,v2)
  v0[v1] = P.byte(P.byte(bit.band(v2,255)))
  v0[bit.tobit(v1 + 1)] = P.byte(P.byte(bit.band(bit.arshift(v2,8),255)))
  do return end
end

-- c.java  1050   a([BII)V
function c.ma_V_AB_I_I(v0,v1,v2)
  v0[v1] = P.byte(P.byte(bit.band(v2,255)))
  v0[bit.tobit(v1 + 1)] = P.byte(P.byte(bit.band(bit.arshift(v2,8),255)))
  v0[bit.tobit(v1 + 2)] = P.byte(P.byte(bit.band(bit.arshift(v2,16),255)))
  v0[bit.tobit(v1 + 3)] = P.byte(P.byte(bit.band(bit.arshift(v2,24),255)))
  do return end
end
end
