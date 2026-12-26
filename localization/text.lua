return function(P)
local a,i=P.a,P.i

-- i.java  18749   a(Ljava/lang/String;I)Ljava/lang/String;
function i.ma_String_String_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,r0,r1,r2
  v2 = i.a_ALa[41]
  v4 = 0
  v6 = 0
  v7 = 0
  v8 = 0
  r0 = {}
  r1 = r0
  r2 = v0
  P.initStringBuffer(r1,r2)
  v9 = r0
  v10 = 0
  ::L32::
  r0,r1 = v10,v9
  r1 = P.length(r1)
  if r0 > r1 then goto L295 end
  v11 = 10
  r0,r1 = v10,v9
  r1 = P.length(r1)
  if r0 >= r1 then goto L69 end
  r0 = P.charAt(v9,v10)
  v11 = bit.band(r0,255)
  ::L69::
  if v4 <= v1 then goto L108 end
  if v6 == v8 then goto L108 end
  v4 = v7
  P.setCharAt(v9,v6,10)
  v10 = bit.tobit(v6 - 1)
  v8 = v6
  goto L289
  ::L108::
  if v11 ~= 10 then goto L119 end
  r0 = 0
  goto L287
  ::L119::
  if v11 <= 32 then goto L154 end
  if v11 ~= 64 then goto L139 end
  v4 = v4 + 14
  goto L289
  ::L139::
  v11 = bit.band(a.h_AB[v11],255)
  goto L184
  ::L154::
  if v11 ~= 32 then goto L289 end
  v6 = v10
  v7 = v4
  r0,r1 = v4,bit.band(v2.a_AB[0],255)
  goto L279
  ::L184::
  r0,r1,r2 = v11,v2,0
  r1 = a.mb_I_I(r1,r2)
  if r0 < r1 then goto L237 end
  r0,r1,r2 = v11,v2,0
  r1 = a.mb_I_I(r1,r2)
  v12 = bit.tobit(r0 - r1)
  r0,r1,r2 = v4,bit.band(v2.c_AB[bit.tobit(bit.lshift(v12,2) + 2)],255),bit.band(v2.c_AB[bit.lshift(v12,2)],255)
  goto L278
  ::L237::
  v12 = bit.lshift(bit.band(v2.d_AB[bit.lshift(v11,2)],255),1)
  r0,r1,r2 = v4,bit.band(v2.a_AB[v12],255),v2.d_AB[bit.tobit(bit.lshift(v11,2) + 1)]
  ::L278::
  r1 = bit.tobit(r1 - r2)
  ::L279::
  r0 = bit.tobit(r0 + bit.tobit(r1 + v2.d_AB[1]))
  ::L287::
  v4 = r0
  ::L289::
  v10 = v10 + 1
  goto L32
  ::L295::
  r0 = P.toString(v9)
  do return r0 end
end

-- i.java  18816   cL()V
function i.mcL_V()
  local v0,r0,r1,r2,r3
  if i.a_ALa[41] == nil then goto L19 end
  i.a_ALa[41] = nil
  ::L19::
  r0,r1,r2 = i.a_ALa,41,P.newa()
  r3 = r2
  a.init(r3)
  r0[r1] = r2
  r0 = i.ma_AB_String_I("/ui.f",1)
  v0 = r0
  a.ma_V_AB_I(i.a_ALa[41],v0,0)
  a.ma_V_I_I_I_I(i.a_ALa[41],0,0,-1,-1)
  a.ma_V_I_I_I_I(i.a_ALa[41],1,0,-1,-1)
  a.ma_V_I_I_I_I(i.a_ALa[41],2,0,-1,-1)
  i.a_ALa[41].g_AB = nil
  do return end
end
end
