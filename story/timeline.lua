return function(P)
local a,c,i=P.a,P.c,P.i

-- c.java  642   a(I)V
function c.ma_V_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,v21,v22,v23,v24,v25,v26,v27,v28,v29,v30,v31,v32,v33,v34,v35,v36,v37,v38,r0,r1,r2,r3
  r0 = {}
  r1 = r0
  r2,r3 = c.b_String,v0.a_Li
  r3 = 0
  r2 = i.ma_AB_String_I(r2,r3)
  P.initByteArrayInputStream(r1,r2)
  v2 = r0
  v3 = P.array(0,4)
  r0 = P.read(v2,v3,0,2)
  v4 = 0
  ::L38::
  r0 = P.read(v2,v3,0,2)
  r0 = i.ma_I_AB_I(v3,0)
  r0 = P.short(r0)
  r1 = r0
  v5 = r1
  if r0 ~= v1 then goto L2040 end
  r0 = P.read(v2,v3,0,2)
  r0 = i.ma_I_AB_I(v3,0)
  v6 = P.short(r0)
  r0 = P.read(v2,v3,0,4)
  r0 = i.mb_I_AB_I(v3,0)
  r1 = r0
  v7 = r1
  v3 = P.array(0,r0)
  r0 = P.read(v2,v3)
  v2 = nil
  v4 = 1
  v8 = 0
  r0 = i.ma_I_AB_I(v3,0)
  v9 = P.short(r0)
  v8 = v8 + 2
  if v9 == 0 then goto L458 end
  v10 = P.array(0,v9)
  v11 = 0
  ::L137::
  if v11 >= v9 then goto L165 end
  r0,r1,r2,r3 = v10,v11,v3,v8
  r2 = i.ma_I_AB_I(r2,r3)
  r0[r1] = P.short(P.short(r2))
  v8 = v8 + 2
  v11 = v11 + 1
  goto L137
  ::L165::
  v13 = 1
  ::L168::
  if v13 >= v9 then goto L234 end
  v11 = v10[v13]
  r0 = v13
  ::L184::
  r1 = r0
  v12 = r1
  if r0 <= 0 then goto L221 end
  if v10[bit.tobit(v12 - 1)] <= v11 then goto L221 end
  v10[v12] = P.short(v10[bit.tobit(v12 - 1)])
  r0 = bit.tobit(v12 - 1)
  goto L184
  ::L221::
  v10[v12] = P.short(v11)
  v13 = v13 + 1
  goto L168
  ::L234::
  r0 = v0
  r0 = P.getResourceAsStream(r0,c.a_String)
  v13 = r0
  v14 = P.array(0,4)
  r0 = P.read(v13,v14,0,2)
  r0 = i.ma_I_AB_I(v14,0)
  v15 = P.short(r0)
  if c.a_ALa ~= nil then goto L284 end
  c.a_ALa = P.array(nil,v15)
  ::L284::
  v16 = 0
  ::L287::
  if v16 >= v9 then goto L453 end
  v17 = v10[v16]
  v18 = 0
  ::L304::
  if v18 ~= 0 then goto L447 end
  r0 = P.read(v13,v14,0,2)
  r0 = i.ma_I_AB_I(v14,0)
  v19 = P.short(r0)
  if v17 ~= v19 then goto L338 end
  v18 = 1
  ::L338::
  r0 = P.read(v13,v14,0,4)
  r0 = i.mb_I_AB_I(v14,0)
  v20 = r0
  if v18 ~= 0 then goto L382 end
  if c.a_ALa[v17] == nil then goto L382 end
  r0 = P.skip(v13,v20)
  goto L304
  ::L382::
  v14 = P.array(0,v20)
  r0 = P.read(v13,v14)
  r0,r1,r2 = c.a_ALa,v17,P.newa()
  r3 = r2
  a.init(r3)
  r0[r1] = r2
  a.ma_V_AB_I(c.a_ALa[v17],v14,0)
  a.ma_V_I_I_I_I(c.a_ALa[v17],0,0,-1,-1)
  c.a_ALa[v17].g_AB = nil
  goto L304
  ::L447::
  v16 = v16 + 1
  goto L287
  ::L453::
  ::L458::
  v10 = P.array(nil,v6)
  v11 = 0
  v12 = nil
  v13 = 0
  v14 = nil
  v15 = 0
  v16 = 0
  ::L486::
  if v16 < v6 then goto L498 end
  if v15 == 0 then goto L2031 end
  ::L498::
  if v15 ~= 0 then goto L510 end
  v14 = v10
  goto L520
  ::L510::
  v14 = v12
  v15 = v15 + -1
  v16 = v16 + -1
  ::L520::
  r0,r1 = v3,v8
  v8 = v8 + 1
  v17 = bit.band(r0[r1],255)
  v18 = nil
  r0 = v17
  if r0 == 0 then goto L1790 end
  if r0 == 1 then goto L1156 end
  if r0 == 2 then goto L1579 end
  if r0 == 4 then goto L997 end
  if r0 == 5 then goto L1438 end
  if r0 == 6 then goto L1251 end
  if r0 == 7 then goto L1150 end
  if r0 == 9 then goto L1693 end
  if r0 == 10 then goto L1762 end
  if r0 == 11 then goto L806 end
  if r0 == 12 then goto L854 end
  if r0 == 13 then goto L902 end
  if r0 == 14 then goto L991 end
  if r0 == 15 then goto L991 end
  if r0 == 16 then goto L751 end
  if r0 == 17 then goto L751 end
  if r0 == 18 then goto L664 end
  if r0 == 25 then goto L1346 end
  if r0 == 26 then goto L1278 end
  if r0 == 27 then goto L1508 end
  goto L1813
  ::L664::
  r0,r1 = v3,v8
  v8 = v8 + 1
  v19 = P.short(bit.band(r0[r1],255))
  r0,r1 = v3,v8
  v8 = v8 + 1
  r0,r1,r2 = bit.band(r0[r1],255),v3,v8
  v8 = v8 + 1
  r0,r1,r2 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),8)),v3,v8
  v8 = v8 + 1
  v20 = bit.tobit(r0 + bit.lshift(bit.band(r1[r2],255),16))
  r0 = P.array(0,8)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v19)
  c.ma_V_AB_I_I(v18,3,v20)
  v18[7] = P.byte(0)
  goto L1813
  ::L751::
  r0 = i.ma_I_AB_I(v3,v8)
  v21 = P.short(r0)
  v8 = v8 + 2
  r0,r1 = v3,v8
  v8 = v8 + 1
  v19 = P.short(bit.band(r0[r1],255))
  r0 = P.array(0,6)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v21)
  c.ma_V_AB_I_S(v18,4,v19)
  v18[5] = P.byte(0)
  goto L1813
  ::L806::
  r0 = i.ma_I_AB_I(v3,v8)
  v21 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v22 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,6)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v21)
  c.ma_V_AB_I_S(v18,4,v22)
  goto L1813
  ::L854::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,6)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  goto L1813
  ::L902::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v25 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,12)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  c.ma_V_AB_I_S(v18,6,v25)
  c.ma_V_AB_I_S(v18,8,10000)
  c.ma_V_AB_I_S(v18,10,10000)
  goto L1813
  ::L991::
  r0 = P.array(0,2)
  goto L1811
  ::L997::
  r0 = i.ma_I_AB_I(v3,v8)
  v26 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v27 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v28 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v29 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v30 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v21 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v25 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,16)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v26)
  c.ma_V_AB_I_S(v18,4,v27)
  c.ma_V_AB_I_S(v18,6,v28)
  c.ma_V_AB_I_S(v18,8,v29)
  c.ma_V_AB_I_S(v18,10,v30)
  c.ma_V_AB_I_S(v18,12,v21)
  c.ma_V_AB_I_S(v18,14,v25)
  goto L1813
  ::L1150::
  r0 = P.array(0,2)
  goto L1811
  ::L1156::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(bit.tobit(r0 * 24))
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(bit.tobit(r0 * 24))
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v25 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,12)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  c.ma_V_AB_I_S(v18,6,v25)
  c.ma_V_AB_I_S(v18,8,10000)
  c.ma_V_AB_I_S(v18,10,10000)
  goto L1813
  ::L1251::
  r0 = i.mb_I_AB_I(v3,v8)
  v31 = r0
  v8 = v8 + 4
  r0 = P.array(0,6)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_I(r0,2,v31)
  goto L1813
  ::L1278::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0 = i.mb_I_AB_I(v3,v8)
  v32 = r0
  v8 = v8 + 4
  r0 = P.array(0,10)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  c.ma_V_AB_I_I(v18,6,v32)
  goto L1813
  ::L1346::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0,r1 = v3,v8
  v8 = v8 + 1
  v33 = P.short(bit.band(r0[r1],255))
  r0,r1 = v3,v8
  v8 = v8 + 1
  v34 = P.short(bit.band(r0[r1],255))
  r0 = P.array(0,8)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  v18[6] = P.byte(P.byte(v33))
  v18[7] = P.byte(P.byte(v34))
  goto L1813
  ::L1438::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0,r1 = v3,v8
  v8 = v8 + 1
  v33 = P.short(bit.band(r0[r1],255))
  r0 = P.array(0,7)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  v18[6] = P.byte(P.byte(v33))
  goto L1813
  ::L1508::
  r0 = i.ma_I_AB_I(v3,v8)
  v35 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,bit.tobit(8 + v35))
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v35)
  c.ma_V_AB_I_S(v18,4,10000)
  v18[6] = P.byte(0)
  v18[7] = P.byte(0)
  P.arraycopy(v3,v8,v18,8,v35)
  v8 = bit.tobit(v8 + v35)
  goto L1813
  ::L1579::
  r0,r1 = v3,v8
  v8 = v8 + 1
  v36 = P.short(bit.band(r0[r1],255))
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v35 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,bit.tobit(11 + v35))
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v35)
  c.ma_V_AB_I_S(v18,4,10000)
  c.ma_V_AB_I_S(v18,6,v24)
  v18[8] = P.byte(P.byte(v36))
  v18[9] = P.byte(0)
  v18[10] = P.byte(0)
  P.arraycopy(v3,v8,v18,11,v35)
  v8 = bit.tobit(v8 + v35)
  goto L1813
  ::L1693::
  r0 = i.ma_I_AB_I(v3,v8)
  v23 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v24 = P.short(r0)
  v8 = v8 + 2
  r0 = i.ma_I_AB_I(v3,v8)
  v37 = P.short(r0)
  v8 = v8 + 2
  r0 = P.array(0,8)
  r1 = r0
  v18 = r1
  c.ma_V_AB_I_S(r0,2,v23)
  c.ma_V_AB_I_S(v18,4,v24)
  c.ma_V_AB_I_S(v18,6,v37)
  goto L1813
  ::L1762::
  r0,r1 = v3,v8
  v8 = v8 + 1
  v38 = P.short(bit.band(r0[r1],255))
  r0 = P.array(0,3)
  r1 = r0
  v18 = r1
  r0[2] = P.byte(P.byte(v38))
  goto L1813
  ::L1790::
  r0,r1 = v3,v8
  v8 = v8 + 1
  r0 = P.short(bit.band(r0[r1],255))
  r1 = r0
  v15 = r1
  v12 = P.array(nil,r0)
  r0 = nil
  ::L1811::
  v18 = r0
  ::L1813::
  if v18 == nil then goto L1864 end
  v18[0] = P.byte(P.byte(bit.band(v17,255)))
  v18[1] = P.byte(0)
  if v14 ~= v12 then goto L1854 end
  v14[v13] = v18
  v13 = v13 + 1
  goto L1864
  ::L1854::
  v14[v11] = v18
  v11 = v11 + 1
  ::L1864::
  if v14 ~= v12 then goto L2025 end
  if v15 ~= 0 then goto L2025 end
  v19 = 0
  v20 = 0
  ::L1882::
  if v20 >= v12.n then goto L1907 end
  v19 = bit.tobit(v19 + v12[v20].n)
  v20 = v20 + 1
  goto L1882
  ::L1907::
  r0 = P.array(0,bit.tobit(bit.tobit(2 + bit.tobit(v12.n * 4)) + v19))
  r1 = r0
  v18 = r1
  r0[0] = P.byte(0)
  v18[1] = P.byte(P.byte(v12.n))
  v20 = bit.tobit(2 + bit.tobit(v12.n * 4))
  v21 = 0
  ::L1945::
  if v21 >= v12.n then goto L2006 end
  c.ma_V_AB_I_I(v18,bit.tobit(2 + bit.tobit(v21 * 4)),v12[v21].n)
  P.arraycopy(v12[v21],0,v18,v20,v12[v21].n)
  v20 = bit.tobit(v20 + v12[v21].n)
  v21 = v21 + 1
  goto L1945
  ::L2006::
  v10[v11] = v18
  v13 = 0
  v12 = nil
  v11 = v11 + 1
  ::L2025::
  v16 = v16 + 1
  goto L486
  ::L2031::
  v0.a_AAB = v10
  goto L2071
  ::L2040::
  r0 = P.skip(v2,2)
  r0 = P.read(v2,v3,0,4)
  r0 = i.mb_I_AB_I(v3,0)
  v6 = r0
  r0 = P.skip(v2,v6)
  ::L2071::
  if v4 == 0 then goto L38 end
  do return end
end
end
