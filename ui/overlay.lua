return function(P)
local i=P.i

-- i.java  18350   cE()V
function i.mcE_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  v0.dX_I = -1
  if v0.ab_Z ~= 0 then goto L19 end
  v0.levelId = i.eb_I
  ::L19::
  v0.ab_Z = 0
  v1 = 0
  ::L26::
  if v1 >= 12 then goto L168 end
  v2 = 0
  ::L34::
  if v2 >= 12 then goto L162 end
  r0 = i.a_AAJ[v1][v2]
  r1 = r0
  v3 = r1
  if P.compare(r0,0) ~= 0 then goto L57 end
  goto L156
  ::L57::
  r0 = i.ma_I_J_B_B(v3,6,5)
  v5 = r0
  r0 = i.ma_B_I_I(v0,v0.worldId,v5)
  if bit.band(r0,64) == 0 then goto L86 end
  r0 = 1
  goto L87
  ::L86::
  r0 = 0
  ::L87::
  r1 = r0
  v6 = r1
  if r0 ~= 0 then goto L98 end
  if v5 ~= 0 then goto L105 end
  ::L98::
  r0,r1,r2,r3 = v0,v1,v2,0
  goto L109
  ::L105::
  r0,r1,r2,r3 = v0,v1,v2,1
  ::L109::
  i.ma_V_I_I_I_B_B(r0,r1,r2,r3,0,3)
  if v5 ~= v0.levelId then goto L133 end
  v0.dX_I = v1
  v0.dY_I = v2
  ::L133::
  if v5 ~= i.eb_I then goto L151 end
  v0.dZ_I = v1
  v0.ea_I = v2
  ::L151::
  v0.ap_Z = 0
  ::L156::
  v2 = v2 + 1
  goto L34
  ::L162::
  v1 = v1 + 1
  goto L26
  ::L168::
  do return end
end

-- i.java  18396   cF()V
function i.mcF_V(v0)
  local r0,r1,r2,r3
  r0,r1,r2,r3 = i.a_ALa,17,"/ms.f",0
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  i.maO_V(v0)
  do return end
end

-- i.java  18401   a(Ljavax/microedition/lcdui/Graphics;IIIIII)V
function i.ma_V_Graphics_I_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6)
  local v7,v8,v9,v10,v11,r0
  r0 = P.getClipX(v0)
  v7 = r0
  r0 = P.getClipY(v0)
  v8 = r0
  r0 = P.getClipWidth(v0)
  v9 = r0
  r0 = P.getClipHeight(v0)
  v10 = r0
  P.setClip(v0,v1,v2,v3,v4)
  P.setColor(v0,v5)
  P.fillRect(v0,v1,v2,v3,v4)
  P.setClip(v0,bit.tobit(v1 - 3),v2,bit.tobit(v3 + 6),v4)
  v11 = v2
  ::L65::
  if v11 > bit.tobit(v2 + v4) then goto L117 end
  P.drawImage(v0,i.b_AAImage[v6][7],v1,v11,24)
  P.drawImage(v0,i.b_AAImage[v6][5],bit.tobit(v1 + v3),v11,20)
  v11 = v11 + 8
  goto L65
  ::L117::
  P.setClip(v0,v1,bit.tobit(v2 - 3),v3,bit.tobit(v4 + 6))
  v11 = v1
  ::L134::
  if v11 > bit.tobit(v1 + v3) then goto L186 end
  P.drawImage(v0,i.b_AAImage[v6][4],v11,v2,36)
  P.drawImage(v0,i.b_AAImage[v6][6],v11,bit.tobit(v2 + v4),20)
  v11 = v11 + 8
  goto L134
  ::L186::
  P.setClip(v0,bit.tobit(v1 - 3),bit.tobit(v2 - 3),bit.tobit(v3 + 6),bit.tobit(v4 + 6))
  P.drawImage(v0,i.b_AAImage[v6][0],v1,v2,40)
  P.drawImage(v0,i.b_AAImage[v6][1],bit.tobit(v1 + v3),v2,36)
  P.drawImage(v0,i.b_AAImage[v6][2],v1,bit.tobit(v2 + v4),24)
  P.drawImage(v0,i.b_AAImage[v6][3],bit.tobit(v1 + v3),bit.tobit(v2 + v4),20)
  P.setClip(v0,v7,v8,v9,v10)
  do return end
end

-- i.java  18431   a(Ljavax/microedition/lcdui/Graphics;IIIIIIII)V
function i.ma_V_Graphics_I_I_I_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6,v7,v8)
  local v9,v10,v11,v12,r0
  r0 = P.getClipX(v0)
  v9 = r0
  r0 = P.getClipY(v0)
  v10 = r0
  r0 = P.getClipWidth(v0)
  v11 = r0
  r0 = P.getClipHeight(v0)
  v12 = r0
  i.ma_V_Graphics_I_I_I_I_I_I(v0,v1,v2,v3,v4,v5,v6)
  i.ma_V_Graphics_I_I_I_I_I_I(v0,bit.tobit(v1 + 10),bit.tobit(bit.tobit(v2 - 3) - v8),v7,v8,v5,v6)
  P.setClip(v0,bit.tobit(bit.tobit(v1 + 10) - 3),bit.tobit(v2 - 3),bit.tobit(v7 + 6),3)
  P.setColor(v0,v5)
  P.fillRect(v0,bit.tobit(bit.tobit(v1 + 10) - 3),bit.tobit(v2 - 3),bit.tobit(v7 + 6),3)
  P.drawImage(v0,i.b_AAImage[v6][3],bit.tobit(v1 + 10),bit.tobit(v2 - 3),24)
  P.drawImage(v0,i.b_AAImage[v6][2],bit.tobit(bit.tobit(v1 + 10) + v7),bit.tobit(v2 - 3),20)
  P.setClip(v0,v9,v10,v11,v12)
  do return end
end
end
