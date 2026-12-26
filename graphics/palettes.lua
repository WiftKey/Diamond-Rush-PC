return function(P)
local a,g,h,i=P.a,P.g,P.h,P.i

-- i.java  1847   a()I
function i.ma_I()
  do return bit.tobit(i.i_AB[8] - 4) end
end

-- i.java  1851   a(Z)V
function i.ma_V_Z(v0,v1)
  local v2,v3,v4,v5,v6,v7,r0,r1,r2,r3,r4,r5,r6,r7
  r0 = v0
  r0 = P.getResourceAsStream(r0,"/o.f")
  r1 = r0
  v2 = r1
  r0 = P.read(r0)
  r1 = r0
  v3 = r1
  v4 = P.array(0,bit.lshift(r0,3))
  r0 = P.read(v2,v4)
  r0 = i.mb_I_AB_I(v4,4)
  r1 = r0
  v5 = r1
  v6 = P.array(0,r0)
  r0 = P.read(v2,v6)
  if v1 ~= 0 then goto L63 end
  v2 = nil
  ::L63::
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  r1 = r0
  v7 = r1
  a.ma_V_AB_I(r0,v6,0)
  r0 = v0
  r1 = i.ma_I()
  r0.cu_I = r1
  a.ma_V_I_I_I_I(v7,v0.cu_I,0,-1,-1)
  v7.b_I = v0.cu_I
  v7.g_AB = nil
  r0,r1,r2 = i.a_ALg,0,P.newg()
  r3 = r2
  r4,r5,r6,r7 = v7,0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  if v1 == 0 then goto L216 end
  r0 = i.mb_I_AB_I(v4,12)
  r1 = r0
  v5 = r1
  v6 = P.array(0,r0)
  r0 = P.read(v2,v6)
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  r1 = r0
  v7 = r1
  a.ma_V_AB_I(r0,v6,0)
  a.ma_V_I_I_I_I(v7,0,0,-1,-1)
  v7.g_AB = nil
  r0,r1,r2 = i.a_ALg,3,P.newg()
  r3 = r2
  r4,r5,r6,r7 = v7,0,0,nil
  g.init_La_I_I_Lg(r3,r4,r5,r6,r7)
  r0[r1] = r2
  ::L216::
  do return end
end

-- i.java  1887   b()I
function i.mb_I(v0)
  do return i.a_AAS[v0.bo_I][bit.lshift(v0.bq_I,1)] end
end

-- i.java  1891   p()V
function i.mp_V(v0)
  local r0
  i.a_ALa[41].b_I = 0
  v0.x_Z = 1
  r0 = v0.bo_I
  if r0 == 0 then goto L64 end
  if r0 == 1 then goto L84 end
  if r0 == 2 then goto L79 end
  if r0 == 3 then goto L69 end
  if r0 == 5 then goto L89 end
  if r0 == 7 then goto L74 end
  goto L93
  ::L64::
  i.mw_V(v0)
  do return end
  ::L69::
  i.mv_V(v0)
  do return end
  ::L74::
  i.mq_V(v0)
  do return end
  ::L79::
  i.mu_V(v0)
  do return end
  ::L84::
  i.ms_V(v0)
  do return end
  ::L89::
  i.mr_V(v0)
  ::L93::
  do return end
end

-- i.java  1918   q()V
function i.mq_V(v0)
  local r0
  r0 = i.mb_I(v0)
  if r0 == 0 then goto L32 end
  if r0 == 1 then goto L54 end
  goto L166
  ::L32::
  if v0.bp_I ~= 0 then goto L43 end
  i.state = 4
  ::L43::
  i.ma_V_I(v0,v0.bp_I)
  goto L166
  ::L54::
  r0 = v0.aM_I
  if r0 == 1 then goto L92 end
  if r0 == 3 then goto L99 end
  if r0 == 4 then goto L121 end
  if r0 == 5 then goto L149 end
  goto L166
  ::L92::
  i.mt_V(v0)
  goto L166
  ::L99::
  i.state = 15
  v0.I_Z = 1
  v0.G_Z = 1
  i.mct_V(v0)
  goto L166
  ::L121::
  i.releaseAssets(v0)
  i.state = 9
  v0.br_I = 8
  i.ma_V_I(v0,-1)
  v0.bs_I = 0
  goto L166
  ::L149::
  i.state = 3
  h.md_V(v0.a_Lh)
  ::L166::
  v0.aM_I = -1
  do return end
