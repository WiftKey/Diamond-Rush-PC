return function(P)
local h,i=P.h,P.i

-- i.java  11407   d()V
function i.md_V()
  i.state = 3
  do return end
end

-- i.java  11411   bB()V
function i.openPause(v0)
  local r0,r1,r2,r3
  i.state = 2
  i.U_Z = 1
  i.ma_V_I(v0,1)
  i.mB_V(v0)
  if i.a_ALa[18] ~= nil then goto L39 end
  r0,r1,r2,r3 = i.a_ALa,18,"/ui.f",3
  r2 = i.ma_La_String_I(r2,r3)
  r0[r1] = r2
  ::L39::
  do return end
end

-- i.java  11421   e()V
function i.me_V(v0)
  local r0,r1
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.n_J = (r1 - v0.a_J)
  v0.ae_Z = 1
  r0 = nil
  r1 = h.ma_Z()
  if i.state == 30 then goto L41 end
  if i.state ~= 4 then goto L52 end
  ::L41::
  r0 = h.ma_Z()
  if r0 == 0 then goto L52 end
  v0.af_Z = 1
  ::L52::
  h.me_V(v0.a_Lh)
  do return end
end

-- i.java  11432   showNotify()V
function i.showNotify(v0)
  if v0.ae_Z == 0 then goto L11 end
  i.resume(v0)
  ::L11::
  do return end
end

-- i.java  11438   hideNotify()V
function i.hideNotify(v0)
  if v0.ae_Z ~= 0 then goto L11 end
  i.me_V(v0)
  ::L11::
  do return end
end
end
