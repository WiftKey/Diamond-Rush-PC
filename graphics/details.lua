return function(P)
local a,i=P.a,P.i

-- i.java  6375   aF()V
function i.maF_V(v0)
  local v1,v2,v3,r0,r1
  P.setColor(v0.a_Graphics,13883367)
  v3 = i.offsets[v0.bG_I][v0.bH_I]
  if bit.band(i.params[v0.bG_I][v0.bH_I],1) == 0 then goto L62 end
  v1 = v0.bx_I
  v2 = bit.tobit(bit.tobit(v0.bx_I + 24) - v3)
  r0,r1 = v0,0
  goto L79
  ::L62::
  v1 = bit.tobit(v0.bx_I + 24)
  v2 = bit.tobit(v0.bx_I + v3)
  r0,r1 = v0,1
  ::L79::
  r0.bL_I = r1
  P.drawLine(v0.a_Graphics,v1,bit.tobit(v0.by_I + 12),v2,bit.tobit(v0.by_I + 12))
  if v3 <= 0 then goto L139 end
  a.ma_V_Graphics_I_I_I_I(i.a_ALg[0].a_La,v0.a_Graphics,v0.bL_I,v2,bit.tobit(bit.tobit(v0.by_I + 12) - 2),0)
  ::L139::
  do return end
end

-- i.java  6401   aG()V
function i.maG_V(v0)
  local v1,r0,r1
  v1 = bit.arshift(i.layer[v0.bG_I][v0.bH_I],8)
  r0 = v0
  if v0.bJ_I ~= 9 then goto L32 end
  r1 = 22
  goto L34
  ::L32::
  r1 = 23
  ::L34::
  r0.aE_I = r1
  if bit.band(v1,512) == 0 then goto L69 end
  r0 = v0
  if v0.bJ_I ~= 9 then goto L55 end
  ::L55::
  r1 = P.byte(bit.tobit(1 + math.fmod(bit.arshift(i.tick,2),6)))
  goto L84
  ::L69::
  if bit.band(v1,256) == 0 then goto L82 end
  r0,r1 = v0,1
  goto L84
  ::L82::
  r0,r1 = v0,0
  ::L84::
  r0.aF_I = r1
  do return end
end

-- i.java  6423   aH()V
function i.maH_V(v0)
  local v1,v2,v3,v4,r0,r1
  v1 = v0.bG_I
  v2 = v0.bH_I
  r0 = bit.arshift(i.layer[v1][v2],8)
  r1 = r0
  v3 = r1
  r0 = bit.tobit(bit.arshift(bit.band(r0,240),4) - 1)
  r1 = r0
  v4 = r1
  if r0 >= 0 then goto L39 end
  v4 = 0
  ::L39::
  if bit.band(i.layer[v1][bit.tobit(v2 - 1)],255) == 9 then goto L101 end
  if bit.band(i.layer[v1][bit.tobit(v2 - 1)],255) == 8 then goto L101 end
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[56],v0.a_Graphics,v4,v0.bx_I,v0.by_I,0,0,0)
  ::L101::
  v0.aE_I = 4
  v0.aF_I = P.byte(bit.tobit(v4 + 3))
  do return end
end

-- i.java  6439   aI()V
function i.maI_V(v0)
  local v1,v2,v3,v4,v5,r0,r1
  v1 = i.tick
  v2 = i.params[v0.bG_I][v0.bH_I]
  r0 = i.offsets[v0.bG_I][v0.bH_I]
  r1 = r0
  v3 = r1
  if r0 <= 24 then goto L41 end
  v3 = 24
  ::L41::
  v4 = bit.band(v2,7)
  v0.bN_I = bit.tobit(v3 * i.g_AB[v4])
  v0.bO_I = bit.tobit(v3 * i.g_AB[bit.tobit(v4 + 8)])
  if bit.band(v2,8) ~= 0 then goto L156 end
  v0.aG_I = 10
  v0.aH_I = math.fmod(bit.arshift(v1,1),3)
  if v4 == 3 then goto L285 end
  v5 = math.fmod(bit.arshift(v1,1),5)
  P.drawImage(v0.a_Graphics,i.a_AAImage[10][bit.tobit(3 + v5)],bit.tobit(bit.tobit(v0.bx_I + v0.bN_I) - bit.tobit(v5 * 4)),bit.tobit(v0.by_I + bit.tobit(v0.bO_I + 24)),36)
  do return end
  ::L156::
  v0.aG_I = 10
  v0.aH_I = bit.tobit(2 - math.fmod(bit.arshift(v1,1),3))
  if v4 == 3 then goto L285 end
  v5 = math.fmod(bit.arshift(v1,1),5)
  P.drawImage(v0.a_Graphics,i.a_AAImage[10][bit.tobit(8 + v5)],bit.tobit(bit.tobit(bit.tobit(bit.tobit(v0.bx_I + 24) - 12) + v0.bN_I) + bit.tobit(v5 * 3)),bit.tobit(v0.by_I + bit.tobit(v0.bO_I + 24)),36)
  if bit.band(bit.arshift(v1,1),1) ~= 0 then goto L285 end
  if i.tiles[bit.tobit(v0.bG_I - 1)][v0.bH_I] < 0 then goto L285 end
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I - 1)
  r0 = v0
  r1 = r0
  r0.bO_I = bit.tobit(r1.bO_I + 1)
  ::L285::
  do return end
