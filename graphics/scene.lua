return function(P)
local a,i=P.a,P.i

-- i.java  3792   T()V
function i.mT_V(v0)
  i.man_V(v0)
  do return end
end

-- i.java  3796   b(Ljavax/microedition/lcdui/Graphics;Z)V
function i.mb_V_Graphics_Z(v0,v1,v2)
  P.drawImage(v1,i.b_Image,0,0,20)
  P.drawImage(v1,i.a_Image,0,0,20)
  if v2 == 0 then goto L40 end
  P.drawImage(v1,i.c_Image,120,319,33)
  ::L40::
  do return end
end

-- i.java  3804   U()V
function i.mU_V(v0)
  local v1,v2,r0,r1,r2,r3,r4,r5
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  r0 = i.a_ALa[41]
  r1 = r0
  v1 = r1
  a.ma_V_Graphics_String_I_I_I(r0,v0.a_Graphics,i.a_AString[35],120,50,17)
  if v0.i_B ~= 2 then goto L78 end
  r0,r1,r2,r3,r4,r5 = v1,v0.a_Graphics,i.a_AString[26],0,320,36
  goto L177
  ::L78::
  a.ma_V_Graphics_String_I_I_I(v1,v0.a_Graphics,i.a_AString[1],0,320,36)
  r0 = {}
  r1 = r0
  r2 = i.a_AString[111]
  P.initStringBuffer(r1,r2)
  r0 = P.append(r0,"")
  r1,r2 = i.i_AB,4
  r1 = i.ma_I_AB_I(r1,r2)
  if r1 >= 500 then goto L139 end
  r1,r2 = i.i_AB,4
  r1 = i.ma_I_AB_I(r1,r2)
  goto L142
  ::L139::
  r1 = 500
  ::L142::
  r0 = P.append(r0,r1)
  r0 = P.append(r0,"")
  r0 = P.append(r0,i.a_AString[109])
  r0 = P.toString(r0)
  v2 = r0
  r0,r1,r2,r3,r4,r5 = v1,v0.a_Graphics,v2,120,160,17
  ::L177::
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,r3,r4,r5)
  i.maz_V(v0)
  do return end
end

-- i.java  3837   b(Ljavax/microedition/lcdui/Graphics;)V
function i.mb_V_Graphics(v0,v1)
  local v2,v3,v4,v5,r0,r1,r2,r3,r4
  v2 = math.fmod(v0.cameraX,i.cC_I)
  v3 = math.fmod(v0.cameraY,i.cD_I)
  v4 = math.fmod(bit.tobit(v0.cameraX + P.viewWidth),i.cC_I)
  v5 = math.fmod(bit.tobit(v0.cameraY + P.viewHeight),i.cD_I)
  if v4 <= v2 then goto L81 end
  if v5 <= v3 then goto L66 end
  r0,r1,r2,r3,r4 = v1,v2,v3,0,0
  goto L157
  ::L66::
  i.ma_V_Graphics_I_I_I_I(v1,v2,v3,0,0)
  r0,r1,r2,r3 = v1,v2,0,0
  goto L151
  ::L81::
  if v5 <= v3 then goto L108 end
  i.ma_V_Graphics_I_I_I_I(v1,v2,v3,0,0)
  r0,r1,r2,r3,r4 = v1,0,v3,bit.tobit(P.viewWidth - v4),0
  goto L157
  ::L108::
  i.ma_V_Graphics_I_I_I_I(v1,v2,v3,0,0)
  i.ma_V_Graphics_I_I_I_I(v1,v2,0,0,bit.tobit(P.viewHeight - v5))
  i.ma_V_Graphics_I_I_I_I(v1,0,v3,bit.tobit(P.viewWidth - v4),0)
  r0,r1,r2,r3 = v1,0,0,bit.tobit(P.viewWidth - v4)
  ::L151::
  r4 = bit.tobit(P.viewHeight - v5)
  ::L157::
  i.ma_V_Graphics_I_I_I_I(r0,r1,r2,r3,r4)
  do return end
end

-- i.java  3889   a(Ljavax/microedition/lcdui/Graphics;IIII)V
function i.ma_V_Graphics_I_I_I_I(v0,v1,v2,v3,v4)
  P.drawImage(v0,i.d_Image,bit.tobit(v3 - v1),bit.tobit(v4 - v2),0)
  do return end
end

-- i.java  3893   V()V
function i.mV_V()
  local r0
  i.cC_I = (math.ceil((P.viewWidth or 240)/24)+1)*24
  i.cD_I = (P.viewHeight or 240)+24
  r0 = P.blank(i.cC_I,i.cD_I)
  i.d_Image = r0
  r0 = P.getGraphics(i.d_Image)
  i.b_Graphics = r0
  do return end
end

-- i.java  3900   b(II)V
function i.mb_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8,v9,v10,r0,r1
  v3 = bit.tobit(v0.cameraX - math.fmod(v0.cameraX,24))
  v4 = bit.tobit(v0.cameraY - math.fmod(v0.cameraY,24))
  v5 = bit.tobit(bit.tobit(bit.tobit(v0.cameraX + i.cC_I) - 24) - math.fmod(bit.tobit(bit.tobit(v0.cameraX + i.cC_I) - 24),24))
  v6 = bit.tobit(bit.tobit(bit.tobit(v0.cameraY + i.cD_I) - 24) - math.fmod(bit.tobit(bit.tobit(v0.cameraY + i.cD_I) - 24),24))
  v7 = bit.tobit(v1 * 24)
  v8 = bit.tobit(v2 * 24)
  if v7 < v3 then goto L204 end
  if v7 > v5 then goto L204 end
  if v8 < v4 then goto L204 end
  if v8 > v6 then goto L204 end
  v9 = bit.band(i.layer[v1][v2],255)
  r0 = i.tiles[v1][v2]
  r1 = r0
  v10 = r1
  if r0 >= 80 then goto L204 end
  if v9 == 4 then goto L170 end
  if v9 == 16 then goto L170 end
  if v9 ~= 15 then goto L177 end
  ::L170::
  i.mc_V_I_I(v0,v1,v2)
  do return end
  ::L177::
  P.drawImage(i.b_Graphics,i.a_AAImage[8][0],math.fmod(v7,i.cC_I),math.fmod(v8,i.cD_I),0)
  ::L204::
  do return end
end

-- i.java  3920   c(II)V
function i.mc_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,v7,v8
  v3 = bit.tobit(v0.cameraX - math.fmod(v0.cameraX,24))
  v4 = bit.tobit(v0.cameraY - math.fmod(v0.cameraY,24))
  v5 = bit.tobit(bit.tobit(bit.tobit(v0.cameraX + i.cC_I) - 24) - math.fmod(bit.tobit(bit.tobit(v0.cameraX + i.cC_I) - 24),24))
  v6 = bit.tobit(bit.tobit(bit.tobit(v0.cameraY + i.cD_I) - 24) - math.fmod(bit.tobit(bit.tobit(v0.cameraY + i.cD_I) - 24),24))
  v7 = bit.tobit(v1 * 24)
  v8 = bit.tobit(v2 * 24)
  if v7 < v3 then goto L135 end
  if v7 > v5 then goto L135 end
  if v8 < v4 then goto L135 end
  if v8 > v6 then goto L135 end
  i.ma_V_I_I_I_I_Z(v0,v7,v8,v7,v8,0)
  ::L135::
  do return end
end
end
