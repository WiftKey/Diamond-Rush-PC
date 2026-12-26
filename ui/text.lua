return function(P)
local a,i=P.a,P.i

-- i.java  17014   a(Ljavax/microedition/lcdui/Graphics;La;Ljava/lang/String;IIIIZ)V
function i.ma_V_Graphics_La_String_I_I_I_I_Z(v0,v1,v2,v3,v4,v5,v6,v7)
  local v8,v9,v10,v11,r0,r1,r2
  v1.e_I = v6
  if P.settings.language=="ru" then
    require("localization.captions").notice(P,v0,v2,v3,v4,v5)
    return
  end
  r0 = P.endsWith(v2,"\n")
  if r0 == 0 then goto L28 end
  r0,r1,r2 = v2,0,v2
  r2 = P.length(r2)
  r0 = P.substring(r0,r1,bit.tobit(r2 - 1))
  v2 = r0
  ::L28::
  r0 = i.ma_String_String_I(v2,230)
  v2 = r0
  r0,r1 = v1,v2
  if v7 == 0 then goto L47 end
  r2 = -1
  goto L48
  ::L47::
  r2 = 0
  ::L48::
  r0 = i.ma_I_La_String_I(r0,r1,r2)
  v8 = r0
  r0 = a.ma_I_String(v1,v2)
  v9 = r0
  v10 = v3
  v11 = v4
  if bit.band(v5,32) == 0 then goto L82 end
  r0,r1 = v11,v9
  goto L95
  ::L82::
  if bit.band(v5,2) == 0 then goto L98 end
  r0,r1 = v11,bit.arshift(v9,1)
  ::L95::
  v11 = bit.tobit(r0 - r1)
  ::L98::
  if bit.band(v5,8) == 0 then goto L113 end
  r0,r1 = v10,v8
  goto L126
  ::L113::
  if bit.band(v5,1) == 0 then goto L129 end
  r0,r1 = v10,bit.arshift(v8,1)
  ::L126::
  v10 = bit.tobit(r0 - r1)
  ::L129::
  P.setColor(v0,798521)
  P.fillRoundRect(v0,bit.tobit(v10 - 5),bit.tobit(v11 - 5),bit.tobit(v8 + 10),bit.tobit(v9 + 10),10,10)
  P.setColor(v0,13540096)
  P.drawRoundRect(v0,bit.tobit(v10 - 5),bit.tobit(v11 - 5),bit.tobit(v8 + 10),bit.tobit(v9 + 10),10,10)
  a.mb_V_Graphics_String_I_I_I(v1,v0,v2,v3,v4,v5)
  do return end
end

