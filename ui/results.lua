return function(P)
local f,g,i=P.f,P.g,P.i

-- i.java  6881   n(I)V
function i.mn_V_I(v0,v1)
  local v2,v3,r0,r1
  r0 = i.a_ALg[0].f_I
  r1 = r0
  v2 = r1
  if r0 == 19 then goto L567 end
  if bit.band(v0.playerFlags,16384) ~= 0 then goto L567 end
  if bit.band(v0.playerFlags,2048) ~= 0 then goto L567 end
  r0 = i.mb_Z(v0)
  if r0 == 0 then goto L516 end
  if i.water ~= nil then goto L54 end
  r0 = 0
  goto L73
  ::L54::
  r0 = i.ma_I_I_B_B_B(i.water[v0.playerX][v0.playerY],0,3,4)
  ::L73::
  r1 = r0
  v3 = r1
  if r0 == 8 then goto L86 end
  if v3 ~= 7 then goto L228 end
  ::L86::
  r0 = v1
  if r0 == 0 then goto L212 end
  if r0 == 1 then goto L212 end
  if r0 == 2 then goto L212 end
  if r0 == 3 then goto L212 end
  if r0 == 4 then goto L212 end
  if r0 == 5 then goto L212 end
  if r0 == 6 then goto L212 end
  if r0 == 7 then goto L212 end
  if r0 == 8 then goto L212 end
  if r0 == 9 then goto L212 end
  if r0 == 11 then goto L212 end
  if r0 == 24 then goto L212 end
  if r0 == 25 then goto L212 end
  if r0 == 26 then goto L212 end
  if r0 == 27 then goto L212 end
  goto L225
  ::L212::
  v1 = bit.tobit(bit.tobit(36 + bit.band(v0.playerFlags,7)) - 1)
  ::L225::
  goto L516
  ::L228::
  if i.tiles[v0.playerX][bit.tobit(v0.playerY + 1)] < 0 then goto L266 end
  if i.tiles[v0.playerX][bit.tobit(v0.playerY + 1)] ~= 14 then goto L516 end
  ::L266::
  r0 = v1
  if r0 == 0 then goto L490 end
  if r0 == 1 then goto L480 end
  if r0 == 2 then goto L494 end
  if r0 == 3 then goto L485 end
  if r0 == 14 then goto L460 end
  if r0 == 16 then goto L465 end
  if r0 == 20 then goto L503 end
  if r0 == 21 then goto L513 end
  if r0 == 22 then goto L498 end
  if r0 == 23 then goto L508 end
  if r0 == 42 then goto L470 end
  if r0 == 44 then goto L475 end
  goto L516
  ::L460::
  r0 = 28
  goto L515
  ::L465::
  r0 = 29
  goto L515
  ::L470::
  r0 = 46
  goto L515
  ::L475::
  r0 = 45
  goto L515
  ::L480::
  r0 = 35
  goto L515
  ::L485::
  r0 = 34
  goto L515
  ::L490::
  r0 = 0
  goto L515
  ::L494::
  r0 = 2
  goto L515
  ::L498::
  r0 = 31
  goto L515
  ::L503::
  r0 = 30
  goto L515
  ::L508::
  r0 = 33
  goto L515
  ::L513::
  r0 = 32
  ::L515::
  v1 = r0
  ::L516::
  if v1 ~= 1000 then goto L547 end
  g.ma_V_I(i.a_ALg[3],0)
  r0 = v0
  r1 = r0
  r0.playerFlags = bit.bor(r1.playerFlags,16384)
  goto L556
  ::L547::
  g.ma_V_I(i.a_ALg[0],v1)
  ::L556::
  if v2 == v1 then goto L567 end
  v0.am_I = 70
  ::L567::
  do return end
end

