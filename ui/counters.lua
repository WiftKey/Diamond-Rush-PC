return function(P)
local a,g,i=P.a,P.g,P.i

-- i.java  5856   av()V
function i.mav_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,r0,r1
  v1 = i.tick
  v2 = i.a_ALg[2]
  if bit.tobit(v0.cameraY + v0.bk_I) >= 1008 then goto L117 end
  if bit.tobit(v0.cameraY + v0.bk_I) <= 592 then goto L117 end
  v2.a_I = bit.tobit(240 - v0.cameraX)
  v2.b_I = bit.tobit(1008 - v0.cameraY)
  g.ma_V(v2)
  g.ma_V_Graphics(v2,v0.a_Graphics)
  v2.a_I = bit.tobit(336 - v0.cameraX)
  v2.b_I = bit.tobit(1008 - v0.cameraY)
  g.ma_V(v2)
  v2.e_I = 1
  g.ma_V_Graphics(v2,v0.a_Graphics)
  ::L117::
  if v0.bj_I <= 10 then goto L130 end
  i.maw_V(v0)
  ::L130::
  v5 = bit.tobit(bit.tobit(bit.tobit(v0.mapHeight * 24) - v0.aa_I) - v0.cameraY)
  r0 = bit.tobit(168 - v0.cameraX)
  r1 = r0
  v6 = r1
  v7 = r0
  v8 = bit.tobit(v6 + 240)
  ::L170::
  if v6 > -24 then goto L183 end
  v6 = v6 + 24
  goto L170
  ::L183::
  v9 = i.a_ALg[1]
  if v0.aa_I >= 816 then goto L209 end
  if v9.f_I ~= 2 then goto L288 end
  ::L209::
  if v0.aa_I <= 816 then goto L288 end
  v10 = bit.tobit(v5 + 20)
  ::L226::
  if v10 >= 320 then goto L288 end
  v11 = v6
  ::L238::
  if v11 >= v8 then goto L282 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(v9.a_La,v0.a_Graphics,1,math.fmod(bit.tobit(bit.tobit(bit.arshift(v1,1) + v11) + v10),2),v11,v10,0,0,0)
  v11 = v11 + 24
  goto L238
  ::L282::
  v10 = v10 + 24
  goto L226
  ::L288::
  if v2.f_I ~= 2 then goto L352 end
  v9.e_I = 0
  v9.a_I = bit.tobit(v7 + 120)
  v9.b_I = v5
  g.ma_V(v9)
  g.ma_V_Graphics(v9,v0.a_Graphics)
  v9.e_I = 1
  g.ma_V_Graphics(v9,v0.a_Graphics)
  i.may_V(v0)
  ::L352::
  do return end
end

-- i.java  5905   aw()V
function i.maw_V(v0)
  local v1,v2,v3,v4,r0,r1
  v1 = 3
  ::L2::
  if v1 >= 13 then goto L75 end
  r0 = bit.tobit(10 * bit.tobit(P.div(bit.tobit(2 * v1),5) + 1))
  r1 = r0
  v2 = r1
  v3 = math.fmod(bit.tobit(bit.tobit(r0 + P.div(i.tick,v2)) * v1),240)
  v4 = math.fmod(bit.tobit(P.div(320,v2) * i.tick),320)
  P.drawImage(v0.a_Graphics,i.a_AAImage[27][bit.band(v1,1)],v3,v4,0)
  v1 = v1 + 2
  goto L2
  ::L75::
  do return end
end

-- i.java  5914   ax()V
function i.max_V(v0)
  if v0.r_Z == 0 then goto L57 end
  if v0.a_Lc ~= nil then goto L57 end
  if v0.bm_I ~= -1 then goto L57 end
  require("ui.key_prompt").world(P,v0.a_Graphics,6,v0.bv_I,v0.bw_I-24)
  ::L57::
  do return end
end

-- i.java  5920   ay()V
function i.may_V(v0)
  local v1,v2,v3,r0
  v1 = v0.a_Graphics
  v3 = math.fmod(bit.lshift(i.tick,3),160)
  if bit.band(P.div(i.tick,160),1) ~= 0 then goto L35 end
  r0 = bit.tobit(160 - v3)
  goto L38
  ::L35::
  r0 = bit.tobit(0 + v3)
  ::L38::
  v2 = r0
  P.setColor(v1,255,v2,0)
  -- The original outline surrounds the screen, not a 240px region of the world.
  P.display.heatBorder=v1.c
  do return end
end
end
