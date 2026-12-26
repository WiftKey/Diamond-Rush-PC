return function(P)
local a,e,g,i=P.a,P.e,P.g,P.i

-- e.java  16   <init>()V
function e.init(v0)
  e.a_AImage = P.array(nil,5)
  e.a_AString = P.array(nil,5)
  do return end
end

-- e.java  21   a(Ljava/lang/String;)V
function e.ma_V_String(v0)
  local r0
  if v0 ~= nil then goto L5 end
  do return end
  ::L5::
  r0 = P.platformRequest(i.a_LGloftDIRU,v0)
  do return end
end

-- e.java  30   a()V
function e.ma_V()
  local v0,v1,r0,r1,r2,r3,r4,r5,r6,r7
  e.b_La = i.a_ALa[41]
  e.b_La.e_I = 1
  r0 = i.ma_La_String_I("/tips.f",0)
  e.a_La = r0
  if e.b_AString ~= nil then goto L97 end
  v0 = 0
  r0 = i.ma_AString_String_I("/lang_IGA.f",15)
  e.b_AString = r0
  r0,r1,r2,r3 = e.b_AString,7,e.b_AString[7],170
  r2 = i.ma_String_String_I(r2,r3)
  r0[r1] = r2
  r0,r1,r2,r3 = e.b_AString,8,e.b_AString[8],170
  r2 = i.ma_String_String_I(r2,r3)
  r0[r1] = r2
  r0,r1,r2,r3 = e.b_AString,9,e.b_AString[9],170
  r2 = i.ma_String_String_I(r2,r3)
  r0[r1] = r2
  ::L97::
  v0 = 10
  v1 = 0
  ::L102::
  if v0 > 14 then goto L173 end
  r0,r1,r2,r3 = e.a_AString,v1,i.a_LGloftDIRU,e.b_AString[v0]
  r2 = P.getAppProperty(r2,r3)
  r0[r1] = r2
  if e.a_AString[v1] == nil then goto L164 end
  r0 = P.compareTo(e.a_AString[v1],"no")
  if r0 == 0 then goto L158 end
  r0 = P.compareTo(e.a_AString[v1],"")
  if r0 ~= 0 then goto L164 end
  ::L158::
  e.a_AString[v1] = nil
  ::L164::
  v0 = v0 + 1
  v1 = v1 + 1
  goto L102
  ::L173::
  r0,r1,r2 = e.b_AString,3,{}
  r3 = r2
  r4 = e.b_AString[3]
  P.initStringBuffer(r3,r4)
  r3 = "\n\001\001"
  r2 = P.append(r2,r3)
  r3 = e.b_AString[4]
  r2 = P.append(r2,r3)
  r3 = "\n\001\000"
  r2 = P.append(r2,r3)
  r3 = e.b_AString[5]
  r2 = P.append(r2,r3)
  r2 = P.toString(r2)
  r0[r1] = r2
  r0,r1,r2 = e.b_AString,7,{}
  r3 = r2
  r4 = {}
  r5 = r4
  P.initStringBuffer(r5)
  r5 = "\001\000"
  r4 = P.append(r4,r5)
  r5 = e.b_AString[7]
  r4 = P.append(r4,r5)
  r4 = P.toString(r4)
  P.initString(r3,r4)
  r0[r1] = r2
  v0 = 0
  ::L258::
  if v0 >= 4 then goto L298 end
  r0,r1,r2 = e.a_AImage,v0,{}
  r3 = r2
  P.initStringBuffer(r3)
  r3 = "/ad"
  r2 = P.append(r2,r3)
  r3 = bit.tobit(v0 + 1)
  r2 = P.append(r2,r3)
  r2 = P.toString(r2)
  r2 = P.picture(r2)
  r0[r1] = r2
  v0 = v0 + 1
  goto L258
  ::L298::
  r0,r1,r2 = i.a_ALg,0,P.newg()
  r3 = r2
  r4,r5 = "/ui.f",0
  r4 = i.ma_La_String_I(r4,r5)
  r5,r6,r7 = 0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  goto L323
  ::L323::
  e.a_I = 0
  i.mb_V_I(3)
  do return end
end