end

-- i.java  6472   aJ()V
function i.maJ_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  if i.tiles[v0.bG_I][bit.tobit(v0.bH_I + 1)] ~= 16 then goto L21 end
  do return end
  ::L21::
  v1 = i.params[v0.bG_I][v0.bH_I]
  r0 = i.a_ALa[1]
  r1 = r0
  v2 = r1
  i.b_La = r0
  v3 = i.offsets[v0.bG_I][v0.bH_I]
  v4 = bit.tobit(36 - v3)
  v5 = 0
  r0 = v0
  if bit.band(v1,7) ~= 4 then goto L81 end
  r1 = 1
  goto L82
  ::L81::
  r1 = 0
  ::L82::
  r0.bK_I = r1
  if v3 == 0 then goto L122 end
  v6 = 0
  ::L92::
  if v4 <= 0 then goto L122 end
  r0,r1,r2,r3 = v4,v2,v0.bK_I,v6
  r1 = a.ma_I_I_I(r1,r2,r3)
  v4 = bit.tobit(r0 - r1)
  v5 = v6
  v6 = v6 + 1
  goto L92
  ::L122::
  v0.bL_I = v5
  v6 = bit.tobit(bit.tobit(v2.b_AS[v0.bK_I] + v5) * 5)
  v0.bN_I = v2.f_AB[bit.tobit(v6 + 2)]
  do return end
end

-- i.java  6493   aK()V
function i.maK_V(v0)
  local v1,v2,v3,v4,v5,v6,r0,r1,r2,r3
  v1 = i.params[v0.bG_I][v0.bH_I]
  i.b_La = i.a_ALa[28]
  v0.bK_I = bit.band(v1,15)
  v2 = bit.arshift(bit.band(i.params[v0.bG_I][v0.bH_I],2088960),13)
  if v0.bK_I ~= 10 then goto L123 end
  v3 = v2
  v4 = 0
  r0 = a.ma_I_I(i.b_La,v0.bK_I)
  v6 = r0
  r0 = 0
  ::L79::
  v5 = r0
  if v3 <= 0 then goto L114 end
  r0,r1,r2,r3 = v3,i.b_La,v0.bK_I,v5
  r1 = a.ma_I_I_I(r1,r2,r3)
  v3 = bit.tobit(r0 - r1)
  v4 = v5
  r0 = math.fmod(bit.tobit(v5 + 1),v6)
  goto L79
  ::L114::
  v0.bL_I = v4
  goto L187
  ::L123::
  r0 = i.ma_I_La_I_I(i.b_La,v0.bK_I,v2)
  v3 = r0
  v0.bL_I = v3
  v4 = bit.tobit(bit.tobit(i.b_La.b_AS[v0.bK_I] + v3) * 5)
  v0.bN_I = i.b_La.f_AB[bit.tobit(v4 + 2)]
  v0.bO_I = i.b_La.f_AB[bit.tobit(v4 + 3)]
  ::L187::
  i.maa_V(v0)
  do return end
end

-- i.java  6526   a(La;II)I
function i.ma_I_La_I_I(v0,v1,v2)
  local v3,v4,r0,r1,r2,r3
  v3 = 0
  v4 = 0
  ::L5::
  if v2 <= 0 then goto L28 end
  r0,r1,r2,r3 = v2,v0,v1,v4
  r1 = a.ma_I_I_I(r1,r2,r3)
  v2 = bit.tobit(r0 - r1)
  v3 = v4
  v4 = v4 + 1
  goto L5
  ::L28::
  do return v3 end
end

-- i.java  6536   b(La;II)I
function i.mb_I_La_I_I(v0,v1,v2)
  local v3,v4,r0,r1,r2,r3
  v3 = 0
  v4 = 0
  ::L5::
  if v4 >= v2 then goto L27 end
  r0,r1,r2,r3 = v3,v0,v1,v4
  r1 = a.ma_I_I_I(r1,r2,r3)
  v3 = bit.tobit(r0 + r1)
  v4 = v4 + 1
  goto L5
  ::L27::
  do return v3 end
end
end
