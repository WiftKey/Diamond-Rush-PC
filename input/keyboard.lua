return function(P)
local i=P.i

-- i.java  764   a(I)Z
function i.ma_Z_I(v0)
  if bit.band(i.keyMask,v0) == 0 then goto L10 end
  do return 1 end
  ::L10::
  do return 0 end
end

-- i.java  768   keyPressed(I)V
function i.press(v0,v1)
  local v2,r0
  r0 = i.mg_I_I(v1)
  v2 = r0
  i.keyMask = bit.bor(i.keyMask,v2)
  v0.b_Z = 0
  do return end
end

-- i.java  774   keyReleased(I)V
function i.release(v0,v1)
  local r0,r1
  r0,r1 = i.keyMask,v1
  r1 = i.mg_I_I(r1)
  i.keyMask = bit.band(r0,bit.bxor(r1,-1))
  v0.b_Z = 1
  do return end
end
end
