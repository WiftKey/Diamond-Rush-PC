return function(P)
local a,i=P.a,P.i

-- i.java  3289   a(Ljavax/microedition/lcdui/Graphics;)V
function i.renderState(v0,v1)
  local r0,r1,r2,r3
  v0.a_Graphics = v1
  P.setClip(v0.a_Graphics,0,0,240,320)
  r0 = i.state
  if r0 == 0 then goto L438 end
  if r0 == 1 then goto L424 end
  if r0 == 2 then goto L321 end
  if r0 == 3 then goto L438 end
  if r0 == 4 then goto L258 end
  if r0 == 5 then goto L328 end
  if r0 == 7 then goto L265 end
  if r0 == 8 then goto L410 end
  if r0 == 9 then goto L410 end
  if r0 == 10 then goto L246 end
  if r0 == 12 then goto L431 end
  if r0 == 15 then goto L441 end
  if r0 == 16 then goto L637 end
  if r0 == 17 then goto L239 end
  if r0 == 18 then goto L448 end
  if r0 == 20 then goto L208 end
  if r0 == 21 then goto L410 end
  if r0 == 22 then goto L194 end
  if r0 == 24 then goto L180 end
  if r0 == 25 then goto L521 end
  if r0 == 26 then goto L528 end
  if r0 == 27 then goto L531 end
  if r0 == 28 then goto L397 end
  if r0 == 29 then goto L644 end
  if r0 == 30 then goto L272 end
  if r0 == 31 then goto L538 end
  if r0 == 33 then goto L201 end
  if r0 == 34 then goto L187 end
  if r0 == 35 then goto L410 end
  goto L648
  ::L180::
  i.mR_V(v0)
  goto L648
  ::L187::
  i.mS_V(v0)
  goto L648
  ::L194::
  i.mcI_V(v0)
  goto L648
  ::L201::
  i.mO_V(v0)
  goto L648
  ::L208::
  i.ma_V_Graphics_La_String_I_I_I_I_Z(v0.a_Graphics,i.a_ALa[41],i.a_AString[48],120,180,3,20,1)
  goto L648
  ::L239::
  i.mbg_V(v0)
  goto L648
  ::L246::
  r0 = i.ma_Z_Graphics(v0,v0.a_Graphics)
  goto L648
  ::L258::
  i.mT_V(v0)
  goto L648
  ::L265::
  i.man_V(v0)
  goto L648
  ::L272::
  i.mb_V_Graphics_Z(v0,v0.a_Graphics,1)
  if math.fmod(i.tick,20) < 10 then goto L648 end
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[82],120,250,17)
  goto L648
  ::L321::
  i.man_V(v0)
  goto L648
  ::L328::
  if v0.Q_Z ~= 0 then goto L373 end
  P.setClip(v0.a_Graphics,0,293,240,27)
  i.mao_V(v0)
  P.setClip(v0.a_Graphics,0,0,240,320)
  goto L377
  ::L373::
  i.mao_V(v0)
  ::L377::
  if i.f_AB == nil then goto L648 end
  if v0.Q_Z == 0 then goto L648 end
  i.mcr_V(v0)
  goto L648
  ::L397::
  v0.br_I = 11
  i.mao_V(v0)
  goto L648
  ::L410::
  i.mao_V(v0)
  goto L648
  ::L424::
  i.drawWorld(v0)
  goto L648
  ::L431::
  i.mU_V(v0)
  goto L648
  ::L438::
  goto L648
  ::L441::
  i.mcv_V(v0)
  goto L648
  ::L448::
  i.mcF_V(v0)
  v0.aw_Z = 1
  i.state = 25
  v0.ep_I = v0.c_I
  r0,r1 = v0,{}
  r2 = r1
  r3 = i.a_AString[110]
  P.initStringBuffer(r2,r3)
  r2 = ""
  r1 = P.append(r1,r2)
  r2,r3 = i.i_AB,4
  r2 = i.ma_I_AB_I(r2,r3)
  r1 = P.append(r1,r2)
  r2 = ""
  r1 = P.append(r1,r2)
  r2 = i.a_AString[109]
  r1 = P.append(r1,r2)
  r1 = P.toString(r1)
  r0.f_String = r1
  ::L521::
  i.mcG_V(v0)
  goto L648
  ::L528::
  goto L648
  ::L531::
  i.mQ_V(v0)
  goto L648
  ::L538::
  if v0.P_Z == 0 then goto L648 end
  v0.P_Z = 0
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  i.a_ALa[41].e_I = 5
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.a_AString
  if v0.N_Z == 0 then goto L608 end
  r3 = 69
  goto L610
  ::L608::
  r3 = 68
  ::L610::
  r2,r3 = r2[r3],220
  r2 = i.ma_String_String_I(r2,r3)
  a.mb_V_Graphics_String_I_I_I(r0,r1,r2,120,160,3)
  i.mb_V(v0)
  i.ma_V(v0)
  goto L648
  ::L637::
  i.mao_V(v0)
  goto L648
  ::L644::
  i.mP_V(v0)
  ::L648::
  -- Display notifications in the composited layer, outside the scaled artwork.
  if i.state~=15 and i.state~=25 and i.state~=27 then i.mcK_V(v0) end
  do return end
