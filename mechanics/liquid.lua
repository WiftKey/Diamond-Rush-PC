return function(P)
local i=P.i

-- i.java  16179   g(B)V
function i.mg_V_B(v0,v1)
  local v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,r0,r1,r2,r3
  r0 = i.readFluid(v1,14,6)
  v2 = r0
  r0 = i.readFluid(v1,20,6)
  v3 = r0
  r0 = i.readFluid(v1,0,7)
  v4 = r0
  r0 = i.readFluid(v1,7,7)
  v5 = r0
  r0 = i.readFluid(v1,47,2)
  v6 = r0
  r0 = i.readFluid(v1,54,3)
  r0 = P.byte(r0)
  r1 = r0
  v7 = r1
  r0 = i.ma_I_B_B_B(r0,6,7)
  v8 = P.byte(r0)
  r0 = v6
  if r0 == 0 then goto L506 end
  if r0 == 1 then goto L96 end
  goto L1035
  ::L96::
  r0 = i.readFluid(v1,49,5)
  v9 = P.byte(r0)
  if v0.dB_I == 0 then goto L1035 end
  if math.fmod(v0.dB_I,v9) ~= 0 then goto L1035 end
  v0.dB_I = 0
  r0 = i.readFluid(v1,26,2)
  v10 = P.byte(r0)
  r0 = i.readFluid(v1,57,1)
  v11 = P.byte(r0)
  if v10 < 0 then goto L1035 end
  if v11 == 1 then goto L372 end
  r0 = 0
  ::L160::
  r1 = r0
  v12 = r1
  if r0 >= v9 then goto L215 end
  i.ma_V_I_I_B_B_B_B(v0,bit.tobit(v2 - v12),v3,v10,7,3,4)
  i.writeFluid(v0,v1,v10,43,2)
  i.ma_V_I_I_B_B_B_B(v0,bit.tobit(v2 - v12),v3,v10,v1,0,3)
  r0 = P.byte(bit.tobit(v12 + 1))
  goto L160
  ::L215::
  if v0.dt_I <= 0 then goto L362 end
  v12 = v10
  v13 = v3
  r0 = P.byte(bit.tobit(v12 + 1))
  r1 = r0
  v12 = r1
  if r0 <= 2 then goto L247 end
  v12 = 0
  v13 = v13 + 1
  ::L247::
  r0 = 0
  ::L248::
  r1 = r0
  v14 = r1
  if r0 >= v9 then goto L362 end
  if P.byte(bit.tobit(i.tiles[bit.tobit(v2 - v14)][v13] - 80)) >= 0 then goto L354 end
  if i.tiles[bit.tobit(v2 - v14)][v13] == 10 then goto L354 end
  if i.tiles[bit.tobit(v2 - v14)][v13] == 37 then goto L354 end
  if i.tiles[bit.tobit(v2 - v14)][v13] == 34 then goto L354 end
  if i.tiles[bit.tobit(v2 - v14)][v13] == 35 then goto L354 end
  i.ma_V_I_I_B_B_B_B(v0,bit.tobit(v2 - v14),v13,v12,8,3,4)
  ::L354::
  r0 = P.byte(bit.tobit(v14 + 1))
  goto L248
  ::L362::
  r0 = v0
  r1 = r0
  r0.dt_I = bit.tobit(r1.dt_I + 1)
  ::L372::
  if v11 == 1 then goto L399 end
  if v5 >= v4 then goto L390 end
  if v8 ~= 0 then goto L465 end
  ::L390::
  if v10 ~= v0.v_B then goto L465 end
  ::L399::
  if v11 ~= 1 then goto L414 end
  i.writeFluid(v0,v1,0,57,1)
  ::L414::
  i.writeFluid(v0,v1,3,28,3)
  if v8 ~= 0 then goto L465 end
  i.ma_V_B_B_B_B(v0,v7,3,0,4)
  i.writeFluid(v0,v1,5,28,3)
  if v0.ds_I ~= -1 then goto L464 end
  v0.dB_I = -1
  v0.x_B = 4
  ::L464::
  do return end
  ::L465::
  if v10 ~= 0 then goto L489 end
  i.writeFluid(v0,v1,0,47,2)
  i.writeFluid(v0,v1,2,26,2)
  do return end
  ::L489::
  r0,r1,r2 = v0,v1,P.byte(bit.tobit(v10 - 1))
  r3 = r2
  v10 = r3
  i.writeFluid(r0,r1,r2,26,2)
  do return end
  ::L506::
  i.writeFluid(v0,v1,1,47,2)
  v3 = v3 + -1
  i.writeFluid(v0,v1,P.byte(v3),20,6)
  v10 = 0
  if P.byte(bit.tobit(i.tiles[v2][v3] - 80)) >= 0 then goto L594 end
  if i.tiles[v2][v3] == 10 then goto L594 end
  if i.tiles[v2][v3] == 37 then goto L594 end
  if i.tiles[v2][v3] == 34 then goto L594 end
  if i.tiles[v2][v3] ~= 35 then goto L663 end
  ::L594::
  if P.byte(bit.tobit(i.tiles[v2][v3] - 80)) >= 0 then goto L656 end
  if i.tiles[v2][v3] == 10 then goto L656 end
  if i.tiles[v2][v3] == 37 then goto L656 end
  if i.tiles[v2][v3] == 34 then goto L656 end
  if i.tiles[v2][v3] ~= 35 then goto L741 end
  ::L656::
  v2 = bit.tobit(v2 + -1)
  goto L594
  ::L663::
  if P.byte(bit.tobit(i.tiles[bit.tobit(v2 + 1)][v3] - 80)) >= 0 then goto L741 end
  if i.tiles[bit.tobit(v2 + 1)][v3] == 10 then goto L741 end
  if i.tiles[bit.tobit(v2 + 1)][v3] == 37 then goto L741 end
  if i.tiles[bit.tobit(v2 + 1)][v3] == 34 then goto L741 end
  if i.tiles[bit.tobit(v2 + 1)][v3] == 35 then goto L741 end
  v2 = v2 + 1
  goto L663
  ::L741::
  i.writeFluid(v0,v1,P.byte(v2),14,6)
  r0 = 1
  ::L753::
  v11 = r0
  if P.byte(bit.tobit(i.tiles[bit.tobit(v2 - v11)][v3] - 80)) >= 0 then goto L840 end
  if i.tiles[bit.tobit(v2 - v11)][v3] == 10 then goto L840 end
  if i.tiles[bit.tobit(v2 - v11)][v3] == 37 then goto L840 end
  if i.tiles[bit.tobit(v2 - v11)][v3] == 34 then goto L840 end
  if i.tiles[bit.tobit(v2 - v11)][v3] == 35 then goto L840 end
  r0 = P.byte(bit.tobit(v11 + 1))
  goto L753
  ::L840::
  i.writeFluid(v0,v1,v11,49,5)
  v8 = P.byte(bit.tobit(v8 - v11))
  v12 = 0
  v0.v_B = 0
  if v8 >= 0 then goto L973 end
  r0 = P.neg(v8)
  r1 = r0
  v13 = r1
  v13 = bit.tobit(r0 * 3)
  v14 = 0
  r0 = bit.tobit(v11 + v8)
  r1 = r0
  v15 = r1
  if bit.tobit(bit.tobit(r0 * 3) - v11) == 0 then goto L919 end
  r0 = bit.tobit(v15 * 3)
  r1 = r0
  v15 = r1
  if r0 > P.div(bit.tobit(v11 * 3),2) then goto L919 end
  v14 = 1
  ::L919::
  v13 = P.div(v13,v11)
  v0.v_B = P.byte(v13)
  r0 = v0
  r1 = r0
  r0.v_B = P.byte(bit.tobit(r1.v_B + v14))
  if v0.v_B <= 2 then goto L962 end
  i.writeFluid(v0,v1,1,57,1)
  ::L962::
  r0 = math.abs(v8)
  v12 = P.byte(r0)
  v8 = 0
  ::L973::
  r0 = bit.tobit(v5 + bit.tobit(v11 - v12))
  r1 = r0
  v5 = r1
  if r0 <= v4 then goto L1011 end
  v13 = bit.tobit(v4 - v5)
  v5 = bit.tobit(v5 + v13)
  v8 = P.byte(bit.tobit(v8 - v13))
  ::L1011::
  i.writeFluid(v0,v1,P.byte(v5),7,7)
  i.ma_V_B_B_B_B(v0,v7,v8,6,7)
  ::L1035::
  do return end
