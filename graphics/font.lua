return function(P)
local a=P.a

-- a.java  483   a(Ljava/lang/String;)V
function a.ma_V_String(v0,v1)
  local v2,v3,v4,v5,v6,v7,r0,r1,r2
  a.c_I = 0
  a.d_I = bit.band(v0.a_AB[1],255)
  v2 = 0
  if a.f_I < 0 then goto L31 end
  r0 = a.f_I
  goto L32
  ::L31::
  r0 = 0
  ::L32::
  v3 = r0
  if a.g_I < 0 then goto L45 end
  r0 = a.g_I
  goto L49
  ::L45::
  r0 = P.length(v1)
  ::L49::
  v4 = r0
  v5 = v3
  ::L54::
  if v5 >= v4 then goto L290 end
  r0 = P.charAt(v1,v5)
  r1 = r0
  v6 = r1
  if r0 <= 32 then goto L88 end
  r0 = bit.band(a.h_AB[v6],255)
  goto L181
  ::L88::
  if v6 ~= 32 then goto L109 end
  r0,r1 = v2,bit.band(v0.a_AB[0],255)
  goto L275
  ::L109::
  if v6 ~= 10 then goto L154 end
  if v2 <= a.c_I then goto L127 end
  a.c_I = v2
  ::L127::
  v2 = 0
  a.d_I = bit.tobit(a.d_I + bit.tobit(v0.e_I + bit.band(v0.a_AB[1],255)))
  goto L284
  ::L154::
  if v6 ~= 1 then goto L166 end
  v5 = v5 + 1
  goto L284
  ::L166::
  if v6 ~= 2 then goto L284 end
  v5 = v5 + 1
  r0 = P.charAt(v1,v5)
  ::L181::
  r1 = r0
  v6 = r1
  r1,r2 = v0,0
  r1 = a.mb_I_I(r1,r2)
  if r0 < r1 then goto L234 end
  r0,r1,r2 = v6,v0,0
  r1 = a.mb_I_I(r1,r2)
  v7 = bit.tobit(r0 - r1)
  r0,r1,r2 = v2,bit.band(v0.c_AB[bit.tobit(bit.lshift(v7,2) + 2)],255),bit.band(v0.c_AB[bit.lshift(v7,2)],255)
  goto L274
  ::L234::
  v7 = bit.lshift(bit.band(v0.d_AB[bit.lshift(v6,2)],255),1)
  r0,r1,r2 = v2,bit.band(v0.a_AB[v7],255),v0.d_AB[bit.tobit(bit.lshift(v6,2) + 1)]
  ::L274::
  r1 = bit.tobit(r1 - r2)
  ::L275::
  v2 = bit.tobit(r0 + bit.tobit(r1 + v0.d_AB[1]))
  ::L284::
  v5 = v5 + 1
  goto L54
  ::L290::
  if v2 <= a.c_I then goto L301 end
  a.c_I = v2
  ::L301::
  if a.c_I <= 0 then goto L320 end
  a.c_I = bit.tobit(a.c_I - v0.d_AB[1])
  ::L320::
  do return end
end

