return function(P)
local a,b,d,i=P.a,P.b,P.d,P.i

-- b.java  0   <init>()V
function b.init(v0)
  do return end
end

-- b.java  14   a(I)V
function b.ma_V_I(v0)
  local v1,v2
  b.a_B = P.byte(bit.tobit(b.a_B + b.b_B))
  if b.a_B <= 24 then goto L71 end
  b.a_B = 0
  v1 = 12
  ::L26::
  if v1 < 1 then goto L67 end
  v2 = 0
  ::L33::
  if v2 >= 12 then goto L61 end
  b.a_AAB[v2][v1] = P.byte(b.a_AAB[v2][bit.tobit(v1 - 1)])
  v2 = v2 + 1
  goto L33
  ::L61::
  v1 = v1 + -1
  goto L26
  ::L67::
  b.mb_V_I(v0)
  ::L71::
  if b.a_Z == 0 then goto L148 end
  b.c_B = P.byte(bit.tobit(b.c_B + b.d_B))
  if b.c_B <= 24 then goto L148 end
  b.c_B = 0
  v1 = 12
  ::L103::
  if v1 < 1 then goto L144 end
  v2 = 0
  ::L110::
  if v2 >= 12 then goto L138 end
  b.b_AAB[v2][v1] = P.byte(b.b_AAB[v2][bit.tobit(v1 - 1)])
  v2 = v2 + 1
  goto L110
  ::L138::
  v1 = v1 + -1
  goto L103
  ::L144::
  b.mb_V_I(v0)
  ::L148::
  do return end
end

-- b.java  44   b(I)V
function b.mb_V_I(v0)
  local v1,v2,v3,r0
  v1 = 0
  ::L2::
  if v1 >= 12 then goto L22 end
  b.a_AAB[v1][0] = P.byte(0)
  v1 = v1 + 1
  goto L2
  ::L22::
  if b.a_Z == 0 then goto L50 end
  v1 = 0
  ::L30::
  if v1 >= 12 then goto L50 end
  b.b_AAB[v1][0] = P.byte(0)
  v1 = v1 + 1
  goto L30
  ::L50::
  v2 = 0
  v3 = 0
  ::L54::
  if v3 >= v0 then goto L100 end
  ::L59::
  r0 = d.ma_I_I_I(0,12)
  v1 = r0
  if b.a_AAB[v1][0] == 0 then goto L79 end
  goto L59
  ::L79::
  r0 = d.ma_I_I_I(1,3)
  v2 = r0
  b.a_AAB[v1][0] = P.byte(P.byte(v2))
  v3 = v3 + 1
  goto L54
  ::L100::
  if b.a_Z == 0 then goto L154 end
  v3 = 0
  ::L108::
  if v3 >= v0 then goto L154 end
  ::L113::
  r0 = d.ma_I_I_I(0,12)
  v1 = r0
  if b.b_AAB[v1][0] == 0 then goto L133 end
  goto L113
  ::L133::
  r0 = d.ma_I_I_I(1,3)
  v2 = r0
  b.b_AAB[v1][0] = P.byte(P.byte(v2))
  v3 = v3 + 1
  goto L108
  ::L154::
  do return end
end

-- b.java  80   a(Ljavax/microedition/lcdui/Graphics;)V
function b.ma_V_Graphics(v0)
  local v1,v2,r0,r1,r2
  v1 = 0
  ::L2::
  if v1 >= 12 then goto L95 end
  v2 = 0
  ::L10::
  if v2 >= 13 then goto L89 end
  if b.a_AAB[v1][v2] ~= 1 then goto L42 end
  r0,r1 = i.a_ALa,2
  r1 = i.ma_I_I(r1)
  r0,r1,r2 = r0[r1],v0,b.a_I
  goto L63
  ::L42::
  if b.a_AAB[v1][v2] ~= 2 then goto L83 end
  r0,r1 = i.a_ALa,2
  r1 = i.ma_I_I(r1)
  r0,r1,r2 = r0[r1],v0,0
  ::L63::
  a.ma_V_Graphics_I_I_I_I_I_I(r0,r1,r2,bit.tobit(v1 * 24),bit.tobit(bit.tobit(bit.tobit(v2 - 1) * 24) + b.a_B),0,0,0)
  ::L83::
  v2 = v2 + 1
  goto L10
  ::L89::
  v1 = v1 + 1
  goto L2
  ::L95::
  if b.a_Z == 0 then goto L184 end
  v1 = 0
  ::L103::
  if v1 >= 12 then goto L184 end
  v2 = 0
  ::L111::
  if v2 >= 13 then goto L178 end
  if b.b_AAB[v1][v2] ~= 1 then goto L131 end
  goto L142
  ::L131::
  if b.b_AAB[v1][v2] ~= 2 then goto L172 end
  ::L142::
  r0,r1 = i.a_ALa,2
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v0,0,bit.tobit(v1 * 24),bit.tobit(bit.tobit(bit.tobit(v2 - 1) * 24) + b.c_B),0,0,0)
  ::L172::
  v2 = v2 + 1
  goto L111
  ::L178::
  v1 = v1 + 1
  goto L103
  ::L184::
  b.a_I = math.fmod(bit.tobit(b.a_I + 1),b.b_I)
  do return end
end

-- b.java  0   <clinit>()V
function b.boot()
  b.a_B = 0
  b.b_B = 4
  b.a_I = 0
  b.c_B = 0
  b.d_B = 2
  b.a_Z = 0
  b.b_I = 0
  do return end
end
end
