return function(P)
local a,c,g,h,i=P.a,P.c,P.g,P.h,P.i

-- i.java  1562   d(I)V
function i.md_V_I(v0,v1)
  local r0,r1,r2,r3,r4
  if v1 >= 21 then goto L42 end
  if v1 ~= 0 then goto L17 end
  h.mb_V(v0.a_Lh)
  ::L17::
  h.ma_V_I(v0.a_Lh,v1)
  if v1 ~= 20 then goto L38 end
  h.mc_V(v0.a_Lh)
  ::L38::
  do return end
  ::L42::
  r0 = v1
  if r0 == 21 then goto L72 end
  if r0 == 22 then goto L87 end
  if r0 == 23 then goto L100 end
  if r0 == 24 then goto L127 end
  goto L231
  ::L72::
  r0,r1,r2,r3 = i.a_ALa,9,"/cm.f",7
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  do return end
  ::L87::
  r0,r1,r2,r3 = i.a_ALa,0,"/ui.f",2
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  do return end
  ::L100::
  r0,r1,r2,r3,r4 = i.b_AAImage,0,"/demoui.f",0,0
  r2 = i.ma_AImage_String_I_I(r2,r3,r4)
  r0[r1] = r2
  r0,r1,r2,r3,r4 = i.b_AAImage,1,"/demoui.f",0,1
  r2 = i.ma_AImage_String_I_I(r2,r3,r4)
  r0[r1] = r2
  do return end
  ::L127::
  h.ma_V(v0.a_Lh)
  i.state = 9
  i.ma_V_I(v0,-1)
  r0 = {}
  r1 = r0
  r2 = i.a_AString[8]
  P.initStringBuffer(r1,r2)
  i.a_StringBuffer = r0
  r0,r1 = i.a_StringBuffer,i.a_StringBuffer
  r1 = P.length(r1)
  r1,r2 = bit.tobit(r1 - 1),i.a_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = {}
  r1 = r0
  r2 = i.a_AString[20]
  P.initStringBuffer(r1,r2)
  i.b_StringBuffer = r0
  r0,r1 = i.b_StringBuffer,i.b_StringBuffer
  r1 = P.length(r1)
  r1,r2 = bit.tobit(r1 - 1),i.b_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = {}
  r1 = r0
  r2 = "1"
  P.initStringBuffer(r1,r2)
  i.c_StringBuffer = r0
  ::L231::
  do return end
end

-- i.java  1599   a(Ljava/lang/String;I)[Ljava/lang/String;
function i.ma_AString_String_I(v0,v1)
  local v2,v3,v4,v5,v6,r0,r1,r2,r3,r4,r5,r6,r7
  r0 = i.ma_AB_String_I(v0,0)
  v2 = r0
  v3 = 0
  v4 = 0
  v5 = 0
  v6 = P.array(nil,v1)
  ::L20::
  if v5 >= v1 then goto L85 end
  if v2[bit.tobit(v3 + v4)] ~= 0 then goto L79 end
  r0,r1,r2 = v6,v5,{}
  r3 = r2
  r4,r5,r6,r7 = v2,v3,v4,"ISO-8859-1"
  P.initString(r3,r4,r5,r6,r7)
  r0[r1] = r2
  goto L63
  ::L63::
  v3 = bit.tobit(v3 + bit.tobit(v4 + 1))
  v4 = 0
  v5 = v5 + 1
  goto L20
  ::L79::
  v4 = v4 + 1
  goto L20
  ::L85::
  do return v6 end
end

end
