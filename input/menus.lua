return function(P)
local i=P.i

-- i.java  7363   aW()V
function i.maW_V(v0)
  local v1,v2,v3,v4,r0,r1
  v1 = 0
  r0 = i.ma_Z_I(512)
  if r0 == 0 then goto L30 end
  r0 = v0
  if v0.aa_Z ~= 0 then goto L23 end
  r1 = 1
  goto L24
  ::L23::
  r1 = 0
  ::L24::
  r0.aa_Z = r1
  goto L442
  ::L30::
  r0 = i.ma_Z_I(65536)
  if r0 == 0 then goto L53 end
  r0 = v0
  r1 = r0
  r0.gems = bit.tobit(r1.gems + 50)
  goto L442
  ::L53::
  r0 = i.ma_Z_I(131072)
  if r0 == 0 then goto L75 end
  r0 = v0
  r1 = r0
  r0.bb_I = bit.tobit(r1.bb_I + 5)
  goto L442
  ::L75::
  r0 = i.ma_Z_I(262144)
  if r0 == 0 then goto L155 end
  if i.m_B == 1 then goto L442 end
  r0 = v0
  r1 = r0
  r0.cA_I = bit.lshift(r1.cA_I,1)
  if v0.cA_I ~= 0 then goto L113 end
  r0,r1 = v0,1
  goto L124
  ::L113::
  if v0.cA_I <= 8 then goto L127 end
  r0,r1 = v0,0
  ::L124::
  r0.cA_I = r1
  ::L127::
  if v0.cA_I <= 2 then goto L145 end
  i.i_AB[10] = P.byte(1)
  goto L442
  ::L145::
  i.i_AB[10] = P.byte(0)
  goto L442
  ::L155::
  r0 = i.ma_Z_I(524288)
  if r0 == 0 then goto L183 end
  r0 = v0
  if v0.R_Z ~= 0 then goto L176 end
  r1 = 1
  goto L177
  ::L176::
  r1 = 0
  ::L177::
  r0.R_Z = r1
  goto L442
  ::L183::
  r0 = i.ma_Z_I(32768)
  if r0 == 0 then goto L200 end
  i.state = 34
  goto L442
  ::L200::
  r0 = i.ma_Z_I(1024)
  if r0 == 0 then goto L228 end
  r0 = v0
  if v0.S_Z ~= 0 then goto L221 end
  r1 = 1
  goto L222
  ::L221::
  r1 = 0
  ::L222::
  r0.S_Z = r1
  goto L442
  ::L228::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L239 end
  goto L440
  ::L239::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L442 end
  i.i_AB[8] = P.byte(P.byte(v0.cz_I))
  i.i_AB[9] = P.byte(P.byte(v0.cA_I))
  if v0.R_Z ~= 0 then goto L284 end
  if v0.S_Z == 0 then goto L426 end
  ::L284::
  v2 = 0
  ::L286::
  if v2 > 2 then goto L349 end
  r0 = i.me_I_I(v0,v2)
  v3 = r0
  if v2 ~= 2 then goto L305 end
  v3 = v3 + 1
  ::L305::
  v4 = 0
  ::L308::
  if v4 > v3 then goto L337 end
  i.ma_V_I_I_B(v0,v2,v4,2)
  i.ma_V_I_I_B(v0,v2,v4,64)
  v4 = v4 + 1
  goto L308
  ::L337::
  i.ma_V_I_I(v0,v2,v3)
  v2 = v2 + 1
  goto L286
  ::L349::
  if v0.S_Z == 0 then goto L426 end
  v2 = 0
  ::L358::
  if v2 > 2 then goto L426 end
  r0 = i.md_I_I(v0,v2)
  v3 = r0
  if v2 ~= 0 then goto L376 end
  v3 = v3 + -1
  ::L376::
  r0 = i.me_I_I(v0,v2)
  v4 = r0
  ::L383::
  if v4 >= v3 then goto L412 end
  i.ma_V_I_I_B(v0,v2,v4,2)
  i.ma_V_I_I_B(v0,v2,v4,64)
  v4 = v4 + 1
  goto L383
  ::L412::
  i.ma_V_I_I(v0,v2,bit.tobit(v3 - 1))
  v2 = v2 + 1
  goto L358
  ::L426::
  r0 = i.md_I(v0)
  r0 = i.me_I(v0)
  i.writeProfile(v0)
  ::L440::
  v1 = 1
  ::L442::
  if v1 == 0 then goto L450 end
  i.maX_V(v0)
  ::L450::
  i.keyMask = 0
  do return end
end

-- i.java  7461   aX()V
function i.maX_V(v0)
  i.state = i.m_B
  if i.m_B ~= 27 then goto L27 end
  v0.aw_Z = 1
  v0.e_Z = 1
  goto L38
  ::L27::
  if i.m_B ~= 1 then goto L38 end
  i.mB_V(v0)
  ::L38::
  i.keyMask = 0
  do return end
end

-- i.java  7473   aY()V
function i.maY_V(v0)
  local v1,v2,r0,r1
  v1 = 0
  v2 = 0
  r0 = i.ma_Z_I(33008)
  if r0 == 0 then goto L28 end
  i.maX_V(v0)
  i.ma_V_La_Z(i.a_La,1)
  i.a_La = nil
  ::L28::
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L59 end
  r0 = v0
  r1 = r0
  r0.df_I = bit.tobit(r1.df_I - 1)
  if v0.df_I >= 0 then goto L59 end
  v0.df_I = 0
  ::L59::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L91 end
  r0 = v0
  r1 = r0
  r0.df_I = bit.tobit(r1.df_I + 1)
  if v0.df_I < 2 then goto L91 end
  v0.df_I = 1
  ::L91::
  v2 = v0.a_AI[v0.df_I]
  r0 = i.ma_Z_I(16388)
  if r0 == 0 then goto L113 end
  v2 = v2 + -1
  ::L113::
  r0 = i.ma_Z_I(65544)
  if r0 == 0 then goto L125 end
  v2 = v2 + 1
  ::L125::
  if v2 >= 0 then goto L131 end
  v2 = 0
  ::L131::
  r0 = v0.df_I
  if r0 == 0 then goto L165 end
  if r0 == 1 then goto L160 end
  goto L168
  ::L160::
  r0 = 9
  goto L167
  ::L165::
  r0 = 115
  ::L167::
  v1 = r0
  ::L168::
  if v2 < v1 then goto L177 end
  v2 = bit.tobit(v1 - 1)
  ::L177::
  v0.a_AI[v0.df_I] = v2
  i.keyMask = 0
  do return end
end

-- i.java  7533   aZ()V
function i.maZ_V(v0)
  local r0
  r0 = i.ma_Z_I(32944)
  if r0 ~= 0 then goto L10 end
  do return end
  ::L10::
  v0.lives = 5
  i.i_AB[3] = P.byte(P.byte(v0.lives))
  if v0.i_B ~= 2 then goto L38 end
  i.mt_V(v0)
  do return end
  ::L38::
  r0 = i.me_I_I_I(4,-500)
  i.state = 15
  v0.I_Z = 1
  v0.G_Z = 1
  i.mct_V(v0)
  do return end
end
end
