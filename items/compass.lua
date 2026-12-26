return function(P)
local i=P.i

-- i.java  9677   bp()V
function i.mbp_V(v0)
  local v1,v2,v3,r0,r1
  v1 = bit.tobit(i.k_AB[bit.lshift(v0.ax_I,1)] - v0.playerX)
  v2 = bit.tobit(i.k_AB[bit.tobit(bit.lshift(v0.ax_I,1) + 1)] - v0.playerY)
  if v0.i_B ~= 2 then goto L56 end
  if v0.ax_I ~= 2 then goto L56 end
  v1 = 10
  v2 = -8
  ::L56::
  if v2 ~= 0 then goto L75 end
  if v1 >= 0 then goto L70 end
  r0,r1 = v0,12
  goto L221
  ::L70::
  r0,r1 = v0,4
  goto L221
  ::L75::
  if v1 ~= 0 then goto L94 end
  if v2 >= 0 then goto L88 end
  r0,r1 = v0,0
  goto L221
  ::L88::
  r0,r1 = v0,8
  goto L221
  ::L94::
  r0 = P.div(bit.tobit(v1 * 128),v2)
  r1 = r0
  v3 = r1
  if r0 <= 0 then goto L167 end
  if v3 >= 128 then goto L129 end
  if v1 <= 0 then goto L123 end
  r0,r1 = v0,7
  goto L221
  ::L123::
  r0,r1 = v0,15
  goto L221
  ::L129::
  if v3 <= 128 then goto L151 end
  if v1 <= 0 then goto L145 end
  r0,r1 = v0,5
  goto L221
  ::L145::
  r0,r1 = v0,13
  goto L221
  ::L151::
  if v1 <= 0 then goto L161 end
  r0,r1 = v0,6
  goto L221
  ::L161::
  r0,r1 = v0,14
  goto L221
  ::L167::
  if v3 <= -128 then goto L188 end
  if v1 >= 0 then goto L183 end
  r0,r1 = v0,9
  goto L221
  ::L183::
  r0,r1 = v0,1
  goto L221
  ::L188::
  if v3 >= -128 then goto L209 end
  if v1 >= 0 then goto L204 end
  r0,r1 = v0,11
  goto L221
  ::L204::
  r0,r1 = v0,3
  goto L221
  ::L209::
  if v1 >= 0 then goto L219 end
  r0,r1 = v0,10
  goto L221
  ::L219::
  r0,r1 = v0,2
  ::L221::
  r0.ac_I = r1
  do return end
end
end
