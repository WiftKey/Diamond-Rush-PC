return function(P)
local f,i=P.f,P.i

-- i.java  8987   q(I)V
function i.mq_V_I(v0,v1)
  local v2,v3,r0,r1,r2,r3
  r0 = v1
  if r0 == 0 then goto L64 end
  if r0 == 1 then goto L98 end
  if r0 == 2 then goto L125 end
  if r0 == 3 then goto L155 end
  if r0 == 4 then goto L178 end
  if r0 == 5 then goto L210 end
  if r0 == 6 then goto L275 end
  if r0 == 7 then goto L291 end
  if r0 == 8 then goto L310 end
  if r0 == 9 then goto L386 end
  if r0 == 10 then goto L391 end
  if r0 == 11 then goto L399 end
  goto L670
  ::L64::
  i.dg_I = 0
  i.dh_I = 0
  i.di_I = 0
  r0,r1,r2,r3 = v0,v0,v0.worldId,v0.levelId
  r1 = i.ma_B_I_I(r1,r2,r3)
  r0.t_B = r1
  v0.u_B = 0
  do return end
  ::L98::
  r0 = i.ma_I_AB_I(i.i_AB,4)
  i.dg_I = r0
  i.dg_I = bit.tobit(i.dg_I + v0.gems)
  v0.s_Z = 0
  do return end
  ::L125::
  i.i_AB[4] = P.byte(P.byte(bit.band(i.dg_I,255)))
  i.i_AB[5] = P.byte(P.byte(bit.band(bit.arshift(i.dg_I,8),255)))
  do return end
  ::L155::
  r0 = i.ma_I_AB_I(i.i_AB,6)
  i.dh_I = r0
  i.dh_I = bit.tobit(i.dh_I + v0.bb_I)
  do return end
  ::L178::
  i.i_AB[6] = P.byte(P.byte(bit.band(i.dh_I,255)))
  i.i_AB[7] = P.byte(P.byte(bit.band(bit.arshift(i.dh_I,8),255)))
  do return end
  ::L210::
  i.di_I = i.i_AB[2]
  v0.J_I = 0
  if bit.band(i.di_I,8) ~= 0 then goto L249 end
  if i.dh_I < f.b_AI[1] then goto L249 end
  v0.J_I = 1
  do return end
  ::L249::
  if bit.band(i.di_I,16) ~= 0 then goto L670 end
  if i.dh_I < f.b_AI[2] then goto L670 end
  v0.J_I = 2
  do return end
  ::L275::
  r0,r1,r2,r3 = i.a_AAImage,28,"/ui.f",4
  r2 = i.ma_AImage_String_I(r2,r3)
  r0[r1] = r2
  do return end
  ::L291::
  i.ma_V_I_I_B(v0,v0.worldId,v0.levelId,2)
  v0.K_I = 0
  do return end
  ::L310::
  r0 = bit.arshift(bit.band(i.di_I,224),5)
  r1 = r0
  v2 = r1
  v3 = r0
  ::L322::
  if v3 >= 4 then goto L344 end
  if i.dg_I < f.a_AI[v3] then goto L344 end
  v3 = v3 + 1
  goto L322
  ::L344::
  if v2 >= v3 then goto L386 end
  r0,r1 = i.i_AB,2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.band(r2[r3],-225)))
  r0,r1 = i.i_AB,2
  r2,r3 = r0,r1
  r0[r1] = P.byte(P.byte(bit.bor(r2[r3],bit.band(bit.lshift(v3,5),224))))
  i.writeProfile(v0)
  v0.K_I = v3
  ::L386::
  i.mbh_V(v0)
  do return end
  ::L391::
  i.resetClock(v0)
  do return end
  ::L399::
  if v0.lives >= 99 then goto L462 end
  if v0.gems ~= v0.aY_I then goto L462 end
  if bit.band(v0.t_B,4) ~= 0 then goto L462 end
  i.ma_V_I_I_B(v0,v0.worldId,v0.levelId,4)
  r0 = v0
  r1 = r0
  r0.u_B = P.byte(bit.bor(r1.u_B,4))
  r0 = v0
  r1 = r0
  r0.lives = bit.tobit(r1.lives + 1)
  ::L462::
  if v0.lives >= 99 then goto L528 end
  if v0.bb_I ~= v0.ba_I then goto L528 end
  if bit.band(v0.t_B,8) ~= 0 then goto L528 end
  i.ma_V_I_I_B(v0,v0.worldId,v0.levelId,8)
  r0 = v0
  r1 = r0
  r0.u_B = P.byte(bit.bor(r1.u_B,8))
  r0 = v0
  r1 = r0
  r0.lives = bit.tobit(r1.lives + 1)
  ::L528::
  if v0.lives >= 99 then goto L590 end
  if v0.bc_I ~= 0 then goto L590 end
  if bit.band(v0.t_B,16) ~= 0 then goto L590 end
  i.ma_V_I_I_B(v0,v0.worldId,v0.levelId,16)
  r0 = v0
  r1 = r0
  r0.u_B = P.byte(bit.bor(r1.u_B,16))
  r0 = v0
  r1 = r0
  r0.lives = bit.tobit(r1.lives + 1)
  ::L590::
  if v0.lives >= 99 then goto L652 end
  if v0.bd_I ~= 0 then goto L652 end
  if bit.band(v0.t_B,32) ~= 0 then goto L652 end
  i.ma_V_I_I_B(v0,v0.worldId,v0.levelId,32)
  r0 = v0
  r1 = r0
  r0.u_B = P.byte(bit.bor(r1.u_B,32))
  r0 = v0
  r1 = r0
  r0.lives = bit.tobit(r1.lives + 1)
  ::L652::
  i.mbj_V(v0)
  i.mE_V(v0)
  v0.H_Z = 0
  v0.G_Z = 1
  ::L670::
  do return end
end
end
