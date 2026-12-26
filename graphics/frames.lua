return function(P)
local a=P.a

-- a.java  292   a(Ljavax/microedition/lcdui/Graphics;IIIIIII)V
function a.ma_V_Graphics_I_I_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6,v7,v8)
  local v9,v10,r0
  v9 = bit.tobit(bit.tobit(v0.b_AS[v2] + v3) * 5)
  v10 = bit.band(v0.f_AB[v9],255)
  if bit.band(v6,32) == 0 then goto L105 end
  if bit.band(v6,1) == 0 then goto L55 end
  r0 = bit.tobit(v7 + v0.f_AB[bit.tobit(v9 + 2)])
  goto L67
  ::L55::
  r0 = bit.tobit(v7 - v0.f_AB[bit.tobit(v9 + 2)])
  ::L67::
  v7 = r0
  if bit.band(v6,2) == 0 then goto L91 end
  r0 = bit.tobit(v8 + v0.f_AB[bit.tobit(v9 + 3)])
  goto L103
  ::L91::
  r0 = bit.tobit(v8 - v0.f_AB[bit.tobit(v9 + 3)])
  ::L103::
  v8 = r0
  ::L105::
  a.ma_V_Graphics_I_I_I_I_I_I(v0,v1,v10,bit.tobit(v4 - v7),bit.tobit(v5 - v8),bit.bxor(v6,bit.band(v0.f_AB[bit.tobit(v9 + 4)],15)),v7,v8)
  do return end
end

-- a.java  303   a(Ljavax/microedition/lcdui/Graphics;IIIIII)V
function a.ma_V_Graphics_I_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6,v7)
  local v8,v9
  v8 = bit.band(v0.b_AB[v2],255)
  v9 = 0
  ::L15::
  if v9 >= v8 then goto L41 end
  a.ma_V_Graphics_I_I_I_I_I(v0,v1,v2,v9,v3,v4,v5)
  v9 = v9 + 1
  goto L15
  ::L41::
  do return end
end

-- a.java  311   a(Ljavax/microedition/lcdui/Graphics;IIIII)V
function a.ma_V_Graphics_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6)
  local v7,v8,v9,r0
  v7 = bit.lshift(bit.tobit(v0.a_AS[v2] + v3),2)
  v8 = bit.band(v0.d_AB[bit.tobit(v7 + 3)],255)
  v9 = bit.band(v0.d_AB[v7],255)
  if bit.band(v6,1) == 0 then goto L62 end
  r0 = bit.tobit(v4 - v0.d_AB[bit.tobit(v7 + 1)])
  goto L74
  ::L62::
  r0 = bit.tobit(v4 + v0.d_AB[bit.tobit(v7 + 1)])
  ::L74::
  v4 = r0
  if bit.band(v6,2) == 0 then goto L98 end
  r0 = bit.tobit(v5 - v0.d_AB[bit.tobit(v7 + 2)])
  goto L110
  ::L98::
  r0 = bit.tobit(v5 + v0.d_AB[bit.tobit(v7 + 2)])
  ::L110::
  v5 = r0
  if bit.band(v6,1) == 0 then goto L137 end
  v4 = bit.tobit(v4 - bit.band(v0.a_AB[bit.lshift(v9,1)],255))
  ::L137::
  if bit.band(v6,2) == 0 then goto L164 end
  v5 = bit.tobit(v5 - bit.band(v0.a_AB[bit.tobit(bit.lshift(v9,1) + 1)],255))
  ::L164::
  a.ma_V_Graphics_I_I_I_I(v0,v1,v9,v4,v5,bit.bxor(v6,bit.band(v8,15)))
  do return end
end

-- a.java  328   a(Ljavax/microedition/lcdui/Graphics;IIII)V
function a.ma_V_Graphics_I_I_I_I(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,v9,v10,r0,r1,r2,r3,r4,r5,r6
  v6 = bit.lshift(v2,1)
  v7 = bit.band(v0.a_AB[v6],255)
  v8 = bit.band(v0.a_AB[bit.tobit(v6 + 1)],255)
  if v7 <= 0 then goto L43 end
  if v8 > 0 then goto L44 end
  ::L43::
  do return end
  ::L44::
  v9 = nil
  if v0.a_AAImage == nil then goto L79 end
  if v0.a_AAImage[v0.b_I] == nil then goto L79 end
  v9 = v0.a_AAImage[v0.b_I][v2]
  ::L79::
  if v9 ~= nil then goto L111 end
  r0 = a.ma_AI_I(v0,v2)
  r1 = r0
  v10 = r1
  if r0 ~= nil then goto L96 end
  do return end
  ::L96::
  r0 = P.createRGBImage(v10,v7,v8,v0.a_Z)
  v9 = r0
  ::L111::
  r0 = P.getWidth(v9)
  v7 = r0
  r0 = P.getHeight(v9)
  v8 = r0
  if bit.band(v5,1) == 0 then goto L165 end
  if bit.band(v5,2) == 0 then goto L152 end
  r0,r1,r2,r3,r4,r5,r6 = v1,v9,0,0,v7,v8,3
  goto L195
  ::L152::
  r0,r1,r2,r3,r4,r5,r6 = v1,v9,0,0,v7,v8,2
  goto L195
  ::L165::
  if bit.band(v5,2) == 0 then goto L185 end
  r0,r1,r2,r3,r4,r5,r6 = v1,v9,0,0,v7,v8,1
  goto L195
  ::L185::
  r0,r1,r2,r3,r4,r5,r6 = v1,v9,0,0,v7,v8,0
  ::L195::
  P.drawRegion(r0,r1,r2,r3,r4,r5,r6,v3,v4,0)
  do return end
end
end
