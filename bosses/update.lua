return function(P)
local i=P.i

-- i.java  9757   bq()V
function i.mbq_V(v0)
  local r0
  r0 = v0.i_B
  if r0 == 1 then goto L49 end
  if r0 == 2 then goto L40 end
  if r0 == 3 then goto L54 end
  if r0 == 4 then goto L59 end
  if r0 == 5 then goto L64 end
  goto L68
  ::L40::
  i.mbA_V(v0)
  i.mbr_V(v0)
  do return end
  ::L49::
  i.mbz_V(v0)
  do return end
  ::L54::
  i.updateYeti(v0)
  do return end
  ::L59::
  i.updateAnaconda(v0)
  do return end
  ::L64::
  i.updateKnight(v0)
  ::L68::
  do return end
end

-- i.java  9777   br()V
function i.mbr_V(v0)
  local r0
  r0 = i.md_Z_I_I(v0,61,3)
  if r0 == 0 then goto L37 end
  if v0.moveLeft ~= 6 then goto L37 end
  i.md_V_I_I_I(v0,v0.playerX,v0.playerY,5)
  v0.c_Z = 0
  ::L37::
  if v0.a_Lc ~= nil then goto L96 end
  r0 = i.md_Z_I_I(v0,60,3)
  if r0 ~= 0 then goto L64 end
  r0 = i.md_Z_I_I(v0,61,3)
  if r0 == 0 then goto L96 end
  ::L64::
  i.mb_V_Z(v0,1)
  v0.M_Z = 1
  i.mcs_V(v0)
  i.releaseAssets(v0)
  v0.worldId = 0
  v0.levelId = 0
  i.mt_V(v0)
  ::L96::
  if v0.aD_I ~= 2 then goto L114 end
  i.layer[11][50] = -1
  ::L114::
  do return end
end

-- i.java  9798   k(II)V
function i.mk_V_I_I(v0,v1,v2)
  local v3,v4,v5,v6,r0
  v3 = -1
  ::L2::
  if v3 >= 2 then goto L74 end
  v4 = -1
  ::L10::
  if v4 >= 2 then goto L68 end
  v5 = bit.tobit(P.div(bit.tobit(v0.cameraX + v1),24) + v4)
  v6 = bit.tobit(P.div(bit.tobit(v0.cameraY + v2),24) + v3)
  r0 = i.md_Z_I_I(v0,v5,v6)
  if r0 == 0 then goto L62 end
  i.hurt(v0,1,48,0)
  ::L62::
  v4 = v4 + 1
  goto L10
  ::L68::
  v3 = v3 + 1
  goto L2
  ::L74::
  do return end
end
end
