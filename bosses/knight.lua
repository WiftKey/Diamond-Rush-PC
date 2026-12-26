return function(P)
local g,h,i=P.g,P.h,P.i

-- i.java  9810   bs()V
function i.updateKnight(v0)
  local v1,v2,v3,v4,v5,v6,v7,v8,r0,r1,r2
  v1 = i.a_ALg[5]
  if v0.bossState ~= 12 then goto L61 end
  r0 = v0
  r1 = r0
  r1 = r1.bossTimer
  r0,r1,r2 = r1,r0,r1
  r2 = bit.tobit(r2 + 1)
  r1.bossTimer = r2
  if r0 <= 100 then goto L48 end
  v0.bossState = 15
  i.mp_V_I_I(v0,11,11)
  goto L57
  ::L48::
  h.mb_V_I(v0.a_Lh,7)
  ::L57::
  r0 = v1
  goto L1453
  ::L61::
  if v0.bossState ~= -1 then goto L95 end
  if bit.tobit(v0.playerX * 24) < 360 then goto L1456 end
  v0.bossState = 10
  g.ma_V_I(v1,10)
  do return end
  ::L95::
  if v0.bossState == 15 then goto L1456 end
  if v0.bossState == -1 then goto L1456 end
  v2 = -1
  v3 = bit.tobit(bit.tobit(v0.playerX * 24) + 12)
  v4 = bit.tobit(v0.playerY * 24)
  v5 = bit.tobit(v0.ai_I + 24)
  if v0.bossState ~= 13 then goto L166 end
  v2 = 13
  if v3 <= v5 then goto L166 end
  v0.ad_Z = 1
  ::L166::
  if v0.bossHits > 0 then goto L176 end
  goto L191
  ::L176::
  if math.fmod(i.tick,v0.bossHits) ~= 0 then goto L191 end
  r0 = 2
  goto L192
  ::L191::
  r0 = 1
  ::L192::
  v6 = r0
  if v0.bossState == 6 then goto L212 end
  if v0.bossState ~= 7 then goto L229 end
  ::L212::
  if bit.band(i.tick,11) ~= 0 then goto L225 end
  r0 = 2
  goto L227
  ::L225::
  r0 = v6
  ::L227::
  v6 = r0
  ::L229::
  if v0.ac_Z ~= 0 then goto L323 end
  if v0.bossState == 0 then goto L251 end
  if v0.bossState ~= 1 then goto L323 end
  ::L251::
  if v0.bossState ~= 0 then goto L284 end
  v0.dj_I = 36
  v0.dj_I = bit.bxor(v0.dj_I,-1)
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.dj_I + 1)
  goto L287
  ::L284::
  r0,r1 = v0,36
  ::L287::
  r0.dj_I = r1
  if v4 >= 504 then goto L323 end
  if v3 == bit.tobit(v5 + v0.dj_I) then goto L318 end
  if math.fmod(i.tick,76) ~= 0 then goto L323 end
  ::L318::
  v0.ac_Z = 1
  ::L323::
  r0 = v6
  r1 = r0
  r1 = bit.tobit(r1 - 1)
  v6 = r1
  if r0 <= 0 then goto L1146 end
  r0 = v0.bossState
  if r0 == 0 then goto L654 end
  if r0 == 1 then goto L748 end
  if r0 == 2 then goto L1017 end
  if r0 == 3 then goto L940 end
  if r0 == 4 then goto L444 end
  if r0 == 5 then goto L444 end
  if r0 == 6 then goto L536 end
  if r0 == 7 then goto L595 end
  if r0 == 8 then goto L842 end
  if r0 == 9 then goto L891 end
  if r0 == 10 then goto L483 end
  if r0 == 11 then goto L483 end
  if r0 == 13 then goto L408 end
  goto L1099
  ::L408::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L430 end
  r0,r1 = v0,0
  r2 = r1
  v2 = r2
  r0.bossState = r1
  v0.ad_Z = 0
  goto L1099
  ::L430::
  if v0.ad_Z == 0 then goto L1099 end
  g.mb_V(v1)
  goto L1099
  ::L444::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L470 end
  r0 = v0
  if v0.bossState ~= 4 then goto L464 end
  r1 = 0
  goto L465
  ::L464::
  r1 = 1
  ::L465::
  r2 = r1
  v2 = r2
  r0.bossState = r1
  ::L470::
  v0.ac_Z = 0
  v0.dj_I = 0
  goto L1099
  ::L483::
  if v3 <= v5 then goto L502 end
  if v5 >= 504 then goto L502 end
  r0,r1 = v0,1
  goto L518
  ::L502::
  if v3 >= v5 then goto L523 end
  if v5 <= 360 then goto L523 end
  r0,r1 = v0,0
  ::L518::
  r2 = r1
  v2 = r2
  r0.bossState = r1
  ::L523::
  v0.ac_Z = 0
  v0.dj_I = 0
  goto L1099
  ::L536::
  if v4 < 504 then goto L577 end
  if v3 < bit.tobit(v5 - 48) then goto L564 end
  r0,r1 = v0,8
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L564::
  r0 = v0
  r1 = r0
  r0.ai_I = bit.tobit(r1.ai_I - 2)
  goto L1099
  ::L577::
  if v5 < 360 then goto L1099 end
  r0,r1 = v0,0
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L595::
  if v4 < 504 then goto L636 end
  if v3 > bit.tobit(v5 + 48) then goto L623 end
  r0,r1 = v0,9
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L623::
  r0 = v0
  r1 = r0
  r0.ai_I = bit.tobit(r1.ai_I + 2)
  goto L1099
  ::L636::
  if v5 > 504 then goto L1099 end
  r0,r1 = v0,1
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L654::
  if v4 < 504 then goto L700 end
  if v5 <= 360 then goto L700 end
  if v3 >= v5 then goto L687 end
  r0,r1 = v0,6
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L687::
  r0 = v0
  r1 = r0
  r0.ai_I = bit.tobit(r1.ai_I - 1)
  goto L1099
  ::L700::
  if v0.ac_Z == 0 then goto L717 end
  r0,r1 = v0,2
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L717::
  if v5 > 360 then goto L735 end
  r0,r1 = v0,1
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L735::
  r0 = v0
  r1 = r0
  r0.ai_I = bit.tobit(r1.ai_I - 1)
  goto L1099
  ::L748::
  if v4 < 504 then goto L794 end
  if v5 >= 504 then goto L794 end
  if v3 >= v5 then goto L783 end
  r0 = v0
  r1 = r0
  r0.ai_I = bit.tobit(r1.ai_I + 1)
  goto L1099
  ::L783::
  r0,r1 = v0,7
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L794::
  if v0.ac_Z == 0 then goto L811 end
  r0,r1 = v0,3
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L811::
  if v5 < 504 then goto L829 end
  r0,r1 = v0,0
  r2 = r1
  v2 = r2
  r0.bossState = r1
  goto L1099
  ::L829::
  r0 = v0
  r1 = r0
  r0.ai_I = bit.tobit(r1.ai_I + 1)
  goto L1099
  ::L842::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L857 end
  r0,r1 = v0,10
  r2 = r1
  v2 = r2
  r0.bossState = r1
  ::L857::
  if v1.g_I < 4 then goto L1099 end
  if v4 < 504 then goto L1099 end
  if v3 < bit.tobit(v5 - 48) then goto L1099 end
  if v3 > v5 then goto L1099 end
  goto L1091
  ::L891::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L906 end
  r0,r1 = v0,11
  r2 = r1
  v2 = r2
  r0.bossState = r1
  ::L906::
  if v1.g_I < 4 then goto L1099 end
  if v4 < 504 then goto L1099 end
  if v3 < v5 then goto L1099 end
  if v3 > bit.tobit(v5 + 48) then goto L1099 end
  goto L1091
  ::L940::
  if v1.g_I ~= 5 then goto L961 end
  if v1.h_I ~= 0 then goto L961 end
  v0.bj_I = 30
  ::L961::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L986 end
  r0,r1 = v0,11
  r2 = r1
  v2 = r2
  r0.bossState = r1
  v0.ac_Z = 0
  v0.dj_I = 0
  ::L986::
  if v1.g_I < 7 then goto L1099 end
  if v4 >= 504 then goto L1099 end
  if v3 ~= bit.tobit(v5 + v0.dj_I) then goto L1099 end
  goto L1091
  ::L1017::
  if v1.g_I ~= 5 then goto L1038 end
  if v1.h_I ~= 0 then goto L1038 end
  v0.bj_I = 30
  ::L1038::
  r0 = g.ma_Z(v1)
  if r0 == 0 then goto L1063 end
  r0,r1 = v0,10
  r2 = r1
  v2 = r2
  r0.bossState = r1
  v0.ac_Z = 0
  v0.dj_I = 0
  ::L1063::
  if v1.g_I < 7 then goto L1099 end
  if v4 >= 504 then goto L1099 end
  if v3 ~= bit.tobit(v5 + v0.dj_I) then goto L1099 end
  ::L1091::
  i.hurt(v0,1,48,0)
  ::L1099::
  if v4 < 504 then goto L323 end
  if v3 < bit.tobit(v5 - 24) then goto L323 end
  if v3 > bit.tobit(v5 - 24) then goto L323 end
  i.hurt(v0,1,48,i.h_AB[bit.band(v0.playerFlags,7)])
  goto L323
  ::L1146::
  if v0.bossState == 8 then goto L1164 end
  if v0.bossState ~= 9 then goto L1176 end
  ::L1164::
  if v1.g_I ~= 5 then goto L1176 end
  i.mbw_V(v0)
  ::L1176::
  if v0.bossState == 6 then goto L1420 end
  if v0.bossState == 7 then goto L1420 end
  v7 = 21
  ::L1198::
  if v7 >= 23 then goto L1420 end
  v8 = bit.tobit(P.div(v5,24) - 1)
  ::L1214::
  if v8 >= bit.tobit(bit.tobit(P.div(v5,24) - 2) + 4) then goto L1414 end
  if i.tiles[v8][v7] ~= 0 then goto L1408 end
  if bit.band(i.params[v8][v7],7) ~= 3 then goto L1352 end
  if v0.bossState == 13 then goto L1352 end
  r0 = v0
  r1 = r0
  r0.bossHits = bit.tobit(r1.bossHits - 1)
  r0 = v0.bossState
  if r0 == 0 then goto L1340 end
  if r0 == 1 then goto L1345 end
  if r0 == 2 then goto L1340 end
  if r0 == 3 then goto L1345 end
  if r0 == 4 then goto L1340 end
  if r0 == 5 then goto L1345 end
  if r0 == 8 then goto L1340 end
  if r0 == 9 then goto L1345 end
  if r0 == 10 then goto L1340 end
  if r0 == 11 then goto L1345 end
  goto L1352
  ::L1340::
  r0,r1 = v0,4
  goto L1347
  ::L1345::
  r0,r1 = v0,5
  ::L1347::
  r2 = r1
  v2 = r2
  r0.bossState = r1
  ::L1352::
  i.tiles[v8][v7] = P.byte(-1)
  i.mb_V_I_I(v0,v8,v7)
  i.tiles[v8][v7] = P.byte(30)
  i.dirty[v8][v7] = P.byte(24)
  i.params[v8][v7] = 4
  i.playSound(v0,14)
  ::L1408::
  v8 = v8 + 1
  goto L1214
  ::L1414::
  v7 = v7 + 1
  goto L1198
  ::L1420::
  if v0.bossHits > 0 then goto L1441 end
  v0.bossState = 12
  v0.bossTimer = 0
  v2 = 12
  ::L1441::
  if v2 == -1 then goto L1452 end
  g.ma_V_I(v1,v2)
  do return end
  ::L1452::
  r0 = v1
  ::L1453::
  g.mb_V(r0)
  ::L1456::
  do return end
end
end
