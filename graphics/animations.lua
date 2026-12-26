return function(P)
local a,g=P.a,P.g

-- g.java  15   <init>()V
function g.init(v0)
  do return end
end

-- g.java  18   <init>(La;IILg;)V
function g.init_La_I_I_Lg(v0,v1,v2,v3,v4)
  v0.a_I = bit.lshift(v2,0)
  v0.b_I = bit.lshift(v3,0)
  v0.a_La = v1
  v0.a_Lg = v4
  do return end
end

-- g.java  25   a(I)V
function g.ma_V_I(v0,v1)
  if v1 == v0.f_I then goto L33 end
  v0.f_I = v1
  v0.g_I = 0
  v0.h_I = 0
  v0.c_I = 0
  v0.d_I = 0
  ::L33::
  do return end
end

-- g.java  35   a()V
function g.ma_V(v0)
  local v1,r0,r1
  v1 = bit.tobit(bit.tobit(v0.a_La.b_AS[v0.f_I] + v0.g_I) * 5)
  v0.c_I = P.div(bit.tobit(bit.lshift(v0.a_La.f_AB[bit.tobit(v1 + 2)],0) * 1),1)
  if bit.band(v0.e_I,1) == 0 then goto L59 end
  v0.c_I = P.neg(v0.c_I)
  ::L59::
  v0.d_I = P.div(bit.tobit(bit.lshift(v0.a_La.f_AB[bit.tobit(v1 + 3)],0) * 1),1)
  if bit.band(v0.e_I,2) == 0 then goto L98 end
  v0.d_I = P.neg(v0.d_I)
  ::L98::
  r0 = v0
  r1 = r0
  r0.a_I = bit.tobit(r1.a_I + v0.c_I)
  r0 = v0
  r1 = r0
  r0.b_I = bit.tobit(r1.b_I + v0.d_I)
  do return end
end

-- g.java  51   a()Z
function g.ma_Z(v0)
  local v1,r0,r1,r2
  r0,r1,r2 = v0.g_I,v0.a_La,v0.f_I
  r1 = a.ma_I_I(r1,r2)
  if r0 == bit.tobit(r1 - 1) then goto L22 end
  do return 0 end
  ::L22::
  r0 = a.ma_I_I_I(v0.a_La,v0.f_I,v0.g_I)
  r1 = r0
  v1 = r1
  if r0 == 0 then goto L52 end
  if v0.h_I ~= bit.tobit(v1 - 1) then goto L54 end
  ::L52::
  do return 1 end
  ::L54::
  do return 0 end
end

-- g.java  56   a(Ljavax/microedition/lcdui/Graphics;)V
function g.ma_V_Graphics(v0,v1)
  local v2,v3,v4,r0,r1
  if v0.a_La ~= nil then goto L8 end
  do return end
  ::L8::
  v2 = v0.a_I
  v3 = v0.b_I
  r0 = v0
  ::L19::
  r0 = r0.a_Lg
  r1 = r0
  v4 = r1
  if r0 == nil then goto L49 end
  v2 = bit.tobit(v2 + v4.a_I)
  v3 = bit.tobit(v3 + v4.b_I)
  r0 = v4
  goto L19
  ::L49::
  r0 = g.ma_I_I(v2)
  v2 = bit.tobit(r0 + 0)
  r0 = g.mb_I_I(v3)
  v3 = bit.tobit(r0 + 0)
  if v0.h_I < 0 then goto L95 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(v0.a_La,v1,v0.f_I,v0.g_I,v2,v3,v0.e_I,0,0)
  do return end
  ::L95::
  if v0.f_I < 0 then goto L121 end
  a.ma_V_Graphics_I_I_I_I(v0.a_La,v1,v0.f_I,v2,v3,v0.e_I)
  do return end
  ::L121::
  if v0.g_I < 0 then goto L148 end
  a.ma_V_Graphics_I_I_I_I_I_I(v0.a_La,v1,v0.g_I,v2,v3,v0.e_I,0,0)
  ::L148::
  do return end
end

-- g.java  83   b()V
function g.mb_V(v0)
  local v1,r0,r1,r2
  if v0.a_La ~= nil then goto L8 end
  do return end
  ::L8::
  if v0.h_I >= 0 then goto L16 end
  do return end
  ::L16::
  r0 = a.ma_I_I_I(v0.a_La,v0.f_I,v0.g_I)
  r1 = r0
  v1 = r1
  if r0 ~= 0 then goto L37 end
  do return end
  ::L37::
  r0 = v0
  r1 = r0
  r0.h_I = bit.tobit(r1.h_I + 1)
  if v1 <= v0.h_I then goto L56 end
  do return end
  ::L56::
  v0.h_I = 0
  r0 = v0
  r1 = r0
  r0.g_I = bit.tobit(r1.g_I + 1)
  r0,r1,r2 = v0.g_I,v0.a_La,v0.f_I
  r1 = a.ma_I_I(r1,r2)
  if r0 < r1 then goto L104 end
  v0.g_I = 0
  v0.c_I = 0
  v0.d_I = 0
  ::L104::
  do return end
end

-- g.java  103   a(I)I
function g.ma_I_I(v0)
  do return P.div(bit.tobit(bit.arshift(v0,0) * 1),1) end
end

-- g.java  107   b(I)I
function g.mb_I_I(v0)
  do return P.div(bit.tobit(bit.arshift(v0,0) * 1),1) end
end
end
