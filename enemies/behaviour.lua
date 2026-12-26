return function(P)
local a,i=P.a,P.i

-- i.java  13259   a(La;I)I
function i.ma_I_La_I(v0,v1)
  local v2,v3,v4
  v2 = 0
  v3 = bit.band(v0.e_AB[v1],255)
  v4 = 0
  ::L16::
  if v4 >= v3 then goto L53 end
  v2 = bit.tobit(v2 + bit.band(v0.f_AB[bit.tobit(bit.tobit(bit.tobit(v0.b_AS[v1] + v4) * 5) + 1)],255))
  v4 = v4 + 1
  goto L16
  ::L53::
  do return v2 end
end

-- i.java  13388   bL()V
function i.mbL_V(v0)
  local v1,r0,r1,r2
  v1 = bit.band(bit.arshift(i.layer[v0.cellX][v0.cellY],8),255)
  if bit.band(i.tick,1) ~= 0 then goto L35 end
  v1 = v1 + 1
  goto L52
  ::L35::
  if v1 ~= 1 then goto L52 end
  i.mb_V_I_I(v0,v0.cellX,v0.cellY)
  ::L52::
  r0,r1,r2 = v1,i.a_ALa[16],0
  r1 = a.ma_I_I(r1,r2)
  if r0 ~= r1 then goto L82 end
  r0,r1,r2 = i.layer[v0.cellX],v0.cellY,-1
  goto L101
  ::L82::
  r0,r1,r2 = i.layer[v0.cellX],v0.cellY,bit.bor(bit.lshift(v1,8),32)
  ::L101::
  r0[r1] = r2
  i.dirty[v0.cellX][v0.cellY] = P.byte(24)
  do return end
end

-- i.java  13413   bM()V
function i.mbM_V(v0)
  local v1,v2,v3,v4,v5,r0
  v1 = v0.cellX
  v2 = v0.cellY
  v3 = bit.arshift(i.layer[v1][v2],8)
  r0 = i.mj_Z_I_I(v1,v2)
  if r0 ~= 0 then goto L53 end
  if i.tiles[v1][v2] == 47 then goto L53 end
  if i.tiles[v1][v2] ~= 48 then goto L57 end
  ::L53::
  r0 = 1
  goto L58
  ::L57::
  r0 = 0
  ::L58::
  v4 = r0
  v5 = i.offsets[v1][v2]
  if v4 ~= 0 then goto L107 end
  r0 = i.md_Z_I_I(v0,v1,v2)
  if r0 == 0 then goto L107 end
  v4 = 1
  if bit.band(v0.playerFlags,4096) == 0 then goto L101 end
  r0 = 0
  goto L105
  ::L101::
  r0 = v0.moveLeft
  ::L105::
  v5 = r0
  ::L107::
  if v4 == 0 then goto L125 end
  if v5 >= 12 then goto L125 end
  i.mr_V_I(v0,v3)
  do return end
  ::L125::
  i.ms_V_I(v0,v3)
  do return end
end
end