-- e.java  69   a(I)V
function e.ma_V_I(v0)
  local r0
  e.a_I = bit.tobit(e.a_I + v0)
  if e.a_I ~= 3 then goto L33 end
  if e.a_AString[e.a_I] ~= nil then goto L33 end
  e.a_I = bit.tobit(e.a_I + v0)
  ::L33::
  if e.a_I >= 0 then goto L43 end
  r0 = 4
  goto L51
  ::L43::
  if e.a_I ~= 5 then goto L54 end
  r0 = 0
  ::L51::
  e.a_I = r0
  ::L54::
  do return end
end

-- e.java  89   a(Ljavax/microedition/lcdui/Graphics;I)V
function e.ma_V_Graphics_I(v0,v1)
  local v2,v3,v4,v5,r0,r1
  if e.a_AString[e.a_I] ~= nil then goto L11 end
  do return end
  ::L11::
  if math.fmod(e.b_I,30) >= 15 then goto L23 end
  do return end
  ::L23::
  if e.a_I < 3 then goto L38 end
  r0,r1 = e.b_AString,8
  goto L43
  ::L38::
  r0,r1 = e.b_AString,9
  ::L43::
  v2 = r0[r1]
  a.ma_V_String(e.b_La,v2)
  v3 = bit.tobit(a.c_I + 2)
  r0 = a.ma_I_String(e.b_La,v2)
  v4 = r0
  if v1 == 0 then goto L87 end
  r0,r1 = bit.arshift(bit.tobit(320 + v1),1),bit.tobit(bit.arshift(v4,1) + 4)
  goto L94
  ::L87::
  r0,r1 = 160,bit.arshift(v4,1)
  ::L94::
  v5 = bit.tobit(r0 - r1)
  P.setClip(v0,0,0,240,320)
  P.setColor(v0,16711680)
  P.fillRect(v0,bit.tobit(bit.tobit(120 - bit.arshift(v3,1)) - 4),bit.tobit(v5 - 4),bit.tobit(v3 + 8),bit.tobit(v4 + 8))
  a.mb_V_Graphics_String_I_I_I(e.b_La,v0,v2,120,v5,1)
  do return end
end

