return function(P)
local a=P.a

-- a.java  0   <init>()V
function a.init(v0)
  v0.e_I = 0
  do return end
end

-- a.java  30   a([BI)V
function a.ma_V_AB_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,r0,r1,r2,r3,r4
  v2 = v2 + 1
  v2 = v2 + 1
  v3 = 0
  v2 = v2 + 1
  v2 = v2 + 1
  v2 = v2 + 1
  v2 = v2 + 1
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  r0 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  r1 = r0
  v5 = r1
  if r0 <= 0 then goto L87 end
  v0.a_AB = P.array(0,bit.lshift(v5,1))
  P.arraycopy(v1,v2,v0.a_AB,0,v0.a_AB.n)
  v2 = bit.tobit(v2 + v0.a_AB.n)
  ::L87::
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  r0 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  r1 = r0
  v6 = r1
  if r0 <= 0 then goto L151 end
  v0.d_AB = P.array(0,bit.lshift(v6,2))
  P.arraycopy(v1,v2,v0.d_AB,0,v0.d_AB.n)
  v2 = bit.tobit(v2 + v0.d_AB.n)
  ::L151::
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  r0 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  r1 = r0
  v7 = r1
  if r0 <= 0 then goto L305 end
  v0.b_AB = P.array(0,v7)
  v0.a_AS = P.array(0,v7)
  v8 = 0
  ::L201::
  if v8 >= v7 then goto L262 end
  r0,r1,r2,r3 = v0.b_AB,v8,v1,v2
  v2 = v2 + 1
  r0[r1] = P.byte(r2[r3])
  v2 = v2 + 1
  r0,r1,r2,r3 = v0.a_AS,v8,v1,v2
  v2 = v2 + 1
  r2,r3,r4 = bit.band(r2[r3],255),v1,v2
  v2 = v2 + 1
  r0[r1] = P.short(P.short(bit.tobit(r2 + bit.lshift(bit.band(r3[r4],255),8))))
  v8 = v8 + 1
  goto L201
  ::L262::
  v8 = bit.lshift(v7,2)
  v0.c_AB = P.array(0,v8)
  v9 = 0
  ::L279::
  if v9 >= v8 then goto L305 end
  r0,r1,r2,r3 = v0.c_AB,v9,v1,v2
  v2 = v2 + 1
  r0[r1] = P.byte(r2[r3])
  v9 = v9 + 1
  goto L279
  ::L305::
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  r0 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  r1 = r0
  v8 = r1
  if r0 <= 0 then goto L369 end
  v0.f_AB = P.array(0,bit.tobit(v8 * 5))
  P.arraycopy(v1,v2,v0.f_AB,0,v0.f_AB.n)
  v2 = bit.tobit(v2 + v0.f_AB.n)
  ::L369::
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  r0 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  r1 = r0
  v9 = r1
  if r0 <= 0 then goto L480 end
  v0.e_AB = P.array(0,v9)
  v0.b_AS = P.array(0,v9)
  v10 = 0
  ::L419::
  if v10 >= v9 then goto L480 end
  r0,r1,r2,r3 = v0.e_AB,v10,v1,v2
  v2 = v2 + 1
  r0[r1] = P.byte(r2[r3])
  v2 = v2 + 1
  r0,r1,r2,r3 = v0.b_AS,v10,v1,v2
  v2 = v2 + 1
  r2,r3,r4 = bit.band(r2[r3],255),v1,v2
  v2 = v2 + 1
  r0[r1] = P.short(P.short(bit.tobit(r2 + bit.lshift(bit.band(r3[r4],255),8))))
  v10 = v10 + 1
  goto L419
  ::L480::
  if v5 > 0 then goto L489 end
  do return end
  ::L489::
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  v10 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  r0,r1,r2 = v0,v1,v2
  v2 = v2 + 1
  r0.a_I = bit.band(r1[r2],255)
  r0,r1 = v1,v2
  v2 = v2 + 1
  v11 = bit.band(r0[r1],255)
  v0.b_AAI = P.array(nil,16)
  v12 = 0
  ::L554::
  if v12 >= v0.a_I then goto L1079 end
  v0.b_AAI[v12] = P.array(0,v11)
  r0 = v10
  if r0 == -30584 then goto L620 end
  if r0 == 17476 then goto L725 end
  if r0 == 21781 then goto L864 end
  if r0 == 25861 then goto L971 end
  goto L1073
  ::L620::
  v13 = 0
  ::L623::
  if v13 >= v11 then goto L1073 end
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v14 = r1
  r1,r2 = v1,v2
  v2 = v2 + 1
  r0 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8))
  r1 = r0
  v14 = r1
  r1,r2 = v1,v2
  v2 = v2 + 1
  r0 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),16))
  r1 = r0
  v14 = r1
  r1,r2 = v1,v2
  v2 = v2 + 1
  r0 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),24))
  r1 = r0
  v14 = r1
  if bit.band(r0,-16777216) == -16777216 then goto L707 end
  v0.a_Z = 1
  ::L707::
  v0.b_AAI[v12][v13] = v14
  v13 = v13 + 1
  goto L623
  ::L725::
  v13 = 0
  ::L728::
  if v13 >= v11 then goto L1073 end
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v14 = r1
  r1,r2 = v1,v2
  v2 = v2 + 1
  r0 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8))
  r1 = r0
  v14 = r1
  if bit.band(r0,61440) == 61440 then goto L778 end
  v0.a_Z = 1
  ::L778::
  v0.b_AAI[v12][v13] = bit.bor(bit.bor(bit.bor(bit.bor(bit.bor(bit.bor(bit.bor(bit.lshift(bit.band(v14,61440),16),bit.lshift(bit.band(v14,61440),12)),bit.lshift(bit.band(v14,3840),12)),bit.lshift(bit.band(v14,3840),8)),bit.lshift(bit.band(v14,240),8)),bit.lshift(bit.band(v14,240),4)),bit.lshift(bit.band(v14,15),4)),bit.band(v14,15))
  v13 = v13 + 1
  goto L728
  ::L864::
  v13 = 0
  ::L867::
  if v13 >= v11 then goto L1073 end
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v14 = r1
  r1,r2 = v1,v2
  v2 = v2 + 1
  v14 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8))
  v15 = -16777216
  if bit.band(v14,32768) == 32768 then goto L925 end
  v15 = 0
  v0.a_Z = 1
  ::L925::
  v0.b_AAI[v12][v13] = bit.bor(bit.bor(bit.bor(v15,bit.lshift(bit.band(v14,31744),9)),bit.lshift(bit.band(v14,992),6)),bit.lshift(bit.band(v14,31),3))
  v13 = v13 + 1
  goto L867
  ::L971::
  v13 = 0
  ::L974::
  if v13 >= v11 then goto L1073 end
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v14 = r1
  r1,r2 = v1,v2
  v2 = v2 + 1
  v14 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8))
  v15 = -16777216
  if v14 ~= 63519 then goto L1029 end
  v15 = 0
  v0.a_Z = 1
  ::L1029::
  v0.b_AAI[v12][v13] = bit.bor(bit.bor(bit.bor(v15,bit.lshift(bit.band(v14,63488),8)),bit.lshift(bit.band(v14,2016),5)),bit.lshift(bit.band(v14,31),3))
  v13 = v13 + 1
  goto L974
  ::L1073::
  v12 = v12 + 1
  goto L554
  ::L1079::
  r0,r1,r2 = v0,v1,v2
  v2 = v2 + 1
  r1,r2,r3 = bit.band(r1[r2],255),v1,v2
  v2 = v2 + 1
  r0.a_S = P.short(bit.tobit(r1 + bit.lshift(bit.band(r2[r3],255),8)))
  if v5 <= 0 then goto L1273 end
  v0.c_AS = P.array(0,v5)
  v12 = 0
  v13 = v2
  v14 = 0
  ::L1130::
  if v14 >= v5 then goto L1196 end
  r0,r1 = v1,v13
  v13 = v13 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v13
  v13 = v13 + 1
  v15 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  v0.c_AS[v14] = P.short(P.short(v12))
  v13 = bit.tobit(v13 + v15)
  v12 = bit.tobit(v12 + v15)
  v14 = v14 + 1
  goto L1130
  ::L1196::
  v0.g_AB = P.array(0,v12)
  v14 = 0
  ::L1207::
  if v14 >= v5 then goto L1273 end
  r0,r1 = v1,v2
  v2 = v2 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v1,v2
  v2 = v2 + 1
  v15 = P.short(bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)))
  P.arraycopy(v1,v2,v0.g_AB,bit.band(v0.c_AS[v14],65535),v15)
  v2 = bit.tobit(v2 + v15)
  v14 = v14 + 1
  goto L1207
  ::L1273::
  do return end
end

-- a.java  0   <clinit>()V
function a.boot()
  a.a_AI = P.array(0,4096)
  a.f_I = -1
  a.g_I = -1
  do return end
end
end
