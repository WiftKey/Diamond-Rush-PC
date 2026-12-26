return function(P)
local i=P.i

-- i.java  9158   d(III)V
function i.md_V_I_I_I(v0,v1,v2,v3)
  local v4
  v4 = bit.lshift(v0.T_I,1)
  i.a_AB[v4] = P.byte(P.byte(v1))
  i.a_AB[bit.tobit(v4 + 1)] = P.byte(P.byte(v2))
  i.c_AB[v0.T_I] = P.byte(P.byte(v3))
  i.b_AB[v0.T_I] = P.byte(0)
  v0.T_I = bit.band(bit.tobit(v0.T_I + 1),7)
  do return end
end
end
