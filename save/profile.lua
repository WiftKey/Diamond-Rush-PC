return function(P)
local i=P.i

-- i.java  2779   c()I
function i.mc_I()
  local v0,r0,r1
  r0 = i.i_AB[12]
  r1 = r0
  v0 = r1
  do return r0 end
end

-- i.java  2784   j(I)V
function i.mj_V_I(v0)
  i.i_AB[12] = P.byte(P.byte(v0))
  do return end
end

-- i.java  2788   a()Z
function i.ma_Z()
  if i.i_AB ~= nil then goto L8 end
  do return 0 end
  ::L8::
  if i.i_AB[13] ~= 0 then goto L19 end
  do return 0 end
  ::L19::
  do return 1 end
end

-- i.java  2792   b(Z)V
function i.mb_V_Z(v0,v1)
  local r0,r1,r2
  r0,r1 = i.i_AB,13
  if v1 == 0 then goto L13 end
  r2 = 1
  goto L14
  ::L13::
  r2 = 0
  ::L14::
  r0[r1] = P.byte(r2)
  i.writeProfile(v0)
  do return end
end

-- i.java  2797   D()V
function i.mD_V(v0)
  local r0,r1,r2,r3
  r0,r1,r2,r3 = v0,v0,v0.worldId,v0.levelId
  r1 = i.mc_I_I_I(r1,r2,r3)
  r0.ba_I = r1
  do return end
end

-- i.java  2801   E()V
function i.mE_V(v0)
  local r0,r1,r2,r3,r4,r5,r6
  v0.H_Z = 0
  i.mJ_V(v0)
  i.ma_V_I_I(v0,v0.worldId,i.eb_I)
  r0,r1,r2,r3,r4,r5,r6 = v0,v0.worldId,v0.levelId,v0.bb_I,v0,v0.worldId,v0.levelId
  r4 = i.mb_I_I_I(r4,r5,r6)
  i.mb_V_I_I_I(r0,r1,r2,bit.tobit(r3 + r4))
  i.writeProfile(v0)
  do return end
end

-- i.java  2809   F()V
function i.readProfile(v0)
  local v1,r0,r1
  r0 = P.openRecordStore("DiamondRush",1)
  r1 = r0
  v1 = r1
  r0 = P.getRecord(r0,1)
  i.i_AB = r0
  v0.cw_I = i.i_AB.n
  do return end
end

-- i.java  2819   G()V
function i.writeProfile(v0)
  local v1,r0,r1
  v0.M_Z = 0
  r0 = P.openRecordStore("DiamondRush",1)
  r1 = r0
  v1 = r1
  r0 = P.getNumRecords(r0)
  if r0 ~= 0 then goto L36 end
  r0 = P.addRecord(v1,i.i_AB,0,v0.cw_I)
  goto L49
  ::L36::
  P.setRecord(v1,1,i.i_AB,0,v0.cw_I)
  ::L49::
  do return end
end

-- i.java  2835   H()V
function i.readPreferences(v0)
  local v1,r0
  v1 = nil
  r0 = P.openRecordStore("Preferences",0)
  v1 = r0
  goto L14
  ::L14::
  i.j_AB = P.array(0,1)
  if v1 ~= nil then goto L57 end
  r0 = P.openRecordStore("Preferences",1)
  v1 = r0
  i.j_AB[0] = P.byte(0)
  v0.cv_I = i.j_AB.n
  i.writePreferences(v0)
  do return end
  ::L57::
  r0 = P.getRecord(v1,1)
  i.j_AB = r0
  v0.cv_I = i.j_AB.n
  do return end
end

-- i.java  2863   I()V
function i.writePreferences(v0)
  local v1,r0,r1
  r0 = P.openRecordStore("Preferences",1)
  r1 = r0
  v1 = r1
  r0 = P.getNumRecords(r0)
  if r0 ~= 0 then goto L31 end
  r0 = P.addRecord(v1,i.j_AB,0,v0.cv_I)
  goto L44
  ::L31::
  P.setRecord(v1,1,i.j_AB,0,v0.cv_I)
  ::L44::
  do return end
end
end
