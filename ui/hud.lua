return function(P)
local a,g,i=P.a,P.g,P.i

-- i.java  5622   a()V
function i.ma_V(v0)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[18],v0.a_Graphics,0,223,308,0,0,0)
  do return end
end

-- i.java  5626   b()V
function i.mb_V(v0)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[18],v0.a_Graphics,3,2,308,0,0,0)
  do return end
end

-- i.java  5630   ao()V
function i.mao_V(v0)
  local v1,v2,r0,r1
  r0 = v0.a_Graphics
  r1 = r0
  v1 = r1
  P.setColor(r0,0)
  P.fillRect(v1,0,0,240,320)
  r0 = P.div(bit.tobit(bit.tobit(v0.bs_I + 1) * 230),v0.br_I)
  r1 = r0
  v2 = r1
  if r0 <= 230 then goto L49 end
  v2 = 230
  ::L49::
  P.setColor(v1,13540096)
  P.fillRect(v0.a_Graphics,5,310,v2,6)
  P.setColor(v1,16554500)
  P.drawRoundRect(v0.a_Graphics,4,309,231,6,2,2)
  i.a_ALa[41].b_I = 0
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[37],120,293,1)
  do return end
end

-- i.java  5647   ap()V
function i.map_V(v0)
  local r0
  r0 = v0.i_B
  if r0 == 1 then goto L49 end
  if r0 == 2 then goto L40 end
  if r0 == 3 then goto L54 end
  if r0 == 4 then goto L59 end
  if r0 == 5 then goto L64 end
  goto L68
  ::L40::
  i.max_V(v0)
  i.maq_V(v0)
  do return end
  ::L49::
  i.mav_V(v0)
  do return end
  ::L54::
  i.mas_V(v0)
  do return end
  ::L59::
  i.mau_V(v0)
  do return end
  ::L64::
  i.mar_V(v0)
  ::L68::
  do return end
end

-- i.java  5667   aq()V
function i.maq_V(v0)
  local v1,r0,r1,r2,r3
  if bit.tobit(v0.cameraX + P.viewWidth) <= 1440 then goto L103 end
  if bit.tobit(v0.cameraY + 320) <= 48 then goto L103 end
  if i.a_ALa[10] ~= nil then goto L49 end
  r0,r1,r2,r3 = i.a_ALa,10,"/mmv.f",0
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L49::
  v1 = i.a_ALa[10]
  r0 = i.md_Z_I_I(v0,60,3)
  if r0 ~= 0 then goto L76 end
  r0 = i.md_Z_I_I(v0,61,3)
  if r0 == 0 then goto L103 end
  ::L76::
  a.ma_V_Graphics_I_I_I_I_I_I(v1,v0.a_Graphics,1,bit.tobit(1440 - v0.cameraX),bit.tobit(48 - v0.cameraY),0,0,0)
  ::L103::
  if v0.playerX <= 55 then goto L131 end
  if v0.c_Z == 0 then goto L131 end
  g.ma_V_Graphics(i.a_ALg[0],v0.a_Graphics)
  ::L131::
  do return end
end

-- i.java  5684   d(Ljavax/microedition/lcdui/Graphics;)V
function i.md_V_Graphics(v0,v1)
  local r0,r1,r2,r3
  if i.a_ALa[10] ~= nil then goto L22 end
  r0,r1,r2,r3 = i.a_ALa,10,"/mmv.f",0
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L22::
  if v0.bG_I < 60 then goto L96 end
  if v0.bG_I >= 65 then goto L96 end
  if v0.bH_I < 2 then goto L96 end
  if v0.bH_I >= 7 then goto L96 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[10],v1,bit.tobit(bit.tobit(bit.tobit(4 + bit.tobit(bit.tobit(v0.bH_I - 2) * 5)) + v0.bG_I) - 60),v0.bx_I,v0.by_I,0,0,0)
  ::L96::
  do return end
end

