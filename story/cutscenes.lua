return function(P)
local a,c,i=P.a,P.c,P.i

-- c.java  26   <init>(Li;)V
function c.init_Li(v0,v1)
  v0.a_AAB = nil
  v0.a_I = 0
  v0.a_AB = nil
  v0.a_Z = 0
  v0.c_I = 0
  v0.d_I = 0
  v0.e_I = 0
  v0.f_I = 0
  v0.g_I = -1
  v0.b_Z = 0
  v0.a_Li = nil
  v0.a_AS = P.array(0,16)
  v0.a_Li = v1
  do return end
end

-- c.java  30   a(Ljavax/microedition/lcdui/Graphics;[BI)V
function c.ma_V_Graphics_AB_I(v0,v1,v2,v3)
  local v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,v17,v18,v19,v20,v21,v22,v23,v24,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9
  if v2 ~= nil then goto L5 end
  do return end
  ::L5::
  r0 = v2[bit.tobit(v3 + 0)]
  r1 = r0
  v13 = r1
  if r0 == 1 then goto L271 end
  if r0 == 2 then goto L1098 end
  if r0 == 4 then goto L773 end
  if r0 == 12 then goto L149 end
  if r0 == 13 then goto L643 end
  if r0 == 18 then goto L80 end
  if r0 == 27 then goto L925 end
  goto L1314
  ::L80::
  if v2[bit.tobit(v3 + 7)] == 0 then goto L1314 end
  v14 = bit.tobit(bit.tobit(bit.band(v2[bit.tobit(v3 + 3)],255) + bit.lshift(bit.band(v2[bit.tobit(bit.tobit(v3 + 3) + 1)],255),8)) + bit.lshift(bit.band(v2[bit.tobit(bit.tobit(v3 + 3) + 2)],255),16))
  -- A scripted colour flash must reach the edges of the widescreen view.
  P.setColor(v1,v14)
  v1.sceneColor=v1.c
  P.fillRect(v1,0,0,240,320)
  do return end
  ::L149::
  v14 = v0.b_I
  P.setColor(v1,16777215)
  if v14 <= 5 then goto L170 end
  v14 = 5
  ::L170::
  v15 = bit.tobit(v0.a_Li.playerX * 24)
  v16 = bit.tobit(v0.a_Li.playerY * 24)
  v17 = v0.c_I
  v18 = v0.d_I
  P.fillRect(v1,P.div(bit.tobit(bit.tobit(bit.tobit(v15 - v0.a_Li.cameraX) * bit.tobit(5 - v14)) + bit.tobit(v17 * v14)),5),P.div(bit.tobit(bit.tobit(bit.tobit(v16 - v0.a_Li.cameraY) * bit.tobit(5 - v14)) + bit.tobit(v18 * v14)),5),P.div(bit.tobit(102 * v14),5),P.div(bit.tobit(38 * v14),5))
  do return end
  ::L271::
  v14 = v0.b_I
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 2))
  v4 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 4))
  v5 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 6))
  v10 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 8))
  v6 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 10))
  v7 = P.short(r0)
  if v6 ~= 10000 then goto L348 end
  v6 = P.short(v0.a_Li.at_I)
  ::L348::
  if v7 ~= 10000 then goto L366 end
  v7 = P.short(v0.a_Li.au_I)
  ::L366::
  if v14 <= v10 then goto L377 end
  v14 = v10
  ::L377::
  v4 = P.short(bit.tobit(v4 - 108))
  v5 = P.short(bit.tobit(v5 - 108))
  v0.a_Li.at_I = P.short(P.div(bit.tobit(bit.tobit(v4 * v14) + bit.tobit(v6 * bit.tobit(v10 - v14))),v10))
  v0.a_Li.au_I = P.short(P.div(bit.tobit(bit.tobit(v5 * v14) + bit.tobit(v7 * bit.tobit(v10 - v14))),v10))
  v19 = bit.tobit(bit.tobit(v0.a_Li.mapWidth * 24) - 240)
  v20 = bit.tobit(bit.tobit(bit.tobit(v0.a_Li.mapHeight * 24) - 320) + 80)
  if v0.a_Li.at_I <= v19 then goto L499 end
  r0,r1 = v0.a_Li,v19
  goto L514
  ::L499::
  if v0.a_Li.at_I >= 0 then goto L517 end
  r0,r1 = v0.a_Li,0
  ::L514::
  r0.at_I = r1
  ::L517::
  if v0.a_Li.au_I <= v20 then goto L538 end
  r0,r1 = v0.a_Li,v20
  goto L553
  ::L538::
  if v0.a_Li.au_I >= 0 then goto L556 end
  r0,r1 = v0.a_Li,0
  ::L553::
  r0.au_I = r1
  ::L556::
  v0.a_Li.cameraX = v0.a_Li.at_I
  v0.a_Li.cameraY = v0.a_Li.au_I
  if v0.a_Li.cameraX <= v19 then goto L610 end
  r0 = v0.a_Li
  r1 = r0
  r0.cameraX = bit.tobit(r1.cameraX - v19)
  ::L610::
  if v0.a_Li.cameraY <= v20 then goto L632 end
  v0.a_Li.cameraY = v20
  do return end
  ::L632::
  if v0.a_Li.cameraY >= 0 then goto L1314 end
  do return end
  ::L643::
  v14 = v0.b_I
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 2))
  v4 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 4))
  v5 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 6))
  v10 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 8))
  v6 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 10))
  v7 = P.short(r0)
  if v14 <= v10 then goto L713 end
  v14 = v10
  ::L713::
  v17 = P.short(P.div(bit.tobit(bit.tobit(v4 * v14) + bit.tobit(v6 * bit.tobit(v10 - v14))),v10))
  v18 = P.short(P.div(bit.tobit(bit.tobit(v5 * v14) + bit.tobit(v7 * bit.tobit(v10 - v14))),v10))
  if v13 ~= 13 then goto L1314 end
  v0.c_I = v17
  v0.d_I = v18
  do return end
  ::L773::
  v14 = v0.b_I
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 2))
  v6 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 4))
  v7 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 6))
  v4 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 6))
  v5 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 14))
  v10 = P.short(r0)
  if v14 <= v10 then goto L843 end
  v14 = v10
  ::L843::
  v8 = P.short(P.div(bit.tobit(bit.tobit(v4 * v14) + bit.tobit(v6 * bit.tobit(v10 - v14))),v10))
  v9 = P.short(P.div(bit.tobit(bit.tobit(v5 * v14) + bit.tobit(v7 * bit.tobit(v10 - v14))),v10))
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 10))
  v11 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 12))
  v12 = P.short(r0)
  a.ma_V_Graphics_I_I_I_I_I_I(c.a_ALa[v11],v1,v12,v8,v9,0,0,0)
  do return end
  ::L925::
  i.a_ALa[41].e_I = 2
  v21 = bit.band(v2[bit.tobit(v3 + 6)],255)
  r0,r1,r2,r3,r4,r5,r6,r7,r8,r9 = v1,6,229,226,35,73,1,i.a_ALa[41],i.a_AString[70],0
  r7 = i.ma_I_La_String_I(r7,r8,r9)
  if P.settings.language=="ru" then r7=59 end
  i.ma_V_Graphics_I_I_I_I_I_I_I_I(r0,r1,r2,r3,r4,r5,r6,bit.tobit(r7 + 10),15)
  v22 = nil
  r0 = {}
  r1 = r0
  r2,r3,r4,r5 = v2,bit.tobit(v3 + 8),v2,bit.tobit(v3 + 2)
  r4 = i.ma_I_AB_I(r4,r5)
  r4,r5 = P.short(r4),"ISO-8859-1"
  P.initString(r1,r2,r3,r4,r5)
  v22 = r0
  goto L1016
  ::L1016::
  c.ma_V_String_I(v0,v22,196)
  c.ma_V_Graphics_String_I_I_I_I(v0,v1,v22,22,231,v21,bit.tobit(v21 + 2))
  if P.settings.language=="ru" then
    P.drawImage(v1,require("graphics.letters").image(P,"Подсказка"),19,214,0)
  else
    a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v1,i.a_AString[70],19,211,20)
  end
  if math.fmod(P.div(i.frames,2),4) >= 2 then goto L1314 end
  require("ui.key_prompt").advance(P,v1,230,212)
  do return end
  ::L1098::
  i.a_ALa[41].e_I = 2
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 6))
  v9 = P.short(r0)
  r0 = i.ma_I_AB_I(v2,bit.tobit(v3 + 4))
  r0 = P.short(r0)
  r1 = r0
  v8 = r1
  if r0 ~= 10000 then goto L1141 end
  v8 = -240
  ::L1141::
  v23 = bit.band(v2[bit.tobit(v3 + 8)],255)
  v21 = bit.band(v2[bit.tobit(v3 + 9)],255)
  r0,r1 = v23,i.a_ALa[41]
  r1 = i.ma_I_La(r1)
  v24 = bit.tobit(bit.tobit(bit.tobit(r0 * r1) + 4) - 2)
  i.ma_V_Graphics_I_I_I_I_I_I(v1,v8,v9,226,v24,73,0)
  v22 = nil
  r0 = {}
  r1 = r0
  r2,r3,r4,r5 = v2,bit.tobit(v3 + 11),v2,bit.tobit(v3 + 2)
  r4 = i.ma_I_AB_I(r4,r5)
  r4,r5 = P.short(r4),"ISO-8859-1"
  P.initString(r1,r2,r3,r4,r5)
  v22 = r0
  goto L1230
  ::L1230::
  c.ma_V_String_I(v0,v22,222)
  c.ma_V_Graphics_String_I_I_I_I(v0,v1,v22,bit.tobit(v8 + 2),bit.tobit(v9 + 2),v21,bit.tobit(v21 + v23))
  if math.fmod(P.div(i.frames,2),4) >= 2 then goto L1302 end
  require("ui.key_prompt").advance(P,v1,v8+226,v9+v24)
  ::L1302::
  P.setClip(v1,0,0,240,320)
  ::L1314::
  do return end
end

-- c.java  0   <clinit>()V
function c.boot()
  c.a_J = 1000
  c.a_String = "/demoSpr.bin"
  c.b_String = "/demo.f"
  c.a_ALa = nil
  do return end
end
end