end

-- i.java  16343   a(BIIBBBZ)B
function i.ma_B_B_I_I_B_B_B_Z(v0,v1,v2,v3,v4,v5,v6,v7)
  local v8,v9,v10,v11,r0,r1,r2,r3,r4
  v8 = 0
  if P.byte(bit.tobit(i.tiles[bit.tobit(v2 + v6)][v3] - 80)) >= 0 then goto L80 end
  if i.tiles[bit.tobit(v2 + v6)][v3] == 10 then goto L80 end
  if i.tiles[bit.tobit(v2 + v6)][v3] == 37 then goto L80 end
  if i.tiles[bit.tobit(v2 + v6)][v3] == 34 then goto L80 end
  if i.tiles[bit.tobit(v2 + v6)][v3] ~= 35 then goto L87 end
  ::L80::
  v8 = -2
  goto L348
  ::L87::
  v8 = v6
  if v4 == v6 then goto L117 end
  r0,r1 = v0,v1
  if v6 >= 0 then goto L109 end
  r2 = 2
  goto L111
  ::L109::
  r2 = v6
  ::L111::
  i.writeFluid(r0,r1,r2,45,2)
  ::L117::
  v2 = bit.tobit(v2 + v6)
  i.writeFluid(v0,v1,P.byte(v2),31,6)
  i.ma_V_I_I_B_B_B_B(v0,v2,v3,v5,v1,0,3)
  if v7 == 0 then goto L159 end
  i.mc_V_I_I_B(v2,v3,v5)
  goto L348
  ::L159::
  v9 = 0
  v10 = 0
  r0 = i.readFluid(v1,28,3)
  v11 = r0
  if v6 <= 0 then goto L215 end
  if v11 ~= 6 then goto L207 end
  if v0.dx_I ~= v2 then goto L207 end
  if v0.dy_I ~= v3 then goto L207 end
  r0 = 11
  goto L208
  ::L207::
  r0 = 4
  ::L208::
  v9 = r0
  r0 = 9
  goto L248
  ::L215::
  if v11 ~= 6 then goto L243 end
  if v0.dx_I ~= v2 then goto L243 end
  if v0.dy_I ~= v3 then goto L243 end
  r0 = 14
  goto L244
  ::L243::
  r0 = 5
  ::L244::
  v9 = r0
  r0 = 12
  ::L248::
  v10 = r0
  if P.byte(bit.tobit(i.tiles[v2][bit.tobit(v3 + 1)] - 80)) >= 0 then goto L326 end
  if i.tiles[bit.tobit(v2 + v6)][v3] == 10 then goto L326 end
  if i.tiles[bit.tobit(v2 + v6)][v3] == 37 then goto L326 end
  if i.tiles[bit.tobit(v2 + v6)][v3] == 34 then goto L326 end
  if i.tiles[bit.tobit(v2 + v6)][v3] ~= 35 then goto L336 end
  ::L326::
  r0,r1,r2,r3,r4 = v0,v2,v3,v5,v9
  goto L343
  ::L336::
  r0,r1,r2,r3,r4 = v0,v2,v3,v5,v10
  ::L343::
  i.ma_V_I_I_B_B_B_B(r0,r1,r2,r3,r4,3,4)
  ::L348::
  do return v8 end
