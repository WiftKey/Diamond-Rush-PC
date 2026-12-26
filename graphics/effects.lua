return function(P)
local a,g,i=P.a,P.g,P.i

-- i.java  6752   aM()V
function i.maM_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3,r4
  v1 = -1
  v2 = 3
  r0 = i.params[v0.bG_I][v0.bH_I]
  r1 = r0
  v3 = r1
  if bit.band(r0,7) ~= 3 then goto L30 end
  v1 = 1
  v2 = 0
  ::L30::
  if bit.band(v3,8) ~= 0 then goto L50 end
  v4 = v0.aJ_I
  r0 = v0.aI_I
  goto L60
  ::L50::
  v4 = v0.aL_I
  r0 = v0.aK_I
  ::L60::
  v5 = r0
  v6 = 0
  ::L65::
  if v6 >= v4 then goto L121 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[11],v0.a_Graphics,bit.tobit(v2 + bit.tobit(v6 * v1)),bit.tobit(v0.bx_I + 3),bit.tobit(v0.by_I + bit.tobit(v1 * bit.tobit(v5 - bit.tobit(v6 * 24)))),0,0,0)
  v6 = v6 + 1
  goto L65
  ::L121::
  if v1 ~= 1 then goto L168 end
  r0,r1,r2,r3,r4 = i.a_ALa[42],v0.a_Graphics,bit.tobit(i.tiles[v0.bG_I][bit.tobit(v0.bH_I - 1)] - 80),v0.bx_I,bit.tobit(v0.by_I - 24)
  goto L207
  ::L168::
  r0,r1,r2,r3,r4 = i.a_ALa[42],v0.a_Graphics,bit.tobit(i.tiles[v0.bG_I][bit.tobit(v0.bH_I + 1)] - 80),v0.bx_I,bit.tobit(v0.by_I + 24)
  ::L207::
  a.ma_V_Graphics_I_I_I_I_I_I(r0,r1,r2,r3,r4,0,0,0)
  do return end
end

-- i.java  6799   aN()V
function i.maN_V(v0)
  local v1,v2,v3,v4,v5,r0,r1,r2,r3,r4
  v1 = i.a_ALg[0]
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  v1.b_I = 136
  v3 = 0
  if i.tick <= 30 then goto L194 end
  v1.a_I = 139
  g.ma_V_I(v1,1)
  r0 = bit.tobit(bit.tobit(i.tick - 30) * 4)
  r1 = r0
  v4 = r1
  if r0 <= 29 then goto L159 end
  v4 = 29
  if i.tick >= 42 then goto L130 end
  v5 = bit.tobit(42 - i.tick)
  v3 = bit.tobit(0 + math.fmod(bit.tobit(v5 * v5),bit.tobit(bit.arshift(v5,1) + 1)))
  r0,r1,r2,r3,r4 = v1.a_La,v0.a_Graphics,10,138,bit.tobit(136 + v3)
  goto L145
  ::L130::
  r0,r1,r2,r3,r4 = v1.a_La,v0.a_Graphics,4,138,136
  ::L145::
  a.ma_V_Graphics_I_I_I_I_I_I(r0,r1,r2,r3,r4,0,0,0)
  v1.g_I = 0
  goto L181
  ::L159::
  a.ma_V_Graphics_I_I_I_I_I_I(v1.a_La,v0.a_Graphics,10,138,136,0,0,0)
  ::L181::
  v1.b_I = bit.tobit(136 + v4)
  goto L208
  ::L194::
  v1.a_I = bit.tobit(bit.tobit(bit.tobit(i.tick * 4) - 1) + 18)
  ::L208::
  r0 = v1
  r1 = r0
  r0.b_I = bit.tobit(r1.b_I + v3)
  g.ma_V_Graphics(v1,v0.a_Graphics)
  a.ma_V_Graphics_I_I_I_I_I_I(v1.a_La,v0.a_Graphics,5,138,bit.tobit(160 + v3),0,0,0)
  do return end
end

-- i.java  6848   a(Ljavax/microedition/lcdui/Graphics;III[Ljavax/microedition/lcdui/Image;I)V
function i.ma_V_Graphics_I_I_I_Image_I(v0,v1,v2,v3,v4,v5)
  local v6,v7,r0,r1
  if v3 ~= 0 then goto L29 end
  v7 = i.a_ALa[0].a_AAImage[0][0]
  P.drawImage(v0,v7,v1,v2,24)
  do return end
  ::L29::
  if v3 <= 0 then goto L74 end
  v6 = math.fmod(v3,10)
  v3 = P.div(v3,10)
  v7 = v4[bit.tobit(v6 + v5)]
  r0,r1 = v1,v7
  r1 = P.getWidth(r1)
  v1 = bit.tobit(r0 - r1)
  P.drawImage(v0,v7,v1,v2,0)
  goto L29
  ::L74::
  do return end
end

-- i.java  6863   a(Ljavax/microedition/lcdui/Graphics;IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V
function i.ma_V_Graphics_I_I_String_Image_I(v0,v1,v2,v3,v4,v5)
  local v6,v7,v8,r0,r1
  r0 = P.length(v3)
  v8 = bit.tobit(r0 - 1)
  ::L8::
  if v8 < 0 then goto L73 end
  r0 = P.charAt(v3,v8)
  r1 = r0
  v7 = r1
  if r0 ~= 47 then goto L31 end
  v7 = 58
  ::L31::
  v7 = P.char(bit.tobit(v7 - 48))
  v6 = v4[bit.tobit(v7 + v5)]
  P.drawImage(v0,v6,v1,v2,24)
  r0,r1 = v1,v6
  r1 = P.getWidth(r1)
  v1 = bit.tobit(r0 - r1)
  v8 = v8 + -1
  goto L8
  ::L73::
  do return end
end

-- i.java  6877   b()Z
function i.mb_Z(v0)
  if v0.playerX <= 0 then goto L42 end
  if v0.playerX >= bit.tobit(v0.mapWidth - 1) then goto L42 end
  if v0.playerY <= 0 then goto L42 end
  if v0.playerY >= bit.tobit(v0.mapHeight - 1) then goto L42 end
  do return 1 end
  ::L42::
  do return 0 end
end
end
