return function(P)
local a=P.a

-- a.java  396   a(I)[I
function a.ma_AI_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,r0,r1,r2,r3,r4
  if v0.g_AB == nil then goto L14 end
  if v0.c_AS ~= nil then goto L16 end
  ::L14::
  do return nil end
  ::L16::
  v2 = bit.lshift(v1,1)
  v3 = bit.band(v0.a_AB[v2],255)
  v4 = bit.band(v0.a_AB[bit.tobit(v2 + 1)],255)
  v5 = a.a_AI
  r0 = v0.b_AAI[v0.b_I]
  r1 = r0
  v6 = r1
  if r0 ~= nil then goto L67 end
  do return nil end
  ::L67::
  v7 = v0.g_AB
  v8 = bit.band(v0.c_AS[v1],65535)
  v9 = 0
  v10 = bit.tobit(v3 * v4)
  if v0.a_S ~= 10225 then goto L193 end
  ::L103::
  if v9 >= v10 then goto L700 end
  r0,r1 = v7,v8
  v8 = v8 + 1
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v11 = r1
  if r0 <= 127 then goto L177 end
  r0,r1 = v7,v8
  v8 = v8 + 1
  v12 = bit.band(r0[r1],255)
  v13 = v6[v12]
  v11 = v11 + -128
  ::L154::
  r0 = v11
  r1 = r0
  r1 = bit.tobit(r1 - 1)
  v11 = r1
  if r0 <= 0 then goto L103 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v13
  goto L154
  ::L177::
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[v11]
  goto L103
  ::L193::
  if v0.a_S ~= 5632 then goto L256 end
  ::L203::
  if v9 >= v10 then goto L700 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],4),15)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(v7[v8],15)]
  v8 = v8 + 1
  goto L203
  ::L256::
  if v0.a_S ~= 1024 then goto L358 end
  ::L266::
  if v9 >= v10 then goto L700 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],6),3)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],4),3)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],2),3)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(v7[v8],3)]
  v8 = v8 + 1
  goto L266
  ::L358::
  if v0.a_S ~= 512 then goto L541 end
  ::L368::
  if v9 >= v10 then goto L700 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],7),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],6),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],5),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],4),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],3),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],2),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(bit.arshift(v7[v8],1),1)]
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v6[bit.band(v7[v8],1)]
  v8 = v8 + 1
  goto L368
  ::L541::
  if v0.a_S ~= 22018 then goto L584 end
  ::L551::
  if v9 >= v10 then goto L700 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r2,r3,r4 = v6,v7,v8
  v8 = v8 + 1
  r0[r1] = r2[bit.band(r3[r4],255)]
  goto L551
  ::L584::
  if v0.a_S ~= 22258 then goto L700 end
  ::L594::
  if v9 >= v10 then goto L700 end
  r0,r1 = v7,v8
  v8 = v8 + 1
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v11 = r1
  if r0 <= 127 then goto L660 end
  v11 = v11 + -128
  ::L624::
  r0 = v11
  r1 = r0
  r1 = bit.tobit(r1 - 1)
  v11 = r1
  if r0 <= 0 then goto L594 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r2,r3,r4 = v6,v7,v8
  v8 = v8 + 1
  r0[r1] = r2[bit.band(r3[r4],255)]
  goto L624
  ::L660::
  r0,r1,r2 = v6,v7,v8
  v8 = v8 + 1
  v12 = r0[bit.band(r1[r2],255)]
  ::L677::
  r0 = v11
  r1 = r0
  r1 = bit.tobit(r1 - 1)
  v11 = r1
  if r0 <= 0 then goto L594 end
  r0,r1 = v5,v9
  v9 = v9 + 1
  r0[r1] = v12
  goto L677
  ::L700::
  do return v5 end
end
end
