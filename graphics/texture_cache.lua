return function(P)
local a=P.a

-- a.java  191   a(IIII)V
function a.ma_V_I_I_I_I(v0,v1,v2,v3,v4)
  local v5,v6,v7,v8,v9,v10,v11,v12,v13,r0,r1,r2,r3,r4,r5
  if v0.a_AB ~= nil then goto L8 end
  do return end
  ::L8::
  if v3 ~= -1 then goto L23 end
  v3 = bit.tobit(bit.arshift(v0.a_AB.n,1) - 1)
  ::L23::
  if v0.a_AAImage ~= nil then goto L41 end
  v0.a_AAImage = P.array(nil,v0.a_I)
  ::L41::
  if v0.a_AAImage[v1] ~= nil then goto L66 end
  v0.a_AAImage[v1] = P.array(nil,bit.arshift(v0.a_AB.n,1))
  ::L66::
  if v4 < 0 then goto L105 end
  v5 = v2
  ::L74::
  if v5 > v3 then goto L270 end
  v0.a_AAImage[v1][v5] = v0.a_AAImage[v4][v5]
  v5 = v5 + 1
  goto L74
  ::L105::
  v5 = v0.b_I
  v0.b_I = v1
  v6 = v2
  ::L122::
  if v6 > v3 then goto L261 end
  v7 = bit.lshift(v6,1)
  v8 = bit.band(v0.a_AB[v7],255)
  v9 = bit.band(v0.a_AB[bit.tobit(v7 + 1)],255)
  if v8 <= 0 then goto L255 end
  if v9 > 0 then goto L175 end
  goto L255
  ::L175::
  r0 = a.ma_AI_I(v0,v6)
  r1 = r0
  v10 = r1
  if r0 ~= nil then goto L190 end
  goto L255
  ::L190::
  v11 = 0
  v12 = bit.tobit(v8 * v9)
  v13 = 0
  ::L203::
  if v13 >= v12 then goto L235 end
  if bit.band(v10[v13],-16777216) == -16777216 then goto L229 end
  v11 = 1
  goto L235
  ::L229::
  v13 = v13 + 1
  goto L203
  ::L235::
  r0,r1,r2,r3,r4,r5 = v0.a_AAImage[v1],v6,v10,v8,v9,v11
  r2 = P.createRGBImage(r2,r3,r4,r5)
  r0[r1] = r2
  ::L255::
  v6 = v6 + 1
  goto L122
  ::L261::
  v0.b_I = v5
  ::L270::
  do return end
end

-- a.java  242   a(I)V
function a.ma_V_I(v0,v1)
  local v2,r0,r1
  if v0.a_AB ~= nil then goto L8 end
  do return end
  ::L8::
  if v0.a_AAImage ~= nil then goto L16 end
  do return end
  ::L16::
  if v0.a_AAImage[v1] ~= nil then goto L26 end
  do return end
  ::L26::
  v2 = 0
  ::L28::
  if v2 >= v0.a_AAImage[v1].n then goto L54 end
  v0.a_AAImage[v1][v2] = nil
  v2 = v2 + 1
  goto L28
  ::L54::
  v0.a_AAImage[v1] = nil
  r0 = v0
  r1 = r0
  r0.a_I = bit.tobit(r1.a_I - 1)
  do return end
end

-- a.java  257   toString()Ljava/lang/String;
function a.toString(v0)
  local v1,v2,v3,r0,r1
  P.initString({})
  v1 = nil
  v2 = 0
  v3 = 0
  ::L12::
  if v3 >= P.div(v0.a_AB.n,2) then goto L61 end
  v2 = bit.tobit(v2 + bit.tobit(bit.tobit(2 * bit.band(v0.a_AB[bit.tobit(2 * v3)],255)) * bit.band(v0.a_AB[bit.tobit(bit.tobit(2 * v3) + 1)],255)))
  v3 = v3 + 1
  goto L12
  ::L61::
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,"raw/full:")
  r0 = P.append(r0,v0.g_AB.n)
  r0 = P.append(r0,"/")
  r0 = P.append(r0,v2)
  r0 = P.toString(r0)
  r1 = r0
  v1 = r1
  do return r0 end
end

-- a.java  269   a(II)I
function a.ma_I_I_I(v0,v1,v2)
  do return bit.band(v0.f_AB[bit.tobit(bit.tobit(bit.tobit(v0.b_AS[v1] + v2) * 5) + 1)],255) end
end

-- a.java  273   a(I)I
function a.ma_I_I(v0,v1)
  do return bit.band(v0.e_AB[v1],255) end
end

-- a.java  277   b(I)I
function a.mb_I_I(v0,v1)
  do return bit.band(v0.b_AB[v1],255) end
end

-- a.java  281   a(Ljava/lang/String;)I
function a.ma_I_String(v0,v1)
  local v2,v3,v4,r0
  v2 = 1
  r0 = P.length(v1)
  v3 = r0
  r0 = P.indexOf(v1,10)
  v4 = r0
  ::L15::
  if v4 == -1 then goto L51 end
  v2 = v2 + 1
  if v4 >= bit.tobit(v3 - 1) then goto L45 end
  r0 = P.indexOf(v1,10,bit.tobit(v4 + 1))
  goto L46
  ::L45::
  r0 = -1
  ::L46::
  v4 = r0
  goto L15
  ::L51::
  do return bit.tobit(bit.tobit(v0.e_I * bit.tobit(v2 - 1)) + bit.tobit(v0.a_AB[1] * v2)) end
end
end
