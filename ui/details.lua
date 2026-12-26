return function(P)
local a,i=P.a,P.i

-- i.java  17791   cA()V
function i.mcA_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,r0,r1,r2,r3
  v0.dN_I = 0
  r0 = i.ma_B_I_I(v0,v0.worldId,bit.tobit(v0.levelId + 1))
  if bit.band(r0,2) == 0 then goto L36 end
  if bit.tobit(v0.levelId + 1) == i.eb_I then goto L46 end
  ::L36::
  if v0.levelId ~= i.eb_I then goto L56 end
  ::L46::
  v0.ar_Z = 0
  v0.as_Z = 1
  ::L56::
  v1 = 0
  ::L58::
  if v1 >= 12 then goto L539 end
  v2 = 0
  ::L66::
  if v2 >= 12 then goto L533 end
  v3 = i.a_AAJ[v1][v2]
  v5 = 0
  if P.compare(v3,0) == 0 then goto L527 end
  r0 = i.ma_I_J_B_B(v3,3,3)
  v6 = r0
  r0 = i.ma_I_J_B_B(v3,6,5)
  v7 = r0
  if v0.as_Z ~= 0 then goto L130 end
  if v7 ~= i.eb_I then goto L130 end
  if v7 == 0 then goto L130 end
  r0 = 1
  goto L136
  ::L130::
  r0 = i.ma_I_J_B_B(v3,0,3)
  ::L136::
  v8 = r0
  v9 = -1
  v10 = -1
  v11 = -1
  if v8 ~= 0 then goto L256 end
  r0 = i.mb_I_I_I(v0,v0.worldId,v7)
  r1,r2,r3 = v0,v0.worldId,v7
  r1 = i.mc_I_I_I(r1,r2,r3)
  if r0 ~= r1 then goto L179 end
  r0 = 1
  goto L180
  ::L179::
  r0 = 0
  ::L180::
  v5 = r0
  r0 = v6
  if r0 == 0 then goto L212 end
  if r0 == 1 then goto L242 end
  goto L253
  ::L212::
  v10 = 17
  v11 = 0
  r0 = i.ma_I_J_B_B(v3,11,3)
  r1 = r0
  v12 = r1
  if r0 <= 2 then goto L238 end
  r0 = 13
  goto L251
  ::L238::
  r0 = 0
  goto L251
  ::L242::
  v10 = 18
  v11 = 2
  r0 = 9
  ::L251::
  v9 = r0
  ::L253::
  goto L290
  ::L256::
  r0 = v6
  if r0 == 0 then goto L284 end
  goto L290
  ::L284::
  v11 = 0
  v9 = 1
  ::L290::
  i.ma_V_I_I_J_I_I(v0,v1,v2,v3,v6,v8)
  if v11 == -1 then goto L527 end
  if v9 == -1 then goto L527 end
  if v5 == 0 then goto L367 end
  if v10 == -1 then goto L367 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],i.c_Graphics,v10,bit.tobit(bit.tobit(bit.tobit(bit.tobit(v1 * 13) + v11) + 37) - 27),bit.tobit(bit.tobit(bit.tobit(bit.tobit(v2 * 13) + v11) + 73) - 56),0,0,0)
  ::L367::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],i.c_Graphics,v9,bit.tobit(bit.tobit(bit.tobit(bit.tobit(v1 * 13) + v11) + 37) - 27),bit.tobit(bit.tobit(bit.tobit(bit.tobit(v2 * 13) + v11) + 73) - 56),0,0,0)
  v12 = -1
  r0 = v0.worldId
  if r0 == 0 then goto L444 end
  if r0 == 1 then goto L456 end
  if r0 == 2 then goto L468 end
  goto L479
  ::L444::
  if v7 ~= 8 then goto L479 end
  r0 = 52
  goto L477
  ::L456::
  if v7 ~= 9 then goto L479 end
  r0 = 53
  goto L477
  ::L468::
  if v7 ~= 10 then goto L479 end
  r0 = 54
  ::L477::
  v12 = r0
  ::L479::
  if v12 == -1 then goto L527 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[v12],i.c_Graphics,0,bit.tobit(bit.tobit(bit.tobit(bit.tobit(v1 * 13) + -8) + 37) - 27),bit.tobit(bit.tobit(bit.tobit(bit.tobit(v2 * 13) + -8) + 73) - 56),0,0,0)
  ::L527::
  v2 = v2 + 1
  goto L66
  ::L533::
  v1 = v1 + 1
  goto L58
  ::L539::
  v0.ar_Z = 0
  do return end
