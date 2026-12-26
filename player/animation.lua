return function(P)
local a,g,i=P.a,P.g,P.i

-- i.java  5928   az()V
function i.maz_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,r0,r1
  if v0.C_Z == 0 then goto L8 end
  do return end
  ::L8::
  v1 = v0.playerX
  v2 = v0.playerY
  v3 = i.tick
  v4 = bit.band(v0.playerFlags,7)
  if bit.band(v0.playerFlags,16384) ~= 0 then goto L46 end
  r0 = 0
  goto L47
  ::L46::
  r0 = 3
  ::L47::
  v5 = r0
  v6 = i.a_ALg[v5]
  r0 = i.mb_Z(v0)
  v7 = r0
  if bit.band(v0.playerFlags,2048) ~= 0 then goto L81 end
  r0 = v0.bQ_I
  goto L88
  ::L81::
  r0 = bit.band(v0.playerFlags,7)
  ::L88::
  v8 = r0
  if v0.c_Z ~= 0 then goto L98 end
  do return end
  ::L98::
  v0.bv_I = bit.tobit(bit.tobit(bit.tobit(v1 * 24) + bit.tobit(i.g_AB[v8] * v0.moveLeft)) - v0.cameraX)
  v0.bw_I = bit.tobit(bit.tobit(bit.tobit(v2 * 24) + bit.tobit(i.g_AB[bit.tobit(v8 + 8)] * v0.moveLeft)) - v0.cameraY)
  if P.compare(v0.b_J,0) <= 0 then goto L168 end
  if bit.band(bit.arshift(v3,1),1) ~= 0 then goto L621 end
  ::L168::
  if v0.freezeTicks > 0 then goto L621 end
  v6.a_I = v0.bv_I
  v6.b_I = v0.bw_I
  if i.water == nil then goto L278 end
  if v7 == 0 then goto L278 end
  if v4 == 1 then goto L278 end
  if v4 == 3 then goto L278 end
  if i.water[v1][bit.tobit(v2 + 1)] == 0 then goto L278 end
  r0 = i.mj_Z_I_I(v1,bit.tobit(v2 + 1))
  if r0 == 0 then goto L278 end
  r0 = bit.tobit(bit.arshift(v3,1) + v1)
  r1 = r0
  v9 = r1
  v10 = math.fmod(r0,4)
  if bit.band(P.div(v9,4),1) ~= 1 then goto L266 end
  v10 = bit.tobit(4 - v10)
  ::L266::
  r0 = v6
  r1 = r0
  r0.b_I = bit.tobit(r1.b_I + v10)
  ::L278::
  g.ma_V(v6)
  g.ma_V_Graphics(v6,v0.a_Graphics)
  r0 = v6.f_I
  r1 = r0
  v9 = r1
  if r0 ~= 47 then goto L317 end
  if v6.g_I ~= 0 then goto L317 end
  r0 = 1
  goto L318
  ::L317::
  r0 = 0
  ::L318::
  i.D_Z = r0
  r0 = v9
  if r0 == 17 then goto L579 end
  if r0 == 18 then goto L579 end
  if r0 == 40 then goto L372 end
  if r0 == 47 then goto L372 end
  if r0 == 48 then goto L372 end
  goto L621
  ::L372::
  r0 = v6.g_I
  if v9 ~= 40 then goto L389 end
  r1 = 13
  goto L391
  ::L389::
  r1 = 6
  ::L391::
  if r0 > r1 then goto L401 end
  if v9 ~= 47 then goto L621 end
  ::L401::
  v10 = 0
  if v0.aA_I == 30 then goto L431 end
  if v0.aA_I == 31 then goto L431 end
  if v0.aA_I ~= 32 then goto L435 end
  ::L431::
  v10 = -2
  ::L435::
  if i.a_AAImage[v0.aA_I] ~= nil then goto L490 end
  r0,r1 = i.a_ALa,v0.aA_I
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v0.a_Graphics,v0.aB_I,bit.tobit(v6.a_I + v10),bit.tobit(v6.b_I - 24),0,0,0)
  goto L531
  ::L490::
  P.drawImage(v0.a_Graphics,i.a_AAImage[v0.aA_I][v0.aB_I],bit.tobit(v6.a_I + v10),bit.tobit(v6.b_I - 24),0)
  goto L531
  ::L531::
  if v0.aC_I <= 0 then goto L621 end
  i.ma_V_Graphics_I_I_I_Image_I(v0.a_Graphics,bit.tobit(v6.a_I + 24),bit.tobit(v6.b_I - 10),v0.aC_I,i.a_ALa[0].a_AAImage[0],0)
  goto L621
  ::L579::
  if v6.g_I ~= 0 then goto L621 end
  P.drawImage(v0.a_Graphics,i.a_AAImage[v0.aA_I][v0.aB_I],v6.a_I,bit.tobit(v6.b_I - 12),0)
  ::L621::
  if v7 == 0 or i.tiles[v1][v2] ~= 0 then return end
  v9 = bit.band(i.params[v1][v2],7)
  v10 = i.offsets[v1][v2]
  r0,r1 = i.a_ALa,1
  r1 = i.ma_I_I(r1)
  local frame = i.stoneFrame(i.params[v1][v2])
  local x = v1*24 - v0.cameraX + i.g_AB[v9]*v10
  local y = v2*24 - v0.cameraY + i.g_AB[v9+8]*v10
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v0.a_Graphics,frame,x,y,0,0,0)
end
end