end

-- i.java  1957   r()V
function i.mr_V(v0)
  local v1,v2,r0,r1,r2
  r0 = i.mb_I(v0)
  if r0 == 0 then goto L32 end
  if r0 == 1 then goto L86 end
  goto L124
  ::L32::
  if h.a_Z ~= 0 then goto L42 end
  r0 = 1
  goto L43
  ::L42::
  r0 = 0
  ::L43::
  h.a_Z = r0
  if not P.testing then love.filesystem.write("sound.txt",tostring(h.a_Z)) end
  if h.a_Z == 0 then goto L63 end
  v1 = 32
  i.playSound(v0,0)
  goto L80
  ::L63::
  h.me_V(v0.a_Lh)
  h.me_V(v0.a_Lh)
  v1 = 33
  ::L80::
  r0,r1,r2 = 5,0,v1
  goto L121
  ::L86::
  if i.k_Z ~= 0 then goto L96 end
  r0 = 1
  goto L97
  ::L96::
  r0 = 0
  ::L97::
  i.k_Z = r0
  v2 = 51
  if i.k_Z == 0 then goto L118 end
  v2 = 50
  i.mt_V_I(200)
  ::L118::
  r0,r1,r2 = 5,1,v2
  ::L121::
  i.ma_V_I_I_S(r0,r1,r2)
  ::L124::
  do return end
end

-- i.java  1997   s()V
function i.ms_V(v0)
  local r0
  r0 = i.mb_I(v0)
  if r0 == 0 then goto L60 end
  if r0 == 1 then goto L48 end
  if r0 == 2 then goto L125 end
  if r0 == 3 then goto L73 end
  if r0 == 4 then goto L101 end
  if r0 == 5 then goto L113 end
  if r0 == 6 then goto L131 end
  goto L142
  ::L48::
  i.ma_V_I(v0,7)
  v0.aM_I = 1
  do return end
  ::L60::
  i.state = 1
  i.g_Image = nil
  i.f_Image = nil
  do return end
  ::L73::
  if v0.levelId ~= 13 then goto L89 end
  if v0.worldId == 0 then goto L147 end
  ::L89::
  i.ma_V_I(v0,7)
  v0.aM_I = 3
  do return end
  ::L101::
  i.ma_V_I(v0,7)
  v0.aM_I = 4
  do return end
  ::L113::
  i.ma_V_I(v0,7)
  v0.aM_I = 5
  do return end
  ::L125::
  i.ma_V_I(v0,5)
  do return end
  ::L131::
  i.state = 33
  v0.aw_Z = 1
  do return end
  ::L142::
  v0.x_Z = 0
  ::L147::
  do return end
end

-- i.java  2035   t()V
function i.mt_V(v0)
  local r0,r1,r2,r3,r4
  if v0.B_Z == 0 then goto L13 end
  r0,r1 = v0,97
  goto L16
  ::L13::
  r0,r1 = v0,92
  ::L16::
  r0.br_I = r1
  v0.bs_I = 0
  v0.I_Z = 1
  v0.v_Z = 0
  i.state = 11
  r0,r1,r2,r3 = v0,v0,v0,0
  r2,r3,r4 = r3,r2,r3
  r3.j_B = r4
  r1,r2,r3 = r2,r1,r2
  r2.k_B = r3
  r0.playerFlags = r1
  r0,r1,r2 = v0,v0,-1
  r1,r2,r3 = r2,r1,r2
  r2.aB_I = r3
  r0.aA_I = r1
  v0.b_J = 0
  do return end
end
end