-- i.java  7013   aO()V
function i.maO_V(v0)
  local v1,r0,r1,r2
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L27 end
  i.keyMask = 0
  v0.aw_Z = 1
  i.mo_V_I(v0,v0.c_I)
  do return end
  ::L27::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L59 end
  i.keyMask = 0
  i.state = 27
  v0.aw_Z = 1
  v0.e_Z = 1
  i.keyMask = 0
  do return end
  ::L59::
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L73 end
  r0,r1 = v0,-1
  goto L84
  ::L73::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L87 end
  r0,r1 = v0,1
  ::L84::
  i.mp_V_I(r0,r1)
  ::L87::
  i.keyMask = 0
  r0 = i.mf_I_I(v0.c_I)
  r1 = r0
  v1 = r1
  if r0 ~= 0 then goto L117 end
  v0.d_I = -1
  r0,r1,r2 = v0,i.a_AString,81
  goto L163
  ::L117::
  v0.d_I = f.a_AI[v0.c_I]
  r0,r1,r2 = v0.d_StringBuffer,0,v0.d_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = P.append(v0.d_StringBuffer,v0.d_I)
  r0,r1,r2 = v0,i.a_AString,90
  ::L163::
  r0.a_String = r1[r2]
  v0.aw_Z = 1
  do return end
end

-- i.java  7066   f(I)I
function i.mf_I_I(v0)
  local v1,v2,r0,r1
  r0 = i.i_AB[8]
  r1 = r0
  v1 = r1
  if r0 < bit.tobit(bit.tobit(4 + v0) + 1) then goto L18 end
  do return 0 end
  ::L18::
  r0 = i.ma_I_AB_I(i.i_AB,4)
  r1 = r0
  v2 = r1
  if r0 >= f.a_AI[v0] then goto L37 end
  do return -1 end
  ::L37::
  do return 1 end
end

-- i.java  7075   o(I)V
function i.mo_V_I(v0,v1)
  local r0,r1,r2,r3
  v0.ep_I = -1
  r0 = i.mf_I_I(v1)
  if r0 == -1 then goto L36 end
  if r0 == 0 then goto L47 end
  if r0 == 1 then goto L58 end
  goto L220
  ::L36::
  v0.a_String = i.a_AString[89]
  do return end
  ::L47::
  v0.a_String = i.a_AString[81]
  do return end
  ::L58::
  r0,r1,r2 = v0,i.i_AB,4
  r1 = i.ma_I_AB_I(r1,r2)
  r0.gems = bit.tobit(r1 - f.a_AI[v0.c_I])
  v0.f_String = nil
  r0,r1 = v0,{}
  r2 = r1
  r3 = i.a_AString[110]
  P.initStringBuffer(r2,r3)
  r2 = ""
  r1 = P.append(r1,r2)
  r2 = v0.gems
  r1 = P.append(r1,r2)
  r2 = ""
  r1 = P.append(r1,r2)
  r2 = i.a_AString[109]
  r1 = P.append(r1,r2)
  r1 = P.toString(r1)
  r0.f_String = r1
  i.i_AB[4] = P.byte(P.byte(bit.band(v0.gems,255)))
  i.i_AB[5] = P.byte(P.byte(bit.band(bit.arshift(v0.gems,8),255)))
  i.i_AB[8] = P.byte(P.byte(bit.tobit(bit.tobit(4 + v1) + 1)))
  i.writeProfile(v0)
  v0.d_I = -1
  v0.a_String = i.a_AString[81]
  v0.Z_Z = 1
  i.ma_V_String_I_I_I_I_I(v0,i.a_AString[91],-1,-1,5000,4273165,0)
  ::L220::
  do return end
end

-- i.java  7100   p(I)V
function i.mp_V_I(v0,v1)
  local r0,r1
  r0 = v0
  r1 = r0
  r0.c_I = bit.tobit(r1.c_I + v1)
  if v0.c_I >= 0 then goto L22 end
  v0.c_I = 3
  ::L22::
  if v0.c_I ~= 4 then goto L35 end
  v0.c_I = 0
  ::L35::
  do return end
end

-- i.java  7111   aP()V
function i.maP_V(v0)
  local r0
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L17 end
  i.state = 4
  i.ma_V_I(v0,4)
  ::L17::
  i.keyMask = 0
  do return end
end
end
