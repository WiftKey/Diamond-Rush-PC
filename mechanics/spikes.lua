return function(P)
local i=P.i

-- i.java  9639   bo()V
function i.spikePhase(v0)
  local v1,r0,r1
  r0 = math.fmod(i.tick,89)
  r1 = r0
  v1 = r1
  if r0 >= 15 then goto L18 end
  r0,r1 = v0,0
  goto L64
  ::L18::
  if v1 >= 45 then goto L38 end
  r0,r1 = v0,P.div(bit.tobit(48 * bit.tobit(v1 - 15)),30)
  goto L64
  ::L38::
  if v1 >= 60 then goto L50 end
  r0,r1 = v0,48
  goto L64
  ::L50::
  r0,r1 = v0,bit.tobit(48 - P.div(bit.tobit(48 * bit.tobit(v1 - 60)),30))
  ::L64::
  r0.aI_I = r1
  r0 = v0
  if v0.aI_I <= 0 then goto L89 end
  r1 = bit.tobit(P.div(bit.tobit(v0.aI_I - 1),24) + 2)
  goto L90
  ::L89::
  r1 = 1
  ::L90::
  r0.aJ_I = r1
  r0 = math.fmod(i.tick,44)
  r1 = r0
  v1 = r1
  if r0 >= 7 then goto L111 end
  r0,r1 = v0,0
  goto L157
  ::L111::
  if v1 >= 22 then goto L131 end
  r0,r1 = v0,P.div(bit.tobit(48 * bit.tobit(v1 - 7)),15)
  goto L157
  ::L131::
  if v1 >= 30 then goto L143 end
  r0,r1 = v0,48
  goto L157
  ::L143::
  r0,r1 = v0,bit.tobit(48 - P.div(bit.tobit(48 * bit.tobit(v1 - 30)),15))
  ::L157::
  r0.aK_I = r1
  r0 = v0
  if v0.aK_I <= 0 then goto L182 end
  r1 = bit.tobit(P.div(bit.tobit(v0.aK_I - 1),24) + 2)
  goto L183
  ::L182::
  r1 = 1
  ::L183::
  r0.aL_I = r1
  do return end
end
end
