return function(P)
local a,f,i=P.a,P.f,P.i

-- i.java  3617   c(I)Z
function i.mc_Z_I(v0,v1)
  local v2,v3,v4,v5,v6,v7,r0,r1
  v2 = bit.tobit(52 + v1)
  v3 = bit.tobit(f.c_AI[bit.lshift(v1,1)] + 120)
  r0 = bit.tobit(f.c_AI[bit.tobit(bit.lshift(v1,1) + 1)] + 136)
  r1 = r0
  v4 = r1
  v5 = bit.tobit(r0 - v0.u_I)
  v6 = bit.tobit(v3 - v0.t_I)
  if v5 >= 0 then goto L74 end
  r0 = v0
  r1 = r0
  r0.u_I = bit.tobit(r1.u_I - 2)
  if v0.u_I > v4 then goto L104 end
  goto L98
  ::L74::
  if v5 <= 0 then goto L104 end
  r0 = v0
  r1 = r0
  r0.u_I = bit.tobit(r1.u_I + 2)
  if v0.u_I < v4 then goto L104 end
  ::L98::
  v0.u_I = v4
  ::L104::
  if v6 >= 0 then goto L130 end
  r0 = v0
  r1 = r0
  r0.t_I = bit.tobit(r1.t_I - 3)
  if v0.t_I > v3 then goto L158 end
  goto L153
  ::L130::
  if v6 <= 0 then goto L158 end
  r0 = v0
  r1 = r0
  r0.t_I = bit.tobit(r1.t_I + 3)
  if v0.t_I < v3 then goto L158 end
  ::L153::
  v0.t_I = v3
  ::L158::
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[v2],v0.a_Graphics,0,bit.tobit(v0.t_I - v0.v_I),bit.tobit(v0.u_I - v0.w_I),0,0,0)
  if v0.t_I ~= v3 then goto L368 end
  if v0.u_I ~= v4 then goto L368 end
  v0.t_I = v3
  v0.u_I = v4
  if v0.x_I >= 20 then goto L287 end
  if math.fmod(v0.x_I,2) ~= 1 then goto L275 end
  v7 = 838860
  P.setColor(v0.a_Graphics,bit.tobit(0 + bit.tobit(v7 * v0.x_I)))
  P.display.sealFlash=v0.a_Graphics.c
  ::L275::
  r0 = v0
  r1 = r0
  r0.x_I = bit.tobit(r1.x_I + 1)
  do return 0 end
  ::L287::
  if v0.z_I >= v0.y_I then goto L356 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[9],v0.a_Graphics,5,v0.z_I,bit.tobit(bit.tobit(f.c_AI[bit.lshift(v1,1)] + 120) - 12),bit.tobit(f.c_AI[bit.tobit(bit.lshift(v1,1) + 1)] + 124),0,0,0)
  r0 = v0
  r1 = r0
  r0.z_I = bit.tobit(r1.z_I + 1)
  do return 0 end
  ::L356::
  v0.z_I = 0
  v0.x_I = 0
  do return 1 end
  ::L368::
  do return 0 end
end

