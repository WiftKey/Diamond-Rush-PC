return function(P)
local h,i=P.h,P.i

-- Initialise the menu before the first frame, without stepping the world.
function i.startMenu(v)
  i.a_AString=i.ma_AString_String_I("/lang.f",115)
  i.mcL_V()
  i.releaseAssets(v)
  i.ma_V_I(v,3)
  v.bq_I=0
  i.mv_V(v)
  v.E_Z,v.br_I,v.bs_I=1,32,0
  i.state=8
  for step=1,v.br_I do i.updateState(v) end
  assert(i.state==4 and v.bo_I==0,"Menu preload failed")
  i.U_Z=1
end

-- i.java  846   h()V
function i.updateState(v0)
  local v1,r0,r1,r2,r3,r4,r5,r6,r7
  i.mcJ_V(v0)
  i.pollInput(v0)
  r0 = i.state
  if r0 == 1 then goto L410 end
  if r0 == 2 then goto L727 end
  if r0 == 3 then goto L415 end
  if r0 == 5 then goto L585 end
  if r0 == 8 then goto L707 end
  if r0 == 9 then goto L421 end
  if r0 == 11 then goto L561 end
  if r0 == 12 then goto L727 end
  if r0 == 15 then goto L728 end
  if r0 == 16 then goto L272 end
  if r0 == 17 then goto L266 end
  if r0 == 20 then goto L193 end
  if r0 == 21 then goto L173 end
  if r0 == 22 then goto L168 end
  if r0 == 27 then goto L733 end
  if r0 == 28 then goto L738 end
  if r0 == 29 then goto L779 end
  if r0 == 31 then goto L271 end
  if r0 == 35 then goto L221 end
  goto L783
  ::L168::
  i.mcH_V(v0)
  do return end
  ::L173::
  r0,r1 = v0,v0
  r2 = r1
  r2 = r2.bs_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.bs_I = r3
  i.mB_V_I(r0,r1)
  i.resetClock(v0)
  do return end
  ::L193::
  if i.tick <= 30 then goto L783 end
  v0.A_Z = 1
  v0.I_Z = 1
  v0.G_Z = 1
  i.mct_V(v0)
  do return end
  ::L221::
  r0,r1 = v0,v0
  r2 = r1
  r2 = r2.bs_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.bs_I = r3
  i.mq_V_I(r0,r1)
  i.resetClock(v0)
  if v0.bs_I ~= 12 then goto L783 end
  i.state = 17
  v0.aM_I = 0
  i.playSound(v0,15)
  do return end
  ::L266::
  i.mbi_V(v0)
  do return end
  ::L271::
  do return end
  ::L272::
  v0.B_Z = 1
  i.mt_V(v0)
  i.keyMask = 0
  do return end
  ::L410::
  i.stepWorld(v0)
  do return end
  ::L415::
  v0.z_Z = 1
  do return end
  ::L421::
  i.readProfile(v0)
  if v0.br_I ~= 8 then goto L456 end
  r0 = v0.bs_I
  goto L463
  ::L456::
  r0 = bit.tobit(v0.bs_I - 24)
  ::L463::
  v1 = r0
  i.mm_V_I(v0,v1)
  v1 = v1 + 1
  r0 = v0
  r1 = r0
  r0.bs_I = bit.tobit(r1.bs_I + 1)
  v0.X_Z = 1
  if v1 ~= 8 then goto L552 end
  if v0.E_Z == 0 then goto L533 end
  i.state = 4
  if v0.bo_I ~= -1 then goto L525 end
  v0.aM_I = 0
  i.ma_V_I(v0,0)
  goto L543
  ::L525::
  v0.aM_I = 2
  goto L543
  ::L533::
  i.state = 30
  v0.E_Z = 1
  ::L543::
  h.mb_V_I(v0.a_Lh,19)
  ::L552::
  goto L556
  ::L556::
  i.resetClock(v0)
  do return end
  ::L561::
  v0.I_Z = 1
  v0.G_Z = 1
  i.state = 5
  v0.Q_Z = 1
  i.resetClock(v0)
  do return end
  ::L585::
  if v0.B_Z == 0 then goto L698 end
  if v0.bs_I > 5 then goto L698 end
  r0,r1 = v0,v0
  r2 = r1
  r2 = r2.bs_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.bs_I = r3
  i.mk_V_I(r0,r1)
  v1 = 0
  ::L617::
  if v1 >= 3 then goto L634 end
  i.b_AZ[v1] = P.byte(0)
  v1 = v1 + 1
  goto L617
  ::L634::
  v1 = 1
  ::L636::
  if v1 >= 3 then goto L653 end
  i.a_AZ[v1] = P.byte(0)
  v1 = v1 + 1
  goto L636
  ::L653::
  i.resetClock(v0)
  if v0.bs_I ~= 5 then goto L702 end
  v0.M_Z = 1
  v0.L_Z = 1
  v0.K_Z = 1
  v0.worldId = 0
  v0.levelId = 13
  i.keyMask = 0
  goto L702
  ::L698::
  i.mo_V(v0)
  ::L702::
  i.resetClock(v0)
  do return end
  ::L707::
  r0,r1 = v0,v0
  r2 = r1
  r2 = r2.bs_I
  r1,r2,r3 = r2,r1,r2
  r3 = bit.tobit(r3 + 1)
  r2.bs_I = r3
  i.md_V_I(r0,r1)
  i.resetClock(v0)
  do return end
  ::L727::
  do return end
  ::L728::
  i.mm_V(v0)
  do return end
  ::L733::
  i.mn_V(v0)
  do return end
  ::L738::
  i.mc_V_I(v0,v0.bs_I)
  r0 = v0
  r1 = r0
  r0.bs_I = bit.tobit(r1.bs_I + 1)
  if v0.bs_I ~= 11 then goto L770 end
  i.state = 27
  ::L770::
  goto L774
  ::L774::
  i.resetClock(v0)
  do return end
  ::L779::
  i.mj_V(v0)
  ::L783::
  do return end
end
end