-- i.java  17072   a(Ljavax/microedition/lcdui/Graphics;[BLa;IIILa;II)I
function i.ma_I_Graphics_AB_La_I_I_I_La_I_I(v0,v1,v2,v3,v4,v5,v6,v7,v8,v9)
  local v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,v21,v22,v23,r0,r1,r2
  v10 = 0
  v6 = bit.tobit(v6 - v3.d_AB[2])
  v11 = bit.tobit(v3.e_I + bit.band(v3.a_AB[1],255))
  v12 = 0
  v13 = v6
  if v6 == -1 then goto L48 end
  r0 = 1
  goto L49
  ::L48::
  r0 = 0
  ::L49::
  v14 = r0
  v15 = v3.b_I
  v16 = v4
  v17 = 1
  v18 = v4
  v19 = 0
  v21 = v4
  ::L75::
  if v21 > bit.tobit(v4 + v5) then goto L561 end
  v22 = 10
  if v21 >= bit.tobit(v4 + v5) then goto L109 end
  v22 = bit.band(v2[v21],255)
  ::L109::
  if v17 == 0 then goto L140 end
  if v12 <= v9 then goto L140 end
  v12 = v19
  v2[v18] = P.byte(10)
  v21 = bit.tobit(v18 - 1)
  goto L555
  ::L140::
  if v22 ~= 10 then goto L231 end
  if v17 == 0 then goto L178 end
  if v14 == 0 then goto L178 end
  v12 = bit.tobit(120 - bit.arshift(v12,1))
  v21 = bit.tobit(v16 - 1)
  v10 = 0
  goto L211
  ::L178::
  v12 = 0
  v16 = bit.tobit(v21 + 1)
  v13 = bit.tobit(v13 + v11)
  v11 = bit.tobit(v3.e_I + bit.band(v3.a_AB[1],255))
  ::L211::
  if v14 == 0 then goto L555 end
  if v17 ~= 0 then goto L225 end
  r0 = 1
  goto L226
  ::L225::
  r0 = 0
  ::L226::
  v17 = r0
  goto L555
  ::L231::
  if v22 <= 32 then goto L335 end
  if v22 ~= 64 then goto L327 end
  if v7 == nil then goto L327 end
  if v17 ~= 0 then goto L280 end
  if v14 == 0 then goto L280 end
  a.ma_V_Graphics_I_I_I_I_I_I(v7,v1,v2[bit.tobit(v10 + v8)],v12,v13,0,0,0)
  ::L280::
  r0,r1,r2 = v12,v7,v2[bit.tobit(v10 + v8)]
  r1 = i.mc_I_La_I(r1,r2)
  v12 = bit.tobit(r0 + r1)
  r0 = i.mb_I_La_I(v7,v2[bit.tobit(v10 + v8)])
  r1 = r0
  v23 = r1
  if r0 <= v11 then goto L321 end
  v11 = v23
  ::L321::
  v10 = v10 + 1
  goto L555
  ::L327::
  r0,r1 = a.h_AB,v22
  goto L397
  ::L335::
  if v22 ~= 32 then goto L365 end
  v18 = v21
  v19 = v12
  r0,r1 = v12,bit.band(v3.a_AB[0],255)
  goto L545
  ::L365::
  if v22 ~= 1 then goto L385 end
  v21 = v21 + 1
  v3.b_I = v2[v21]
  goto L555
  ::L385::
  if v22 ~= 2 then goto L555 end
  v21 = v21 + 1
  r0,r1 = v2,v21
  ::L397::
  r0 = bit.band(r0[r1],255)
  r1 = r0
  v22 = r1
  r1,r2 = v3,0
  r1 = a.mb_I_I(r1,r2)
  if r0 < r1 then goto L480 end
  r0,r1,r2 = v22,v3,0
  r1 = a.mb_I_I(r1,r2)
  v23 = bit.tobit(r0 - r1)
  if v17 ~= 0 then goto L447 end
  if v14 == 0 then goto L447 end
  a.ma_V_Graphics_I_I_I_I_I_I(v3,v1,v23,v12,v13,0,0,0)
  ::L447::
  r0,r1,r2 = v12,bit.band(v3.c_AB[bit.tobit(bit.lshift(v23,2) + 2)],255),bit.band(v3.c_AB[bit.lshift(v23,2)],255)
  goto L544
  ::L480::
  v23 = bit.lshift(bit.band(v3.d_AB[bit.lshift(v22,2)],255),1)
  if v17 ~= 0 then goto L520 end
  if v14 == 0 then goto L520 end
  a.ma_V_Graphics_I_I_I_I_I(v3,v1,0,v22,v12,v13,0)
  ::L520::
  r0,r1,r2 = v12,bit.band(v3.a_AB[v23],255),v3.d_AB[bit.tobit(bit.lshift(v22,2) + 1)]
  ::L544::
  r1 = bit.tobit(r1 - r2)
  ::L545::
  v12 = bit.tobit(r0 + bit.tobit(r1 + v3.d_AB[1]))
  ::L555::
  v21 = v21 + 1
  goto L75
  ::L561::
  v3.b_I = v15
  do return bit.tobit(v13 - v6) end
end
end