end

-- i.java  3411   O()V
function i.mO_V(v0)
  local v1,r0,r1,r2
  if v0.aw_Z == 0 then goto L198 end
  P.setColor(v0.a_Graphics,0)
  P.setClip(v0.a_Graphics,0,0,240,320)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  i.a_ALa[41].e_I = 3
  r0 = {}
  r1 = r0
  r2 = i.a_AString[4]
  P.initStringBuffer(r1,r2)
  r0 = P.append(r0,"\n\n")
  r0 = P.append(r0,i.a_AString[103])
  r0 = P.append(r0,"\n")
  r0 = P.append(r0,i.a_AString[104])
  r0 = P.append(r0,"\n")
  r0 = P.append(r0,i.a_AString[105])
  r0 = P.append(r0,"\n\n")
  r0 = P.append(r0,i.a_AString[106])
  r0 = P.append(r0,"\n\n")
  r0 = P.append(r0,i.a_AString[107])
  r0 = P.append(r0,"\n\n")
  r0 = P.append(r0,i.a_AString[108])
  r0 = P.toString(r0)
  r1 = r0
  v1 = r1
  r0 = i.ma_String_String_I(r0,235)
  v1 = r0
  a.mb_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,v1,120,10,17)
  i.ma_V(v0)
  v0.aw_Z = 0
  ::L198::
  do return end
end

-- i.java  3439   a(Ljavax/microedition/lcdui/Graphics;ZII)V
function i.ma_V_Graphics_Z_I_I(v0,v1,v2,v3,v4)
  local v5,v6,v7,v8,v9,v10,v11
  P.setClip(v1,0,0,240,320)
  v5 = 0
  v6 = 0
  if v3 ~= 0 then goto L27 end
  if v4 == 0 then goto L33 end
  ::L27::
  v5 = v5 + -24
  v6 = v6 + -24
  ::L33::
  if i.state==27 or i.state==29 then
    -- The tiled seal background is now painted once at window size.
    love.graphics.setCanvas(v1.target.tex)
    love.graphics.setScissor()
    love.graphics.clear(0,0,0,0)
    goto L94
  end
  v9 = v6
  v10 = 0
  ::L40::
  if v9 >= 320 then goto L94 end
  v11 = v5
  ::L52::
  if v11 >= 240 then goto L88 end
  P.drawImage(v1,i.a_AAImage[8][0],bit.tobit(v11 + v3),bit.tobit(v9 + v4),0)
  v11 = v11 + 24
  goto L52
  ::L88::
  v9 = v9 + 24
  goto L40
  ::L94::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[10],v1,0,bit.tobit(v0.o_I + v3),bit.tobit(v0.p_I + v4),0,0,0)
  if v2 == 0 then goto L178 end
  v9 = 0
  ::L128::
  if v9 >= 320 then goto L178 end
  v10 = 0
  ::L139::
  if v10 >= 240 then goto L172 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v1,16,v10,v9,0,0,0)
  v10 = v10 + 24
  goto L139
  ::L172::
  v9 = v9 + 24
  goto L128
  ::L178::
  do return end
end

-- i.java  3466   a(Ljavax/microedition/lcdui/Graphics;Z)V
function i.ma_V_Graphics_Z(v0,v1,v2)
  i.ma_V_Graphics_Z_I_I(v0,v1,v2,0,0)
  do return end
end
end
