return function(P)
local i=P.i

-- i.java  18190   B(I)V
function i.mB_V_I(v0,v1)
  local r0,r1,r2,r3
  r0 = v1
  if r0 == 0 then goto L76 end
  if r0 == 1 then goto L90 end
  if r0 == 2 then goto L104 end
  if r0 == 3 then goto L118 end
  if r0 == 4 then goto L132 end
  if r0 == 5 then goto L256 end
  if r0 == 6 then goto L285 end
  if r0 == 7 then goto L356 end
  if r0 == 8 then goto L413 end
  if r0 == 9 then goto L438 end
  if r0 == 10 then goto L463 end
  if r0 == 14 then goto L477 end
  goto L498
  ::L76::
  if v0.H_Z == 0 then goto L498 end
  i.mE_V(v0)
  goto L500
  ::L90::
  if v0.I_Z == 0 then goto L498 end
  i.releaseAssets(v0)
  goto L500
  ::L104::
  if v0.F_Z == 0 then goto L498 end
  i.mk_V(v0)
  goto L500
  ::L118::
  if v0.G_Z == 0 then goto L498 end
  i.mcs_V(v0)
  goto L500
  ::L132::
  i.a_ALa[41].b_I = 0
  r0,r1,r2 = i.c_StringBuffer,0,i.c_StringBuffer
  r2 = P.length(r2)
  r0 = P.delete(r0,r1,r2)
  r0 = v0.worldId
  if r0 == 0 then goto L188 end
  if r0 == 1 then goto L201 end
  if r0 == 2 then goto L214 end
  goto L224
  ::L188::
  r0 = P.append(i.c_StringBuffer,"/map_angkor.out")
  goto L224
  ::L201::
  r0 = P.append(i.c_StringBuffer,"/map_scotland.out")
  goto L224
  ::L214::
  r0 = P.append(i.c_StringBuffer,"/map_tibet.out")
  ::L224::
  i.a_AAJ = P.array(0,12,12)
  v0.c_AI = P.array(0,20)
  r0,r1 = v0,i.c_StringBuffer
  r1 = P.toString(r1)
  i.ma_V_String(r0,r1)
  goto L500
  ::L256::
  r0,r1,r2,r3 = i.a_ALa,17,"/ms.f",0
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  r0,r1,r2,r3 = i.a_ALa,23,"/ms.f",1
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  goto L500
  ::L285::
  r0 = v0.worldId
  if r0 == 0 then goto L316 end
  if r0 == 1 then goto L328 end
  if r0 == 2 then goto L340 end
  goto L353
  ::L316::
  r0,r1,r2,r3 = i.a_ALa,24,"/ms.f",2
  goto L349
  ::L328::
  r0,r1,r2,r3 = i.a_ALa,25,"/ms.f",3
  goto L349
  ::L340::
  r0,r1,r2,r3 = i.a_ALa,26,"/ms.f",4
  ::L349::
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L353::
  goto L500
  ::L356::
  if i.a_ALa[54] ~= nil then goto L378 end
  r0,r1,r2,r3 = i.a_ALa,54,"/mmv.f",1
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L378::
  r0,r1,r2 = v0,i.a_ALa[54],0
  r1 = i.mc_I_La_I(r1,r2)
  r0.v_I = bit.arshift(r1,1)
  r0,r1,r2 = v0,i.a_ALa[54],0
  r1 = i.mb_I_La_I(r1,r2)
  r0.w_I = bit.arshift(r1,1)
  goto L500
  ::L413::
  if i.a_ALa[53] ~= nil then goto L498 end
  r0,r1,r2,r3 = i.a_ALa,53,"/mmv.f",2
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  goto L500
  ::L438::
  if i.a_ALa[52] ~= nil then goto L498 end
  r0,r1,r2,r3 = i.a_ALa,52,"/mmv.f",3
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  goto L500
  ::L463::
  if v0.ab_Z == 0 then goto L498 end
  i.mcy_V(v0)
  goto L500
  ::L477::
  if v0.A_Z == 0 then goto L489 end
  v0.A_Z = 0
  ::L489::
  i.mcE_V(v0)
  i.state = 15
  ::L498::
  do return end
  ::L500::
  do return end
end
end
