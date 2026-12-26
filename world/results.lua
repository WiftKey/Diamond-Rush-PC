return function(P)
local i=P.i

-- i.java  9090   bi()V
function i.mbi_V(v0)
  local r0,r1
  r0 = v0.aM_I
  if r0 == 0 then goto L44 end
  if r0 == 1 then goto L74 end
  if r0 == 2 then goto L116 end
  if r0 == 3 then goto L146 end
  if r0 == 4 then goto L176 end
  goto L210
  ::L44::
  if i.tick > 40 then goto L59 end
  if v0.s_Z == 0 then goto L210 end
  ::L59::
  r0 = v0
  r1 = r0
  r0.aM_I = bit.tobit(r1.aM_I + 1)
  i.resetClock(v0)
  do return end
  ::L74::
  if i.tick <= bit.lshift(v0.gems,1) then goto L94 end
  if i.tick > 40 then goto L101 end
  ::L94::
  if v0.s_Z == 0 then goto L210 end
  ::L101::
  r0 = v0
  r1 = r0
  r0.aM_I = bit.tobit(r1.aM_I + 1)
  i.resetClock(v0)
  do return end
  ::L116::
  if i.tick > 40 then goto L131 end
  if v0.s_Z == 0 then goto L210 end
  ::L131::
  r0 = v0
  r1 = r0
  r0.aM_I = bit.tobit(r1.aM_I + 1)
  i.resetClock(v0)
  do return end
  ::L146::
  if i.tick > 10 then goto L161 end
  if v0.s_Z == 0 then goto L210 end
  ::L161::
  r0 = v0
  r1 = r0
  r0.aM_I = bit.tobit(r1.aM_I + 1)
  i.resetClock(v0)
  do return end
  ::L176::
  if i.tick > 10 then goto L191 end
  if v0.s_Z == 0 then goto L210 end
  ::L191::
  r0 = v0
  r1 = r0
  r0.aM_I = bit.tobit(r1.aM_I + 1)
  i.resetClock(v0)
  v0.s_Z = 0
  ::L210::
  do return end
end

-- i.java  9130   a(I)J
function i.ma_J_I(v0,v1)
  local v2,v3,v4,r0,r1
  v2 = 0
  ::L2::
  if v2 >= 12 then goto L58 end
  v3 = 0
  ::L10::
  if v3 >= 12 then goto L52 end
  r0 = i.a_AAJ[v2][v3]
  r1 = r0
  v4 = r1
  if P.compare(r0,0) == 0 then goto L46 end
  r0 = i.ma_I_J_B_B(v4,6,5)
  if r0 ~= v1 then goto L46 end
  do return v4 end
  ::L46::
  v3 = v3 + 1
  goto L10
  ::L52::
  v2 = v2 + 1
  goto L2
  ::L58::
  do return -1 end
end

-- i.java  9143   bj()V
function i.mbj_V(v0)
  local v1,r0
  r0 = i.ma_J_I(v0,v0.levelId)
  v1 = r0
  if v0.levelId == 0 then goto L27 end
  r0 = i.ma_I_J_B_B(v1,11,3)
  if r0 <= 1 then goto L81 end
  ::L27::
  if P.compare(v1,0) < 0 then goto L81 end
  r0 = i.ma_B_I_I(v0,v0.worldId,bit.tobit(v0.levelId + 1))
  if bit.band(r0,64) ~= 0 then goto L81 end
  i.eb_I = bit.tobit(v0.levelId + 1)
  i.ma_V_I_I_B(v0,v0.worldId,i.eb_I,64)
  v0.ab_Z = 1
  do return end
  ::L81::
  i.eb_I = v0.levelId
  do return end
end

-- i.java  9154   bk()V
function i.mbk_V(v0)
  i.mct_V(v0)
  do return end
end
end