-- i.java  5694   ar()V
function i.mar_V(v0)
  local v1,v2,v3,r0,r1,r2,r3,r4,r5
  if v0.bossState == -1 then goto L133 end
  r0 = i.a_ALg[5]
  r1 = r0
  v1 = r1
  r0.a_I = bit.tobit(v0.ai_I - v0.cameraX)
  v1.b_I = bit.tobit(504 - v0.cameraY)
  g.ma_V(v1)
  g.ma_V_Graphics(v1,v0.a_Graphics)
  if v0.bossState ~= 12 then goto L133 end
  v2 = bit.tobit(bit.tobit(v0.ai_I - v0.cameraX) + math.fmod(bit.tobit(i.tick * v0.bossTimer),48))
  v3 = bit.tobit(i.a_ALg[5].b_I + 24)
  r0,r1,r2,r3,r4,r5 = i.a_ALa[7],v0.a_Graphics,0,i.tick,i.a_ALa[7],1
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),v2,v3,0,0,0)
  i.mk_V_I_I(v0,v2,v3)
  ::L133::
  do return end
end

-- i.java  5710   as()V
function i.mas_V(v0)
  local v1,v2,r0,r1,r2,r3,r4,r5
  if v0.i_B ~= 3 then goto L91 end
  if P.compare(i.tick,(v0.m_J + 80)) < 0 then goto L91 end
  v1 = 14
  ::L27::
  if v1 > 21 then goto L86 end
  i.params[v1][15] = 0
  i.layer[v1][15] = -1
  i.tiles[v1][15] = P.byte(44)
  i.offsets[v1][15] = P.byte(0)
  i.dirty[v1][15] = P.byte(24)
  v1 = v1 + 1
  goto L27
  ::L86::
  v0.m_J = 0
  ::L91::
  if v0.bossState == 15 then goto L260 end
  if bit.tobit(bit.tobit(v0.cameraX + P.viewWidth) + 48) < v0.ah_I then goto L178 end
  if bit.tobit(bit.tobit(v0.cameraY + 320) + 48) < 504 then goto L178 end
  r0 = i.a_ALg[5]
  r1 = r0
  v1 = r1
  r0.a_I = bit.tobit(v0.ah_I - v0.cameraX)
  v1.b_I = bit.tobit(504 - v0.cameraY)
  g.ma_V(v1)
  g.ma_V_Graphics(v1,v0.a_Graphics)
  ::L178::
  if v0.bossState ~= 12 then goto L260 end
  v1 = bit.tobit(bit.tobit(v0.ah_I - v0.cameraX) + math.fmod(bit.tobit(i.tick * v0.bossTimer),48))
  v2 = bit.tobit(i.a_ALg[5].b_I + 24)
  r0,r1,r2,r3,r4,r5 = i.a_ALa[7],v0.a_Graphics,0,i.tick,i.a_ALa[7],0
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),v1,v2,0,0,0)
  i.mk_V_I_I(v0,v1,v2)
  ::L260::
  do return end
end

-- i.java  5741   at()V
function i.mat_V(v0)
  local v1,v2,v3,v4,r0,r1,r2,r3,r4,r5
  v1 = v0.a_Graphics
  v2 = i.a_ALg[5]
  if v0.bossState ~= 7 then goto L99 end
  v3 = bit.tobit(v2.a_I + math.fmod(bit.tobit(i.tick * v0.bossTimer),48))
  v4 = v2.b_I
  if v0.H_I ~= 10 then goto L60 end
  v4 = bit.tobit(v4 - 144)
  ::L60::
  r0,r1,r2,r3,r4,r5 = i.a_ALa[7],v1,1,i.tick,i.a_ALa[7],1
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),v3,v4,0,0,0)
  i.mk_V_I_I(v0,v3,v4)
  do return end
  ::L99::
  if v0.bossState == 8 then goto L121 end
  if v0.bossState == 0 then goto L121 end
  i.ma_V_Graphics_I(v0,v1,3)
  ::L121::
  do return end
end

-- i.java  5760   a(Ljavax/microedition/lcdui/Graphics;I)V
function i.ma_V_Graphics_I(v0,v1,v2)
  local v3,v4,v5
  v3 = bit.tobit(bit.tobit(v2 * 14) + 2)
  v4 = bit.arshift(bit.tobit(240 - v3),1)
  if v0.bossHits <= 0 then goto L83 end
  P.setColor(v1,0)
  P.fillRect(v1,v4,5,v3,12)
  P.setColor(v1,3913615)
  v5 = 0
  ::L48::
  if v5 >= v0.bossHits then goto L83 end
  P.fillRect(v1,bit.tobit(bit.tobit(v4 + 2) + bit.tobit(v5 * 14)),7,12,8)
  v5 = v5 + 1
  goto L48
  ::L83::
  do return end
