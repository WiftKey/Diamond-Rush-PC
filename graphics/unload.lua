return function(P)
local i=P.i

-- i.java  2489   C()V
function i.mC_V(v0)
  local v1
  if P.compare(P.long(bit.band(P.long(v0.d_J),1)),0) ~= 0 then goto L38 end
  v1 = 0
  ::L13::
  if v1 >= 5 then goto L38 end
  i.a_ALa[13].a_AAImage[0][v1] = nil
  v1 = v1 + 1
  goto L13
  ::L38::
  do return end
end
end