-- e.java  124   b(Ljavax/microedition/lcdui/Graphics;)V
function e.mb_V_Graphics(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13
  v10 = 99
  v12 = 189
  P.setClip(v0,0,0,240,320)
  v13 = 0
  ::L24::
  if v13 >= 16 then goto L112 end
  P.setColor(v0,bit.bor(bit.bor(bit.lshift(v10,16),0),v12))
  P.fillRect(v0,0,bit.tobit(160 + P.div(bit.tobit(160 * v13),16)),240,21)
  P.fillRect(v0,0,bit.tobit(160 - P.div(bit.tobit(160 * bit.tobit(v13 + 1)),16)),240,21)
  v10 = bit.tobit(v10 - 4)
  v12 = bit.tobit(v12 - 8)
  v13 = v13 + 1
  goto L24
  ::L112::
  do return end
end

-- e.java  138   a(Ljavax/microedition/lcdui/Graphics;)V
function e.ma_V_Graphics(v0,v1)
  local v2,v3,r0,r1,r2,r3,r4,r5
  e.mb_V_Graphics(v1)
  v2 = 0
  if e.a_I == 3 then goto L36 end
  r0 = i.a_ALg[0]
  r1 = r0
  v3 = r1
  a.ma_V_Graphics_I_I_I_I_I_I(r0.a_La,v1,11,120,15,0,0,0)
  ::L36::
  r0 = e.a_I
  if r0 == 3 then goto L146 end
  if r0 == 4 then goto L64 end
  goto L206
  ::L64::
  r0,r1,r2 = e.b_La,v1,{}
  r3 = r2
  P.initStringBuffer(r3)
  r3 = "\n\001\002"
  r2 = P.append(r2,r3)
  r3 = e.b_AString[6]
  r2 = P.append(r2,r3)
  r2 = P.toString(r2)
  a.mb_V_Graphics_String_I_I_I(r0,r1,r2,120,35,17)
  a.mb_V_Graphics_String_I_I_I(e.b_La,v1,e.b_AString[7],120,160,3)
  a.ma_V_String(e.b_La,e.b_AString[7])
  r0 = bit.tobit(bit.tobit(160 + bit.arshift(a.d_I,1)) + 4)
  goto L246
  ::L146::
  P.drawImage(v1,e.a_AImage[e.a_I],120,15,17)
  a.mb_V_Graphics_String_I_I_I(e.b_La,v1,e.b_AString[3],120,160,3)
  a.ma_V_String(e.b_La,e.b_AString[3])
  r0 = bit.tobit(bit.tobit(160 + bit.arshift(a.d_I,1)) + 4)
  goto L246
  ::L206::
  P.drawImage(v1,e.a_AImage[e.a_I],120,240,33)
  a.mb_V_Graphics_String_I_I_I(e.b_La,v1,e.b_AString[e.a_I],120,242,17)
  r0 = 0
  ::L246::
  v2 = r0
  i.ma_V(i.a_Li)
  if e.a_AString[e.a_I] == nil then goto L269 end
  i.mb_V(i.a_Li)
  ::L269::
  e.ma_V_Graphics_I(v1,v2)
  r0 = i.ma_Z_I(16388)
  if r0 == 0 then goto L290 end
  e.ma_V_I(-1)
  goto L349
  ::L290::
  r0 = i.ma_Z_I(65544)
  if r0 == 0 then goto L305 end
  e.ma_V_I(1)
  goto L349
  ::L305::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L326 end
  e.ma_V_String(e.a_AString[e.a_I])
  goto L349
  ::L326::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L349 end
  i.ma_V_I(i.a_Li,0)
  e.c_I = 2
  i.keyMask = 0
  ::L349::
  r0,r1,r2 = e.a_La,v1,16388
  r2 = i.ma_Z_I(r2)
  if r2 == 0 then goto L366 end
  r2 = 2
  goto L367
  ::L366::
  r2 = 0
  ::L367::
  r3,r4,r5 = e.b_I,e.a_La,0
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),bit.tobit(20 + v0.d_I),160,0,0,0)
  r0,r1,r2 = e.a_La,v1,65544
  r2 = i.ma_Z_I(r2)
  if r2 == 0 then goto L410 end
  r2 = 3
  goto L411
  ::L410::
  r2 = 1
  ::L411::
  r3,r4,r5 = e.b_I,e.a_La,1
  r4 = a.ma_I_I(r4,r5)
  a.ma_V_Graphics_I_I_I_I_I_I_I(r0,r1,r2,math.fmod(r3,r4),bit.tobit(220 - v0.d_I),160,0,0,0)
  r0 = v0
  r1 = r0
  r1 = r1.d_I
  if v0.a_Z == 0 then goto L455 end
  r2 = -1
  goto L456
  ::L455::
  r2 = 1
  ::L456::
  r0.d_I = bit.tobit(r1 + r2)
  if v0.d_I > 3 then goto L476 end
  if v0.d_I >= 1 then goto L492 end
  ::L476::
  r0 = v0
  if v0.a_Z ~= 0 then goto L488 end
  r1 = 1
  goto L489
  ::L488::
  r1 = 0
  ::L489::
  r0.a_Z = r1
  ::L492::
  i.keyMask = 0
  do return end
end

-- e.java  195   b()V
function e.mb_V()
  local v0,v1
  v0 = 0
  v1 = e.a_AImage.n
  v0 = 0
  ::L9::
  if v0 >= v1 then goto L26 end
  e.a_AImage[v0] = nil
  v0 = v0 + 1
  goto L9
  ::L26::
  e.a_AImage = nil
  v1 = e.a_AString.n
  v0 = 0
  ::L37::
  if v0 >= v1 then goto L54 end
  e.a_AString[v0] = nil
  v0 = v0 + 1
  goto L37
  ::L54::
  e.a_AString = nil
  v1 = e.b_AString.n
  v0 = 0
  ::L65::
  if v0 >= v1 then goto L82 end
  e.b_AString[v0] = nil
  v0 = v0 + 1
  goto L65
  ::L82::
  e.b_AString = nil
  e.b_La = nil
  e.a_La = nil
  e.c_I = 0
  do return end
end
end
