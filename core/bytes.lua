return function(P)
local a,e,h,i=P.a,P.e,P.h,P.i

-- i.java  15542   a(La;Ljava/lang/String;I)I
function i.ma_I_La_String_I(v0,v1,v2)
  local v3,r0,r1
  if v2 == -1 then goto L24 end
  r0 = P.indexOf(v1,10)
  r1 = r0
  v3 = r1
  if r0 == -1 then goto L24 end
  r0 = P.substring(v1,0,v3)
  v1 = r0
  ::L24::
  r0 = P.indexOf(v1,125)
  r1 = r0
  v3 = r1
  if r0 == -1 then goto L43 end
  r0 = P.substring(v1,0,v3)
  v1 = r0
  ::L43::
  a.ma_V_String(v0,v1)
  do return a.c_I end
end

-- i.java  15556   a(La;)I
function i.ma_I_La(v0)
  do return bit.tobit(v0.e_I + bit.band(v0.a_AB[1],255)) end
end

-- i.java  15560   b(I)V
function i.mb_V_I(v0)
  e.c_I = v0
  do return end
end

-- i.java  15564   a(Ljavax/microedition/lcdui/Graphics;)Z
function i.ma_Z_Graphics(v0,v1)
  local r0,r1,r2
  e.b_I = bit.tobit(e.b_I + 1)
  r0 = e.c_I
  if r0 == 0 then goto L44 end
  if r0 == 1 then goto L82 end
  if r0 == 2 then goto L92 end
  if r0 == 3 then goto L118 end
  if r0 == 4 then goto L129 end
  goto L143
  ::L44::
  i.releaseAssets(v0)
  r0,r1 = v0,P.newe()
  r2 = r1
  e.init(r2)
  r0.a_Le = r1
  i.mcj_V(v0)
  h.me_V(v0.a_Lh)
  i.mb_V_I(1)
  v0.al_Z = 0
  goto L143
  ::L82::
  e.ma_V()
  i.V_Z = 0
  goto L143
  ::L92::
  e.mb_V()
  i.releaseAssets(v0)
  i.state = 9
  v0.br_I = 8
  v0.bs_I = 0
  goto L143
  ::L118::
  e.ma_V_Graphics(v0.a_Le,v1)
  goto L143
  ::L129::
  i.mb_V_I(0)
  v0.a_Le = nil
  do return 0 end
  ::L143::
  do return 1 end
end

-- i.java  15599   cj()V
function i.mcj_V(v0)
  local r0,r1,r2,r3
  if bit.band(i.j_AB[0],1) ~= 0 then goto L29 end
  v0.al_Z = 1
  r0,r1 = i.j_AB,0
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],1)))
  i.writePreferences(v0)
  ::L29::
  do return end
end

-- i.java  15607   a(Ljava/io/InputStream;)I
function i.ma_I_InputStream(v0)
  local r0,r1
  r0 = P.read(v0)
  r0,r1 = bit.band(r0,255),v0
  r1 = P.read(r1)
  do return bit.bor(r0,bit.lshift(bit.band(r1,255),8)) end
end
end
