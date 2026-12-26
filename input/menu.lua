return function(P)
local i=P.i

-- i.java  7903   bb()V
function i.menuInput(v0)
  if P.about then return require("input.about").input(P) end
  if v0.bo_I==5 then return require("input.settings").input(P) end
  local r0,r1
  if v0.dd_I < 0 then goto L20 end
  if v0.dd_I > 2 then goto L20 end
  i.keyMask = 0
  do return end
  ::L20::
  -- Back always chooses the safe row, even when the pointer is over Yes.
  if i.ma_Z_I(64)~=0 and (v0.bo_I==7 or v0.bo_I==1) then
    v0.bq_I,v0.dd_I,v0.i_J=0,1,P.currentTimeMillis()-100
    i.keyMask=0
    return
  end
  r0 = i.ma_Z_I(4097)
  if r0 == 0 then goto L78 end
  i.mx_V(v0)
  if v0.bo_I ~= 0 then goto L75 end
  if v0.bq_I ~= 1 then goto L75 end
  if v0.W_Z ~= 0 then goto L75 end
  i.mx_V(v0)
  ::L75::
  goto L187
  ::L78::
  r0 = i.ma_Z_I(262146)
  if r0 == 0 then goto L136 end
  i.my_V(v0)
  if v0.bo_I ~= 0 then goto L133 end
  if v0.bq_I ~= 1 then goto L133 end
  if v0.W_Z ~= 0 then goto L133 end
  i.my_V(v0)
  ::L133::
  goto L187
  ::L136::
  r0 = i.ma_Z_I(32944)
  if r0 == 0 then goto L175 end
  if v0.dd_I < 0 then goto L160 end
  if v0.dd_I <= 2 then goto L187 end
  ::L160::
  v0.dd_I = 0
  r0 = v0
  r1 = P.currentTimeMillis()
  r0.i_J = r1
  goto L187
  ::L175::
  r0 = i.ma_Z_I(64)
  if r0 == 0 then goto L187 end
  i.mbc_V(v0)
  ::L187::
  i.keyMask = 0
  do return end
end

-- i.java  7938   bc()V
function i.mbc_V(v0)
  local r0
  r0 = v0.bo_I
  if r0 == -1 then goto L48 end
  if r0 == 2 then goto L96 end
  if r0 == 4 then goto L118 end
  if r0 == 5 then goto L49 end
  goto L123
  ::L48::
  do return end
  ::L49::
  i.U_Z = 1
  i.V_Z = 0
  if i.state ~= 2 then goto L77 end
  i.ma_V_I(v0,1)
  i.mB_V(v0)
  i.V_Z = 1
  ::L77::
  if i.state ~= 4 then goto L123 end
  i.ma_V_I(v0,0)
  i.playSound(v0,19)
  do return end
  ::L96::
  i.state = 9
  i.ma_V_I(v0,0)
  v0.br_I = 8
  v0.bs_I = 0
  do return end
  ::L118::
  i.ma_V_I(v0,2)
  ::L123::
  do return end
end
end
