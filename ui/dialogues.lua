return function(P)
local a,i=P.a,P.i

-- i.java  5401   an()V
function i.man_V(v0)
  local v1,v2,v3,v4,v5,v6,v7,v9,v10,v11,v12,v13,v14,r0,r1,r2,r3,r4,r5
  if v0.X_Z == 0 then goto L11 end
  i.mam_V(v0)
  ::L11::
  r0 = bit.tobit(320 - bit.tobit(bit.tobit(bit.tobit(v0.cX_I * 15) + 1) + 2))
  r1 = r0
  v1 = r1
  if v0.W_Z ~= 0 then goto L47 end
  if v0.bo_I ~= 0 then goto L47 end
  r1 = 15
  goto L48
  ::L47::
  r1 = 0
  ::L48::
  v1 = bit.tobit(r0 + r1)
  -- Freeze the selected menu before the original input handler changes pages.
  local rows={}
  for k=0,v0.cX_I-1 do
    if v0.bo_I~=0 or k~=1 or v0.W_Z~=0 then
      local label=i.a_AAS[v0.bo_I][2*k+1]
      rows[#rows+1]={index=k,label=label,selected=k==v0.bq_I,
        disabled=v0.bo_I==1 and k==4 and v0.i_B==2}
    end
  end
  P.display.menu={id=v0.bo_I,action=v0.aM_I,rows=rows}
  v2 = 320
  P.setClip(v0.a_Graphics,0,0,240,320)
  if i.state ~= 2 then goto L106 end
  if i.U_Z == 0 then goto L106 end
  if i.V_Z == 0 then goto L106 end
  v0.T_Z = 0
  i.drawWorld(v0)
  v0.T_Z = 1
  i.V_Z = 0
  ::L106::
  if i.state == 7 then goto L121 end
  if i.state ~= 2 then goto L145 end
  ::L121::
  v3 = bit.tobit(v1 - bit.tobit(160 - P.div(bit.tobit(320 - v1),2)))
  v1 = bit.tobit(v1 - v3)
  v2 = bit.tobit(320 - v3)
  ::L145::
  if v0.bo_I ~= 7 then goto L194 end
  r0,r1,r2 = i.a_ALa[41],v0.a_Graphics,i.a_AString
  if v0.aM_I ~= 5 then goto L180 end
  r3 = 102
  goto L182
  ::L180::
  r3 = 113
  ::L182::
  a.ma_V_Graphics_String_I_I_I(r0,r1,r2[r3],120,bit.tobit(v1 - 20),17)
  ::L194::
  if i.state ~= 7 then goto L271 end
  if v0.de_I == -1 then goto L248 end
  if i.U_Z ~= 0 then goto L248 end
  v3 = bit.tobit(v1 + bit.tobit(v0.de_I * 15))
  P.setColor(v0.a_Graphics,0)
  r0,r1,r2,r3,r4 = v0.a_Graphics,0,v3,240,16
  goto L268
  ::L248::
  P.setColor(v0.a_Graphics,0)
  r0,r1,r2,r3,r4 = v0.a_Graphics,0,0,240,320
  ::L268::
  P.fillRect(r0,r1,r2,r3,r4)
  ::L271::
  r0 = P.currentTimeMillis()
  v3 = r0
  if v0.dd_I < 0 then goto L310 end
  if P.compare((v3 - v0.i_J),100) <= 0 then goto L310 end
  r0 = v0
  r1 = r0
  r0.dd_I = bit.tobit(r1.dd_I + 1)
  v0.i_J = v3
  ::L310::
  if v0.de_I == -1 then goto L383 end
  if i.U_Z ~= 0 then goto L383 end
  if v0.bo_I ~= 0 then goto L351 end
  if v0.de_I <= 1 then goto L351 end
  if v0.W_Z ~= 0 then goto L351 end
  r0 = 15
  goto L352
  ::L351::
  r0 = 0
  ::L352::
  v5 = r0
  v6 = bit.tobit(bit.tobit(v1 + bit.tobit(v0.de_I * 15)) - v5)
  P.setClip(v0.a_Graphics,0,v6,240,16)
  ::L383::
  if v0.de_I ~= v0.bq_I then goto L400 end
  if i.U_Z == 0 then goto L406 end
  ::L400::
  i.me_V_I_I(v0,v1,v2)
  ::L406::
  v5 = 0
  ::L409::
  if v5 >= v0.cX_I then goto L1017 end
  if v0.de_I == -1 then goto L450 end
  if v5 == v0.de_I then goto L450 end
  if v5 == v0.bq_I then goto L450 end
  if i.U_Z == 0 then goto L1011 end
  ::L450::
  if v0.bo_I ~= 0 then goto L473 end
  if v5 ~= 1 then goto L473 end
  if v0.W_Z ~= 0 then goto L473 end
  goto L1011
  ::L473::
  r0 = bit.tobit(v1 + bit.tobit(v5 * 15))
  r1 = r0
  v6 = r1
  v7 = bit.tobit(r0 + 7)
  if v0.bo_I ~= 0 then goto L514 end
  if v5 <= 1 then goto L514 end
  if v0.W_Z ~= 0 then goto L514 end
  v6 = v6 + -15
  v7 = v7 + -15
  ::L514::
  if v0.i_B ~= 2 then goto L607 end
  if v5 ~= 4 then goto L607 end
  if v0.bo_I ~= 1 then goto L607 end
  if v5 ~= v0.bq_I then goto L577 end
  r0,r1 = v0.a_Graphics,6710886
  goto L623
  ::L577::
  P.setColor(v0.a_Graphics,13421772)
  r0,r1,r2,r3,r4 = v0.a_Graphics,0,bit.tobit(bit.tobit(v7 - 7) + 1),240,14
  goto L641
  ::L607::
  if v5 ~= v0.bq_I then goto L644 end
  r0,r1 = v0.a_Graphics,13540096
  ::L623::
  P.setColor(r0,r1)
  r0,r1,r2,r3,r4 = v0.a_Graphics,0,bit.tobit(v7 - 7),240,16
  ::L641::
  P.fillRect(r0,r1,r2,r3,r4)
  ::L644::
  v11 = 0
  v14 = 0
  a.ma_V_String(i.a_ALa[41],i.a_AString[i.a_AAS[v0.bo_I][bit.tobit(bit.tobit(v5 * 2) + 1)]])
  r0 = a.c_I
  r1 = r0
  v9 = r1
  v10 = r0
  r0 = 210
  v12 = r0
  if v9 <= v12 then goto L724 end
  v14 = 1
  v9 = v12
  ::L724::
  v13 = bit.tobit(120 - P.div(v9,2))
  if v14 == 0 then goto L772 end
  if v5 ~= v0.bq_I then goto L754 end
  r0 = v0.da_I
  goto L755
  ::L754::
  r0 = 0
  ::L755::
  v11 = r0
  P.setClip(v0.a_Graphics,v13,v6,v9,15)
  ::L772::
  i.a_ALa[41].b_I = 0
  a.ma_V_Graphics_String_I_I_I(i.a_ALa[41],v0.a_Graphics,i.a_AString[i.a_AAS[v0.bo_I][bit.tobit(bit.tobit(v5 * 2) + 1)]],bit.tobit(bit.tobit(120 - P.div(v9,2)) - v11),bit.tobit(v7 + 1),6)
  if v14 == 0 then goto L851 end
  P.setClip(v0.a_Graphics,0,0,240,320)
  ::L851::
  if v5 ~= v0.bq_I then goto L930 end
  P.setColor(v0.a_Graphics,16777215)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[18],v0.a_Graphics,2,bit.tobit(bit.tobit(120 - P.div(v9,2)) - 8),v7,0,0,10)
  a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[18],v0.a_Graphics,2,bit.tobit(bit.tobit(120 + P.div(v9,2)) + 8),v7,0,0,6)
  ::L930::
  if v5 ~= v0.bq_I then goto L1011 end
  if v14 == 0 then goto L1011 end
  if math.fmod(v0.cW_I,2) ~= 0 then goto L1011 end
  r0 = v0
  r1 = r0
  r0.da_I = bit.tobit(r1.da_I + v0.cZ_I)
  if v0.da_I < -5 then goto L989 end
  if bit.tobit(bit.tobit(v0.da_I + v12) - 5) <= v10 then goto L1011 end
  ::L989::
  v0.cZ_I = P.neg(v0.cZ_I)
  r0 = v0
  r1 = r0
  r0.da_I = bit.tobit(r1.da_I + v0.cZ_I)
  ::L1011::
  v5 = v5 + 1
  goto L409
  ::L1017::
  v0.de_I = v0.bq_I
  r0 = v0
  r1 = r0
  r0.cW_I = bit.tobit(r1.cW_I + 1)
  if v0.dc_I >= 0 then goto L1047 end
  r0,r1 = v0,3
  goto L1054
  ::L1047::
  r0 = v0
  r1 = r0
  r1 = bit.tobit(r1.dc_I - 1)
  ::L1054::
  r0.dc_I = r1
  if v0.dc_I ~= 0 then goto L1087 end
  if bit.tobit(v0.db_I + 1) >= v0.cX_I then goto L1087 end
  r0 = v0
  r1 = r0
  r0.db_I = bit.tobit(r1.db_I + 1)
  ::L1087::
  P.setClip(v0.a_Graphics,0,0,240,320)
  if v0.bo_I == 0 then goto L1361 end
  if v0.bo_I == 3 then goto L1361 end
  if v0.bo_I == 1 then goto L1361 end
  if v0.bo_I == 7 then goto L1361 end
  i.ma_V(v0)
  ::L1361::
  i.mb_V(v0)
  i.U_Z = 0
  if v0.dd_I ~= 2 then goto L1411 end
  if i.state ~= 2 then goto L1392 end
  i.U_Z = 1
  i.V_Z = 1
  ::L1392::
  v0.dd_I = -1
  v0.m_Z = 1
  v0.de_I = -1
  i.mp_V(v0)
  ::L1411::
  do return end
end
end
