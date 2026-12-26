return function(P)
local i=P.i

-- i.java  779   g()V
function i.resetClock(v0)
  local r0,r1
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.a_J = r1
  i.tick = 0
  i.frames = 0
  v0.Z_I = 0
  do return end
end

-- i.java  786   a(J)V
function i.ma_V_J(v0)
  local v1,r0
  if P.compare(v0,0) > 0 then goto L7 end
  do return end
  ::L7::
  r0 = P.currentTimeMillis()
  do return end
end
end