end

-- i.java  5774   au()V
function i.mau_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3,r4
  v1 = v0.a_Graphics
  v2 = i.a_ALg[5]
  v3 = i.a_ALg[4]
  r0 = v0.bossState
  if r0 == 1 then goto L80 end
  if r0 == 2 then goto L89 end
  if r0 == 3 then goto L94 end
  if r0 == 4 then goto L99 end
  if r0 == 5 then goto L113 end
  if r0 == 7 then goto L89 end
  if r0 == 9 then goto L133 end
  if r0 == 10 then goto L146 end
  if r0 == 11 then goto L159 end
  goto L172
  ::L80::
  r0 = bit.tobit(v0.bossTimer * 1)
  goto L175
  ::L89::
  r0 = 40
  goto L175
  ::L94::
  r0 = 40
  goto L175
  ::L99::
  r0 = bit.tobit(40 - bit.lshift(bit.tobit(v0.bossTimer * 2),1))
  goto L175
  ::L113::
  v4 = bit.tobit(15 + bit.tobit(v0.bossTimer * 18))
  v0.Y_Z = 0
  goto L177
  ::L133::
  r0 = bit.tobit(15 + bit.tobit(v0.bossTimer * 18))
  goto L175
  ::L146::
  r0 = bit.tobit(15 + bit.tobit(v0.bossTimer * 18))
  goto L175
  ::L159::
  r0 = bit.tobit(15 + bit.tobit(v0.bossTimer * 18))
  goto L175
  ::L172::
  r0 = -1000
  ::L175::
  v4 = r0
  ::L177::
  r0,r1,r2,r3 = v2,10,v0.ag_I,2
  if v0.ag_I <= 0 then goto L196 end
  r4 = 1
  goto L197
  ::L196::
  r4 = 0
  ::L197::
  r0.a_I = bit.tobit(bit.tobit(bit.tobit(r1 + bit.tobit(r2 * bit.tobit(r3 + r4))) * 24) - v0.cameraX)
  if v0.bossState ~= 5 then goto L259 end
  v5 = v2.b_I
  v2.b_I = bit.tobit(bit.tobit(bit.tobit(256 - v0.cameraY) - v0.I_I) - 15)
  r0 = i.mh_I(v0)
  if r0 ~= 3 then goto L274 end
  r0,r1 = v2,v5
  goto L271
  ::L259::
  r0,r1 = v2,bit.tobit(bit.tobit(256 - v4) - v0.cameraY)
  ::L271::
  r0.b_I = r1
  ::L274::
  g.ma_V_Graphics(v2,v1)
  if v0.i_Z == 0 then goto L320 end
  v3.b_I = bit.tobit(96 - v0.cameraY)
  r0,r1 = v3,v0
  r1 = i.mg_I(r1)
  r0.a_I = bit.tobit(bit.tobit(bit.tobit(r1 + 1) * 24) - v0.cameraX)
  g.ma_V_Graphics(v3,v1)
  ::L320::
  v5 = 0
  ::L323::
  if v5 >= 3 then goto L410 end
  r0,r1 = v5,2
  if v5 <= 0 then goto L341 end
  r2 = 1
  goto L342
  ::L341::
  r2 = 0
  ::L342::
  r0 = bit.tobit(bit.tobit(bit.tobit(bit.tobit(r0 * bit.tobit(r1 + r2)) + 10) * 24) - v0.cameraX)
  r1 = r0
  v6 = r1
  if r0 >= P.viewWidth then goto L404 end
  if v6 <= -48 then goto L404 end
  if v0.cameraY <= -80 then goto L404 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[40],v1,1,v6,bit.tobit(216 - v0.cameraY),0,0,0)
  ::L404::
  v5 = v5 + 1
  goto L323
  ::L410::
  do return end
end
end
