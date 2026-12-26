return function(P)
local a,c,i=P.a,P.c,P.i

-- c.java  223   a([BI)V
function c.ma_V_AB_I(v0,v1,v2)
  local v3,v4,v5,v6,r0,r1,r2,r3,r4,r5
  r0 = P.short(v1[bit.tobit(v2 + 0)])
  r1 = r0
  v3 = r1
  if r0 == 2 then goto L145 end
  if r0 == 7 then goto L44 end
  if r0 == 27 then goto L51 end
  goto L244
  ::L44::
  v1[bit.tobit(v2 + 1)] = P.byte(1)
  do return end
  ::L51::
  if i.D_Z == 0 then goto L58 end
  do return end
  ::L58::
  v4 = nil
  r0 = {}
  r1 = r0
  r2,r3,r4,r5 = v1,bit.tobit(v2 + 8),v1,bit.tobit(v2 + 2)
  r4 = i.ma_I_AB_I(r4,r5)
  r4,r5 = P.short(r4),"ISO-8859-1"
  P.initString(r1,r2,r3,r4,r5)
  v4 = r0
  goto L89
  ::L89::
  c.ma_V_String_I(v0,v4,196)
  v5 = P.short(bit.band(v1[bit.tobit(v2 + 6)],255))
  v6 = 0
  if bit.tobit(v5 + 2) < v0.h_I then goto L133 end
  v1[bit.tobit(v2 + 7)] = P.byte(1)
  do return end
  ::L133::
  v1[bit.tobit(v2 + 6)] = P.byte(P.byte(bit.tobit(v5 + 2)))
  do return end
  ::L145::
  v4 = nil
  r0 = {}
  r1 = r0
  r2,r3,r4,r5 = v1,bit.tobit(v2 + 11),v1,bit.tobit(v2 + 2)
  r4 = i.ma_I_AB_I(r4,r5)
  r4,r5 = P.short(r4),"ISO-8859-1"
  P.initString(r1,r2,r3,r4,r5)
  v4 = r0
  goto L176
  ::L176::
  c.ma_V_String_I(v0,v4,222)
  v5 = P.short(bit.band(v1[bit.tobit(v2 + 9)],255))
  v6 = P.short(bit.band(v1[bit.tobit(v2 + 8)],255))
  if bit.tobit(v5 + v6) < v0.h_I then goto L232 end
  r0,r1,r2 = v1,bit.tobit(v2 + 10),1
  goto L243
  ::L232::
  r0,r1,r2 = v1,bit.tobit(v2 + 9),P.byte(bit.tobit(v5 + v6))
  ::L243::
  r0[r1] = P.byte(r2)
  ::L244::
  do return end
end

-- c.java  277   a()V
function c.ma_V(v0)
  local v1,v2,v3,v4,r0,r1
  if v0.a_AB ~= nil then goto L8 end
  do return end
  ::L8::
  r0 = v0.b_J
  r1 = P.currentTimeMillis()
  r0 = math.abs((r0 - r1))
  if P.compare(r0,c.a_J) >= 0 then goto L27 end
  do return end
  ::L27::
  if v0.a_AB[0] ~= 0 then goto L90 end
  v1 = v0.a_AB[1]
  v2 = bit.tobit(2 + bit.tobit(v1 * 4))
  v3 = 0
  ::L51::
  if v3 >= v1 then goto L99 end
  r0 = i.mb_I_AB_I(v0.a_AB,bit.tobit(2 + bit.tobit(v3 * 4)))
  v4 = r0
  c.ma_V_AB_I(v0,v0.a_AB,v2)
  v2 = bit.tobit(v2 + v4)
  v3 = v3 + 1
  goto L51
  ::L90::
  c.ma_V_AB_I(v0,v0.a_AB,0)
  ::L99::
  do return end
end

-- c.java  296   a(Ljavax/microedition/lcdui/Graphics;)V
function c.ma_V_Graphics(v0,v1)
  local v2,v3,v4,v5,r0,r1,r2,r3,r4,r5
  if v0.b_Z == 0 then goto L8 end
  do return end
  ::L8::
  r0 = c.ma_B(v0)
  if r0 == 25 then goto L40 end
  if r0 == 26 then goto L40 end
  goto L60
  ::L40::
  if v0.a_AAB == nil then goto L59 end
  if v0.a_I < v0.a_AAB.n then goto L111 end
  ::L59::
  do return end
  ::L60::
  -- Keep the dialogue layer transparent. The PC skip hint is window anchored.
  v1.skipScene=true
  ::L111::
  if v0.a_AB[0] ~= 0 then goto L178 end
  v2 = v0.a_AB[1]
  v3 = bit.tobit(2 + bit.tobit(v2 * 4))
  v4 = 0
  ::L136::
  if v4 >= v2 then goto L188 end
  r0 = i.mb_I_AB_I(v0.a_AB,bit.tobit(2 + bit.tobit(v4 * 4)))
  v5 = r0
  c.ma_V_Graphics_AB_I(v0,v1,v0.a_AB,v3)
  v3 = bit.tobit(v3 + v5)
  v4 = v4 + 1
  goto L136
  ::L178::
  c.ma_V_Graphics_AB_I(v0,v1,v0.a_AB,0)
  ::L188::
  if v0.a_Z == 0 then goto L324 end
  P.setColor(v1,0)
  P.fillRect(v1,bit.tobit(v0.c_I - 3),bit.tobit(v0.d_I - 3),109,45)
  r0,r1,r2,r3,r4,r5 = c.a_ALa[v0.f_I],v1,0,v0.b_I,c.a_ALa[v0.f_I],0
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),v0.c_I,v0.d_I,0,0,0)
  a.ma_V_Graphics_I_I_I_I_I_I(c.a_ALa[0],v1,v0.e_I,bit.tobit(v0.c_I + 0),v0.d_I,0,0,0)
  if v0.g_I < 0 then goto L324 end
  a.ma_V_Graphics_I_I_I_I_I_I(c.a_ALa[1],v1,v0.g_I,bit.tobit(v0.c_I + 90),bit.tobit(v0.d_I + -6),0,0,0)
  ::L324::
  do return end