end

-- i.java  16406   d(I)Z
function i.md_Z_I(v0,v1)
  local r0
  if v1 == -1 then goto L18 end
  r0 = i.ma_B_I_B_B(v1,6,1)
  if r0 ~= 1 then goto L18 end
  do return 1 end
  ::L18::
  do return 0 end
end

-- i.java  16410   a(IBB)B
function i.ma_B_I_B_B(v0,v1,v2)
  do return P.byte(bit.band(bit.tobit(bit.rshift(v0,v1)),bit.bxor(bit.lshift(16777215,v2),-1))) end
end

-- i.java  16414   a(III)Z
function i.ma_Z_I_I_I(v0,v1,v2)
  local v3,v4,r0
  v3 = 1
  r0 = 1
  ::L3::
  v4 = r0
  ::L5::
  if v4 == 0 then goto L323 end
  v4 = 1
  v0 = bit.tobit(v0 - v2)
  if v2 ~= 0 then goto L171 end
  if P.byte(bit.tobit(i.tiles[bit.tobit(v0 - 1)][v1] - 80)) >= 0 then goto L165 end
  if i.tiles[bit.tobit(v0 - 1)][v1] == 10 then goto L165 end
  if i.tiles[bit.tobit(v0 - 1)][v1] == 37 then goto L165 end
  if i.tiles[bit.tobit(v0 - 1)][v1] == 34 then goto L165 end
  if i.tiles[bit.tobit(v0 - 1)][v1] ~= 35 then goto L109 end
  if P.byte(bit.tobit(i.tiles[bit.tobit(v0 + 1)][v1] - 80)) >= 0 then goto L165 end
  ::L109::
  if i.tiles[bit.tobit(v0 + 1)][v1] == 10 then goto L165 end
  if i.tiles[bit.tobit(v0 + 1)][v1] == 37 then goto L165 end
  if i.tiles[bit.tobit(v0 + 1)][v1] == 34 then goto L165 end
  if i.tiles[bit.tobit(v0 + 1)][v1] ~= 35 then goto L5 end
  ::L165::
  v3 = 1
  r0 = 0
  goto L3
  ::L171::
  if P.byte(bit.tobit(i.tiles[v0][bit.tobit(v1 + 1)] - 80)) >= 0 then goto L246 end
  if i.tiles[v0][bit.tobit(v1 + 1)] == 10 then goto L246 end
  if i.tiles[v0][bit.tobit(v1 + 1)] == 37 then goto L246 end
  if i.tiles[v0][bit.tobit(v1 + 1)] == 34 then goto L246 end
  if i.tiles[v0][bit.tobit(v1 + 1)] == 35 then goto L246 end
  v4 = 0
  ::L246::
  if P.byte(bit.tobit(i.tiles[v0][v1] - 80)) >= 0 then goto L308 end
  if i.tiles[v0][v1] == 10 then goto L308 end
  if i.tiles[v0][v1] == 37 then goto L308 end
  if i.tiles[v0][v1] == 34 then goto L308 end
  if i.tiles[v0][v1] ~= 35 then goto L315 end
  ::L308::
  v3 = v4
  r0 = 0
  goto L3
  ::L315::
  if v4 ~= 0 then goto L5 end
  do return v4 end
  ::L323::
  do return v3 end
end
end
