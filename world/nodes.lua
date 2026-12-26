return function(P)
local i=P.i

-- i.java  18311   a(Ljava/lang/String;)V
function i.ma_V_String(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,r0,r1
  r0 = v0
  r0 = P.getResourceAsStream(r0,v1)
  r1 = r0
  v2 = r1
  r0 = P.read(r0)
  r1 = r0
  v3 = r1
  r0,r1 = bit.band(P.byte(r0),255),v2
  r1 = P.read(r1)
  v3 = bit.tobit(r0 + bit.tobit(bit.band(P.byte(r1),255) * 256))
  r0 = P.read(v2)
  v4 = r0
  i.f_AB = P.array(0,v3)
  r0 = P.read(v2,i.f_AB)
  v5 = 0
  v6 = 0
  ::L65::
  if v6 >= v4 then goto L285 end
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v7 = r0[r1]
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v8 = r0[r1]
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v9 = r0[r1]
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v10 = r0[r1]
  if v9 ~= 1 then goto L137 end
  if v10 >= v0.dM_I then goto L137 end
  v0.dM_I = v10
  ::L137::
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v11 = r0[r1]
  i.ma_V_I_I_I_B_B(v0,v7,v8,1,0,3)
  i.ma_V_I_I_I_B_B(v0,v7,v8,v9,3,3)
  i.ma_V_I_I_I_B_B(v0,v7,v8,v10,6,5)
  i.ma_V_I_I_I_B_B(v0,v7,v8,v11,11,3)
  v12 = 14
  v13 = 0
  ::L204::
  if v13 >= v11 then goto L279 end
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v14 = r0[r1]
  i.ma_V_I_I_I_B_B(v0,v7,v8,v14,v12,4)
  v12 = P.byte(bit.tobit(v12 + 4))
  r0,r1 = i.f_AB,v5
  v5 = v5 + 1
  v15 = r0[r1]
  i.ma_V_I_I_I_B_B(v0,v7,v8,v15,v12,4)
  v12 = P.byte(bit.tobit(v12 + 4))
  v13 = v13 + 1
  goto L204
  ::L279::
  v6 = v6 + 1
  goto L65
  ::L285::
  i.f_AB = nil
  do return end
end
end