-- a.java  555   a(Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III)V
function a.ma_V_Graphics_String_I_I_I(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,v10,v11,v12,v13,r0,r1,r2
  v4 = bit.tobit(v4 - v0.d_AB[2])
  if bit.band(v5,43) == 0 then goto L87 end
  a.ma_V_String(v0,v2)
  if bit.band(v5,8) == 0 then goto L39 end
  r0,r1 = v3,a.c_I
  goto L52
  ::L39::
  if bit.band(v5,1) == 0 then goto L54 end
  r0,r1 = v3,bit.arshift(a.c_I,1)
  ::L52::
  v3 = bit.tobit(r0 - r1)
  ::L54::
  if bit.band(v5,32) == 0 then goto L70 end
  r0,r1 = v4,a.d_I
  goto L84
  ::L70::
  if bit.band(v5,2) == 0 then goto L87 end
  r0,r1 = v4,bit.arshift(a.d_I,1)
  ::L84::
  v4 = bit.tobit(r0 - r1)
  ::L87::
  v6 = v3
  v7 = v4
  v8 = v0.b_I
  if a.f_I < 0 then goto L112 end
  r0 = a.f_I
  goto L113
  ::L112::
  r0 = 0
  ::L113::
  v9 = r0
  if a.g_I < 0 then goto L127 end
  r0 = a.g_I
  goto L131
  ::L127::
  r0 = P.length(v2)
  ::L131::
  v10 = r0
  v11 = v9
  ::L137::
  if v11 >= v10 then goto L402 end
  r0 = P.charAt(v2,v11)
  r1 = r0
  v12 = r1
  if r0 <= 32 then goto L171 end
  r0 = bit.band(a.h_AB[v12],255)
  goto L263
  ::L171::
  if v12 ~= 32 then goto L193 end
  r0,r1 = v6,bit.band(v0.a_AB[0],255)
  goto L386
  ::L193::
  if v12 ~= 10 then goto L226 end
  v6 = v3
  v7 = bit.tobit(v7 + bit.tobit(v0.e_I + bit.band(v0.a_AB[1],255)))
  goto L396
  ::L226::
  if v12 ~= 1 then goto L248 end
  v11 = v11 + 1
  r0,r1,r2 = v0,v2,v11
  r1 = P.charAt(r1,r2)
  r0.b_I = r1
  goto L396
  ::L248::
  if v12 ~= 2 then goto L396 end
  v11 = v11 + 1
  r0 = P.charAt(v2,v11)
  ::L263::
  r1 = r0
  v12 = r1
  r1,r2 = v0,0
  r1 = a.mb_I_I(r1,r2)
  if r0 < r1 then goto L331 end
  r0,r1,r2 = v12,v0,0
  r1 = a.mb_I_I(r1,r2)
  v13 = bit.tobit(r0 - r1)
  a.ma_V_Graphics_I_I_I_I_I_I(v0,v1,v13,v6,v7,0,0,0)
  r0,r1,r2 = v6,bit.band(v0.c_AB[bit.tobit(bit.lshift(v13,2) + 2)],255),bit.band(v0.c_AB[bit.lshift(v13,2)],255)
  goto L385
  ::L331::
  v13 = bit.lshift(bit.band(v0.d_AB[bit.lshift(v12,2)],255),1)
  a.ma_V_Graphics_I_I_I_I_I(v0,v1,0,v12,v6,v7,0)
  r0,r1,r2 = v6,bit.band(v0.a_AB[v13],255),v0.d_AB[bit.tobit(bit.lshift(v12,2) + 1)]
  ::L385::
  r1 = bit.tobit(r1 - r2)
  ::L386::
  v6 = bit.tobit(r0 + bit.tobit(r1 + v0.d_AB[1]))
  ::L396::
  v11 = v11 + 1
  goto L137
  ::L402::
  v0.b_I = v8
  do return end
end

-- a.java  658   b(Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III)V
function a.mb_V_Graphics_String_I_I_I(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,v10,r0,r1
  v6 = 0
  r0 = P.length(v2)
  v7 = r0
  v8 = P.array(0,100)
  v9 = 0
  ::L18::
  if v9 >= v7 then goto L52 end
  r0 = P.charAt(v2,v9)
  if r0 ~= 10 then goto L46 end
  r0,r1 = v8,v6
  v6 = v6 + 1
  r0[r1] = v9
  ::L46::
  v9 = v9 + 1
  goto L18
  ::L52::
  r0,r1 = v8,v6
  v6 = v6 + 1
  r0[r1] = v7
  v9 = bit.tobit(v0.e_I + bit.band(v0.a_AB[1],255))
  if bit.band(v5,32) == 0 then goto L99 end
  r0,r1 = v4,bit.tobit(v9 * bit.tobit(v6 - 1))
  goto L117
  ::L99::
  if bit.band(v5,2) == 0 then goto L120 end
  r0,r1 = v4,bit.arshift(bit.tobit(v9 * bit.tobit(v6 - 1)),1)
  ::L117::
  v4 = bit.tobit(r0 - r1)
  ::L120::
  v10 = 0
  ::L123::
  if v10 >= v6 then goto L182 end
  if v10 <= 0 then goto L147 end
  r0 = bit.tobit(v8[bit.tobit(v10 - 1)] + 1)
  goto L148
  ::L147::
  r0 = 0
  ::L148::
  a.f_I = r0
  a.g_I = v8[v10]
  a.ma_V_Graphics_String_I_I_I(v0,v1,v2,v3,bit.tobit(v4 + bit.tobit(v10 * v9)),v5)
  v10 = v10 + 1
  goto L123
  ::L182::
  a.f_I = -1
  a.g_I = -1
  do return end
end

-- a.java  700   a(Z)V
function a.ma_V_Z(v0,v1)
  local v2,v3
  v0.a_AB = nil
  v0.b_AB = nil
  v0.a_AS = nil
  v0.c_AB = nil
  v0.d_AB = nil
  v0.e_AB = nil
  v0.b_AS = nil
  v0.f_AB = nil
  if v0.a_AAI == nil then goto L79 end
  v2 = 0
  ::L49::
  if v2 >= v0.a_AAI.n then goto L71 end
  v0.a_AAI[v2] = nil
  v2 = v2 + 1
  goto L49
  ::L71::
  v0.a_AAI = nil
  ::L79::
  if v0.b_AAI == nil then goto L118 end
  v2 = 0
  ::L88::
  if v2 >= v0.b_AAI.n then goto L110 end
  v0.b_AAI[v2] = nil
  v2 = v2 + 1
  goto L88
  ::L110::
  v0.b_AAI = nil
  ::L118::
  v0.g_AB = nil
  v0.c_AS = nil
  if v1 == 0 then goto L201 end
  if v0.a_AAImage == nil then goto L201 end
  v2 = 0
  ::L141::
  if v2 >= v0.a_AAImage.n then goto L193 end
  if v0.a_AAImage[v2] == nil then goto L187 end
  v3 = 0
  ::L161::
  if v3 >= v0.a_AAImage[v2].n then goto L187 end
  v0.a_AAImage[v2][v3] = nil
  v3 = v3 + 1
  goto L161
  ::L187::
  v2 = v2 + 1
  goto L141
  ::L193::
  v0.a_AAImage = nil
  ::L201::
  do return end
end
end
