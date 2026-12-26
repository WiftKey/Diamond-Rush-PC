return function(P)
local i=P.i

-- i.java  753   a(I)V
function i.ma_V_I(v0,v1)
  v0.bp_I = v0.bo_I
  v0.x_Z = 0
  v0.bq_I = 0
  v0.bo_I = v1
  if v1==5 then P.settings.selected=1 end
  v0.cW_I = 0
  if v1 < 0 then goto L36 end
  i.mal_V(v0)
  ::L36::
  do return end
end
end