end

-- i.java  17893   cB()V
function i.mcB_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2
  P.setClip(v0.a_Graphics,0,0,240,320)
  v1 = 0
  v2 = 0
  v3 = 0
  v4 = -1
  v5 = 0
  r0 = v0.worldId
  if r0 == 0 then goto L56 end
  if r0 == 1 then goto L77 end
  if r0 == 2 then goto L98 end
  goto L118
  ::L56::
  v1 = 939282
  v2 = 3111750
  v3 = 8635434
  v5 = 24
  r0 = 28
  goto L116
  ::L77::
  v1 = 869201
  v2 = 4022666
  v3 = 5873874
  v5 = 25
  r0 = 29
  goto L116
  ::L98::
  v1 = 5210510
  v2 = 3711421
  v3 = 7469567
  v5 = 26
  r0 = 30
  ::L116::
  v4 = r0
  ::L118::
  P.setColor(v0.a_Graphics,v1)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[v5],v0.a_Graphics,0,120,0,0,0,0)
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[v4],8,6,20)
  r0 = P.getGraphics(i.g_Image)
  i.c_Graphics = r0
  P.setColor(i.c_Graphics,v1)
  P.fillRect(i.c_Graphics,0,0,186,226)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[23],i.c_Graphics,0,93,113,0,0,0)
  P.setColor(v0.a_Graphics,v2)
  P.fillRoundRect(v0.a_Graphics,2,282,236,22,8,8)
  P.setColor(v0.a_Graphics,v3)
  P.drawRoundRect(v0.a_Graphics,2,282,236,22,8,8)
  i.ma_V(v0)
  i.mb_V(v0)
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[96],222,311,10)
  if i.a_ALa[17] == nil then goto L406 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,12,11,284,0,0,0)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,10,155,285,0,0,0)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[17],v0.a_Graphics,11,80,285,0,0,0)
  ::L406::
  r0,r1,r2 = i.c_StringBuffer,0,i.c_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = P.append(i.c_StringBuffer,v0.lives)
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.c_StringBuffer
  r2 = P.toString(r2)
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,39,285,20)
  r0,r1,r2 = i.c_StringBuffer,0,i.c_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0,r1,r2 = i.c_StringBuffer,i.i_AB,4
  r1 = i.ma_I_AB_I(r1,r2)
  r0 = P.append(r0,r1)
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.c_StringBuffer
  r2 = P.toString(r2)
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,100,285,20)
  r0,r1,r2 = i.c_StringBuffer,0,i.c_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = i.ma_I_AB_I(i.i_AB,6)
  v6 = r0
  v8 = i.i_AB[0]
  if v6 < v8 then goto L572 end
  r0 = P.append(i.c_StringBuffer,v6)
  r0 = P.append(r0,"/")
  r0 = P.append(r0,v6)
  goto L592
  ::L572::
  r0 = P.append(i.c_StringBuffer,v6)
  r0 = P.append(r0,"/")
  r0 = P.append(r0,v8)
  ::L592::
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.c_StringBuffer
  r2 = P.toString(r2)
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,175,285,20)
  v0.av_Z = 0
  do return end
end

-- i.java  17976   cC()V
function i.mcC_V(v0)
  local v1,v2,r0
  v1 = 0
  v2 = 0
  r0 = v0.worldId
  if r0 == 0 then goto L36 end
  if r0 == 1 then goto L46 end
  if r0 == 2 then goto L56 end
  goto L64
  ::L36::
  v1 = 3111750
  r0 = 8635434
  goto L63
  ::L46::
  v1 = 4022666
  r0 = 5873874
  goto L63
  ::L56::
  v1 = 3711421
  r0 = 7469567
  ::L63::
  v2 = r0
  ::L64::
  P.setColor(v0.a_Graphics,v1)
  P.fillRoundRect(v0.a_Graphics,2,34,236,22,8,8)
  P.setColor(v0.a_Graphics,v2)
  P.drawRoundRect(v0.a_Graphics,2,34,236,22,8,8)
  do return end
end
end
