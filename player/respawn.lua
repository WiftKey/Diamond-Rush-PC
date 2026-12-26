return function(P)
local i=P.i

-- i.java  9167   bl()V
function i.respawn(v0)
  local r0,r1,r2,r3
  r0 = v0
  r1 = r0
  r0.lives = bit.tobit(r1.lives - 1)
  r0 = v0
  r1 = r0
  r0.bd_I = bit.tobit(r1.bd_I + 1)
  if v0.lives < 0 then goto L66 end
  i.restoreCheckpoint(v0)
  v0.health = i.i_AB[8]
  i.mB_V(v0)
  v0.playerFlags = 0
  v0.freezeTicks = 0
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.k_B = r3
  r0.j_B = r1
  do return end
  ::L66::
  i.state = 12
  do return end
end
end
