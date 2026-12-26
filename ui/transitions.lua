return function(P)
local h,i=P.h,P.i
local GloftDIRU=P.app

-- i.java  18552   cH()V
function i.mcH_V(v0)
  local v1,v2,r0,r1,r2
  r0 = v0.aM_I
  if r0 == 0 then goto L36 end
  if r0 == 1 then goto L52 end
  if r0 == 2 then goto L176 end
  if r0 == 3 then goto L371 end
  goto L401
  ::L36::
  v0.eq_I = 0
  v0.er_I = 0
  v0.aM_I = 1
  do return end
  ::L52::
  r0 = i.ma_AB_String_I("/cr.f",0)
  i.s_AB = r0
  v1 = 0
  ::L64::
  if v1 >= i.s_AB.n then goto L123 end
  if i.s_AB[v1] ~= 92 then goto L117 end
  if i.s_AB[bit.tobit(v1 + 1)] ~= 110 then goto L117 end
  r0,r1 = i.s_AB,v1
  v1 = v1 + 1
  r0[r1] = P.byte(10)
  r0,r1 = i.s_AB,v1
  v1 = v1 + 1
  r0[r1] = P.byte(32)
  goto L64
  ::L117::
  v1 = v1 + 1
  goto L64
  ::L123::
  v1 = 0
  ::L125::
  if i.s_AB[v1] == 36 then goto L141 end
  v1 = v1 + 1
  goto L125
  ::L141::
  v2 = 0
  ::L143::
  if v2 >= GloftDIRU.a_AB.n then goto L170 end
  i.s_AB[v1] = P.byte(GloftDIRU.a_AB[v2])
  v2 = v2 + 1
  v1 = v1 + 1
  goto L143
  ::L170::
  v0.aM_I = 2
  do return end
  ::L176::
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L227 end
  v2 = 0
  if v0.eq_I >= 240 then goto L200 end
  goto L292
  ::L200::
  r0 = v0
  r1 = r0
  r0.eq_I = bit.tobit(r1.eq_I - 3)
  if v0.eq_I >= 240 then goto L302 end
  r0,r1 = v0,240
  goto L299
  ::L227::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L245 end
  r0 = v0
  r1 = r0
  r1,r2 = r1.eq_I,3
  goto L298
  ::L245::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L292 end
  if v0.g_Z == 0 then goto L284 end
  v0.bs_I = 0
  v0.br_I = 8
  i.state = 9
  v0.g_Z = 0
  goto L302
  ::L284::
  v0.aM_I = 3
  goto L302
  ::L292::
  r0 = v0
  r1 = r0
  r1,r2 = r1.eq_I,1
  ::L298::
  r1 = bit.tobit(r1 + r2)
  ::L299::
  r0.eq_I = r1
  ::L302::
  v2 = P.neg(v0.eq_I)
  v1 = 0
  ::L310::
  if v1 >= i.s_AB.n then goto L344 end
  if v2 > -340 then goto L344 end
  if i.s_AB[v1] ~= 10 then goto L338 end
  v2 = v2 + 17
  ::L338::
  v1 = v1 + 1
  goto L310
  ::L344::
  v0.er_I = v1
  if v0.er_I < i.s_AB.n then goto L401 end
  v0.er_I = 0
  v0.eq_I = 0
  do return end
  ::L371::
  i.s_AB = nil
  i.state = 4
  v0.aM_I = 2
  i.ma_V_I(v0,0)
  h.mb_V_I(v0.a_Lh,19)
  ::L401::
  do return end
end

-- i.java  18662   cI()V
function i.mcI_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1
  if v0.aM_I == 2 then goto L9 end
  do return end
  ::L9::
  r0 = v0.a_Graphics
  r1 = r0
  v1 = r1
  P.setColor(r0,0,0,0)
  P.fillRect(v1,0,0,240,320)
  v2 = 0
  v3 = -17
  v4 = v0.er_I
  v5 = v0.er_I
  v7 = 0
  if v0.eq_I < 340 then goto L74 end
  r0 = P.neg(math.fmod(v0.eq_I,17))
  goto L85
  ::L74::
  r0 = bit.tobit(bit.tobit(340 - v0.eq_I) - 17)
  ::L85::
  v7 = r0
  ::L87::
  if v4 >= i.s_AB.n then goto L170 end
  if v3 >= 340 then goto L170 end
  if i.s_AB[v4] ~= 10 then goto L164 end
  i.a_ALa[41].b_I = 0
  r0 = i.ma_I_Graphics_AB_La_I_I_I_La_I_I(v0,v1,i.s_AB,i.a_ALa[41],v5,bit.tobit(v4 - v5),bit.tobit(v3 + v7),nil,0,234)
  v3 = v3 + 17
  v5 = bit.tobit(v4 + 1)
  ::L164::
  v4 = v4 + 1
  goto L87
  ::L170::
  v2 = 0
  v8 = 6
  ::L176::
  if v8 <= 0 then goto L228 end
  P.setColor(v1,0)
  P.fillRect(v1,0,v2,240,v8)
  P.fillRect(v1,0,bit.tobit(bit.tobit(320 - v2) - v8),240,v8)
  v2 = bit.tobit(v2 + bit.tobit(v8 + 1))
  v8 = v8 + -1
  goto L176
  ::L228::
  i.ma_V(v0)
  do return end
end
end