end

-- c.java  337   a()[B
function c.ma_AB(v0)
  local r0,r1
  c.ma_V_AAB(v0,v0.a_AAB)
  v0.a_Z = 0
  v0.c_I = 0
  v0.d_I = 0
  v0.e_I = 0
  v0.f_I = 0
  v0.g_I = -1
  v0.b_Z = 0
  v0.a_I = 0
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.b_J = r1
  r0 = c.mb_AB(v0)
  do return r0 end
end

-- c.java  351   b([BI)V
function c.mb_V_AB_I(v0,v1,v2)
  local v3,v4,v5,v6,r0,r1,r2
  if v1[bit.tobit(v2 + 0)] == 0 then goto L93 end
  v1[bit.tobit(v2 + 1)] = P.byte(0)
  r0 = v1[bit.tobit(v2 + 0)]
  if r0 == 2 then goto L68 end
  if r0 == 27 then goto L44 end
  goto L92
  ::L44::
  v1[bit.tobit(v2 + 6)] = P.byte(0)
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 4),-240)
  r0,r1,r2 = v1,v2,7
  goto L89
  ::L68::
  v1[bit.tobit(v2 + 9)] = P.byte(0)
  c.ma_V_AB_I_S(v1,bit.tobit(v2 + 4),-240)
  r0,r1,r2 = v1,v2,10
  ::L89::
  r0[bit.tobit(r1 + r2)] = P.byte(0)
  ::L92::
  do return end
  ::L93::
  v3 = v1[bit.tobit(v2 + 1)]
  v4 = bit.tobit(bit.tobit(v2 + 2) + bit.tobit(v3 * 4))
  v5 = 0
  ::L111::
  if v5 >= v3 then goto L151 end
  r0 = i.mb_I_AB_I(v1,bit.tobit(bit.tobit(v2 + 2) + bit.tobit(v5 * 4)))
  v6 = r0
  c.mb_V_AB_I(v0,v1,v4)
  v4 = bit.tobit(v4 + v6)
  v5 = v5 + 1
  goto L111
  ::L151::
  do return end
end

-- c.java  389   a([[B)V
function c.ma_V_AAB(v0,v1)
  local v2
  v2 = 0
  ::L2::
  if v2 >= v1.n then goto L22 end
  c.mb_V_AB_I(v0,v1[v2],0)
  v2 = v2 + 1
  goto L2
  ::L22::
  do return end
end

-- c.java  395   b()[B
function c.mb_AB(v0)
  local r0,r1,r2,r3,r4
  v0.b_I = 0
  if v0.a_AAB == nil then goto L24 end
  if v0.a_I < v0.a_AAB.n then goto L29 end
  ::L24::
  r0,r1 = v0,nil
  goto L46
  ::L29::
  r0,r1,r2 = v0,v0.a_AAB,v0
  r3 = r2
  r3 = r3.a_I
  r2,r3,r4 = r3,r2,r3
  r4 = bit.tobit(r4 + 1)
  r3.a_I = r4
  r1 = r1[r2]
  ::L46::
  r0.a_AB = r1
  do return v0.a_AB end
end

-- c.java  411   b()V
function c.mb_V(v0)
  local v1,v2,v3,v4,r0,r1
  if v0.a_AB[0] ~= 0 then goto L63 end
  v1 = v0.a_AB[1]
  v2 = bit.tobit(2 + bit.tobit(v1 * 4))
  v3 = 0
  ::L24::
  if v3 >= v1 then goto L72 end
  r0 = i.mb_I_AB_I(v0.a_AB,bit.tobit(2 + bit.tobit(v3 * 4)))
  v4 = r0
  c.mc_V_AB_I(v0,v0.a_AB,v2)
  v2 = bit.tobit(v2 + v4)
  v3 = v3 + 1
  goto L24
  ::L63::
  c.mc_V_AB_I(v0,v0.a_AB,0)
  ::L72::
  r0 = v0
  r1 = r0
  r0.b_I = bit.tobit(r1.b_I + 1)
  do return end
end
end
