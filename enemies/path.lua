return function(P)
local i=P.i

-- i.java  13803   a(IIIIZ)I
function i.ma_I_I_I_I_I_Z(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,v10,v11,r0
  v6 = bit.tobit(v1 - v3)
  v7 = bit.tobit(v2 - v4)
  if v6 <= 0 then goto L21 end
  r0 = v6
  goto L24
  ::L21::
  r0 = P.neg(v6)
  ::L24::
  v8 = r0
  if v7 <= 0 then goto L36 end
  r0 = v7
  goto L39
  ::L36::
  r0 = P.neg(v7)
  ::L39::
  v9 = r0
  v10 = 0
  if v8 <= v9 then goto L107 end
  if v6 <= 0 then goto L60 end
  r0 = 4
  goto L66
  ::L60::
  if v6 >= 0 then goto L68 end
  r0 = 2
  ::L66::
  v10 = r0
  ::L68::
  if v10 == 0 then goto L107 end
  r0 = i.mg_Z_I_I(bit.tobit(v1 - i.g_AB[v10]),v2)
  if r0 == 0 then goto L104 end
  r0 = i.mh_Z_I_I(v0,bit.tobit(v1 - i.g_AB[v10]),v2)
  if r0 == 0 then goto L107 end
  ::L104::
  v10 = 0
  ::L107::
  if v10 ~= 0 then goto L234 end
  if v7 <= 0 then goto L121 end
  r0 = 1
  goto L127
  ::L121::
  if v7 >= 0 then goto L129 end
  r0 = 3
  ::L127::
  v10 = r0
  ::L129::
  v11 = bit.tobit(v2 - i.g_AB[bit.tobit(8 + v10)])
  if v5 == 0 then goto L234 end
  if v10 == 0 then goto L234 end
  r0 = i.mg_Z_I_I(v1,v11)
  if r0 == 0 then goto L189 end
  if v0.j_Z == 0 then goto L179 end
  if i.water[v1][v11] ~= 0 then goto L189 end
  ::L179::
  r0 = i.mh_Z_I_I(v0,v1,v11)
  if r0 == 0 then goto L234 end
  ::L189::
  v10 = 0
  if v6 <= 0 then goto L201 end
  r0 = 4
  goto L207
  ::L201::
  if v6 >= 0 then goto L209 end
  r0 = 2
  ::L207::
  v10 = r0
  ::L209::
  if v10 == 0 then goto L234 end
  if i.tiles[bit.tobit(v1 - i.g_AB[v10])][v2] < 0 then goto L234 end
  v10 = 0
  ::L234::
  do return v10 end
end
end