-- i.java  3693   R()V
function i.mR_V(v0)
  local v1,v2,v3,v4,v5,r0,r1,r2
  v1 = nil
  r0 = i.a_ALa[41]
  r1 = r0
  v2 = r1
  r0.e_I = 15
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  v3 = 0
  ::L40::
  if v3 >= 6 then goto L383 end
  v4 = -1
  r0 = v3
  if r0 == 0 then goto L88 end
  if r0 == 1 then goto L121 end
  if r0 == 2 then goto L154 end
  if r0 == 3 then goto L207 end
  if r0 == 4 then goto L251 end
  if r0 == 5 then goto L295 end
  goto L302
  ::L88::
  v4 = 60
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0," 6 - Add")
  r1 = v0.gems
  r1 = P.valueOf(r1)
  r0 = P.append(r0,r1)
  r0 = P.toString(r0)
  goto L301
  ::L121::
  v4 = 61
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0," 7 - Add")
  r1 = v0.bb_I
  r1 = P.valueOf(r1)
  r0 = P.append(r0,r1)
  r0 = P.toString(r0)
  goto L301
  ::L154::
  v4 = 62
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0," 8 - x")
  r1 = v0.cA_I
  r1 = P.valueOf(r1)
  r0 = P.append(r0,r1)
  if v0.cA_I < 4 then goto L195 end
  r1 = " blue potion"
  goto L198
  ::L195::
  r1 = ""
  ::L198::
  r0 = P.append(r0,r1)
  r0 = P.toString(r0)
  goto L301
  ::L207::
  v4 = 63
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0," 9 -")
  r1 = i.a_AString
  if v0.R_Z == 0 then goto L239 end
  r2 = 66
  goto L241
  ::L239::
  r2 = 67
  ::L241::
  r0 = P.append(r0,r1[r2])
  r0 = P.toString(r0)
  goto L301
  ::L251::
  v4 = 64
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0," 0 -")
  r1 = i.a_AString
  if v0.S_Z == 0 then goto L283 end
  r2 = 66
  goto L285
  ::L283::
  r2 = 67
  ::L285::
  r0 = P.append(r0,r1[r2])
  r0 = P.toString(r0)
  goto L301
  ::L295::
  v4 = -1
  r0 = "5 to activate lang cheat"
  ::L301::
  v1 = r0
  ::L302::
  v5 = bit.tobit(v3 * 35)
  if v4 < 0 then goto L333 end
  a.ma_V_Graphics_String_I_I_I(v2,v0.a_Graphics,i.a_AString[v4],110,v5,17)
  ::L333::
  v5 = bit.tobit(v5 + v2.e_I)
  a.ma_V_Graphics_String_I_I_I(v2,v0.a_Graphics,i.a_AString[65],110,v5,24)
  a.ma_V_Graphics_String_I_I_I(v2,v0.a_Graphics,v1,110,v5,20)
  v3 = v3 + 1
  goto L40
  ::L383::
  v1 = "Pound - Pass levels"
  if v0.aa_Z == 0 then goto L411 end
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,v1)
  r1 = "on"
  goto L425
  ::L411::
  r0 = {}
  r1 = r0
  P.initStringBuffer(r1)
  r0 = P.append(r0,v1)
  r1 = "off"
  ::L425::
  r0 = P.append(r0,r1)
  r0 = P.toString(r0)
  v1 = r0
  a.ma_V_Graphics_String_I_I_I(v2,v0.a_Graphics,v1,110,290,17)
  i.ma_V(v0)
  i.mb_V(v0)
  do return end
end

-- i.java  3764   S()V
function i.mS_V(v0)
  local v1,v2,r0,r1,r2,r3
  r0 = i.a_ALa[41]
  r1 = r0
  v2 = r1
  r0.e_I = 2
  P.setColor(v0.a_Graphics,0)
  P.fillRect(v0.a_Graphics,0,0,240,320)
  r0 = v0.df_I
  if r0 == 0 then goto L84 end
  if r0 == 1 then goto L64 end
  goto L114
  ::L64::
  v1 = "Tips"
  i.mA_V_I(v0.a_AI[1])
  i.mcr_V(v0)
  goto L118
  ::L84::
  v1 = "Mix"
  a.mb_V_Graphics_String_I_I_I(v2,v0.a_Graphics,i.a_AString[v0.a_AI[0]],10,5,20)
  goto L118
  ::L114::
  v1 = ""
  ::L118::
  v2.e_I = 2
  a.ma_V_Graphics_String_I_I_I(v2,v0.a_Graphics,v1,40,308,20)
  r0,r1,r2 = v2,v0.a_Graphics,{}
  r3 = r2
  P.initStringBuffer(r3)
  r3 = ""
  r2 = P.append(r2,r3)
  r3 = v0.a_AI[v0.df_I]
  r2 = P.append(r2,r3)
  r2 = P.toString(r2)
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2,120,308,20)
  a.mb_V_Graphics_String_I_I_I(v2,v0.a_Graphics,"Use up, down, left and right to navigate",10,280,20)
  i.ma_V(v0)
  i.mb_V(v0)
  do return end
end
end
