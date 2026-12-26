return function(P)
local a,i=P.a,P.i

-- i.java  4145   c(Ljavax/microedition/lcdui/Graphics;)V
function i.mc_V_Graphics(v0,v1)
  local v2,v3,v4,v5,r0,r1,r2,r3
  v2 = -1
  ::L2::
  if v2 >= P.rows then goto L1844 end
  v3 = -1
  ::L10::
  if v3 >= P.columns then goto L1838 end
  v0.bG_I = bit.tobit(v3 + v0.cI_I)
  v0.bH_I = bit.tobit(v2 + v0.cJ_I)
  if v0.bG_I < 0 then goto L1832 end
  if v0.bG_I >= v0.mapWidth then goto L1832 end
  if v0.bH_I < 0 then goto L1832 end
  if v0.bH_I < v0.mapHeight then goto L75 end
  goto L1832
  ::L75::
  -- The knight's gate trigger is stored inside the masonry.
  if v0.i_B==5 and v0.bG_I==11 and v0.bH_I==11 then goto L1832 end
  v0.bI_I = i.tiles[v0.bG_I][v0.bH_I]
  v0.bJ_I = bit.band(i.layer[v0.bG_I][v0.bH_I],255)
  v0.bx_I = bit.tobit(bit.tobit(v3 * 24) - v0.cK_I)
  v0.by_I = bit.tobit(bit.tobit(v2 * 24) - v0.cL_I)
  i.mW_V(v0)
  if v0.bJ_I <= -1 then goto L816 end
  if v0.bJ_I >= 38 then goto L816 end
  r0 = v0.bJ_I
  if r0 == 3 then goto L547 end
  if r0 == 4 then goto L496 end
  if r0 == 5 then goto L526 end
  if r0 == 6 then goto L361 end
  if r0 == 7 then goto L489 end
  if r0 == 8 then goto L540 end
  if r0 == 9 then goto L540 end
  if r0 == 14 then goto L350 end
  if r0 == 15 then goto L397 end
  if r0 == 16 then goto L436 end
  if r0 == 28 then goto L526 end
  if r0 == 33 then goto L350 end
  if r0 == 34 then goto L324 end
  if r0 == 35 then goto L320 end
  if r0 == 37 then goto L587 end
  goto L614
  ::L320::
  r0 = v0
  goto L611
  ::L324::
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[27],v1,2,0,v0.bx_I,v0.by_I,0,0,0)
  goto L614
  ::L350::
  i.ml_V_I(v0,v0.bJ_I)
  goto L614
  ::L361::
  i.maC_V(v0)
  if bit.tobit(v0.by_I + 24) >= P.viewHeight then goto L614 end
  P.clipRect(v1,v0.bx_I,v0.by_I,24,24)
  goto L614
  ::L397::
  if v0.ce_I == 0 then goto L614 end
  if v0.ce_I > 5 then goto L614 end
  v0.aE_I = 14
  v0.aF_I = bit.tobit(0 + P.div(bit.tobit(v0.ce_I * 5),10))
  goto L614
  ::L436::
  if v0.ce_I == 9 then goto L614 end
  if v0.ce_I < 5 then goto L614 end
  v0.aE_I = 15
  v0.aF_I = bit.tobit(4 - P.div(bit.tobit(v0.ce_I * 5),10))
  if v0.aF_I >= 0 then goto L614 end
  v0.aF_I = 0
  goto L614
  ::L489::
  i.maH_V(v0)
  goto L614
  ::L496::
  if bit.arshift(i.layer[v0.bG_I][v0.bH_I],8) < v0.ax_I then goto L614 end
  i.mag_V(v0)
  goto L614
  ::L526::
  v0.aE_I = 11
  v0.aF_I = 0
  goto L614
  ::L540::
  i.maG_V(v0)
  goto L614
  ::L547::
  r0 = bit.tobit(bit.arshift(i.layer[v0.bG_I][v0.bH_I],8) - 1)
  r1 = r0
  v4 = r1
  if r0 < 0 then goto L614 end
  v0.aE_I = 12
  v0.aF_I = P.byte(v4)
  goto L614
  ::L587::
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALa[27],v1,2,0,v0.bx_I,v0.by_I,0,0,0)
  r0 = v0
  ::L611::
  i.mab_V(r0)
  ::L614::
  if v0.aE_I == -1 then goto L747 end
  if i.a_AAImage[v0.aE_I] ~= nil then goto L679 end
  r0,r1 = i.a_ALa,v0.aE_I
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v1,v0.aF_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I,0,0)
  goto L718
  ::L679::
  P.drawImage(v1,i.a_AAImage[v0.aE_I][v0.aF_I],bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I)
  ::L718::
  v0.bP_I = 0
  v0.aE_I = -1
  P.setClip(v1,0,P.neg(v0.bk_I),P.viewWidth,P.viewHeight)
  goto L806
  ::L747::
  if i.b_La == nil then goto L816 end
  if v0.bK_I == -1 then goto L802 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.b_La,v1,v0.bK_I,v0.bL_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),0,0,0)
  v0.bK_I = -1
  ::L802::
  i.b_La = nil
  ::L806::
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.bO_I = r3
  r0.bN_I = r1
  ::L816::
  if v0.bI_I == -1 then goto L1832 end
  r0 = P.byte(bit.tobit(v0.bI_I - 80))
  r1 = r0
  v4 = r1
  if r0 >= 0 then goto L1530 end
  v5 = i.params[v0.bG_I][v0.bH_I]
  r0 = v0.bI_I
  if r0 == 0 then goto L1497 end
  if r0 == 1 then goto L1466 end
  if r0 == 2 then goto L1463 end
  if r0 == 4 then goto L1457 end
  if r0 == 5 then goto L1460 end
  if r0 == 6 then goto L1520 end
  if r0 == 7 then goto L1523 end
  if r0 == 8 then goto L1526 end
  if r0 == 9 then goto L1401 end
  if r0 == 10 then goto L1394 end
  if r0 == 11 then goto L1260 end
  if r0 == 12 then goto L1119 end
  if r0 == 14 then goto L1246 end
  if r0 == 16 then goto L1239 end
  if r0 == 18 then goto L1133 end
  if r0 == 19 then goto L1382 end
  if r0 == 21 then goto L1086 end
  if r0 == 22 then goto L1347 end
  if r0 == 23 then goto L1324 end
  if r0 == 28 then goto L1232 end
  if r0 == 30 then goto L1267 end
  if r0 == 32 then goto L1253 end
  if r0 == 34 then goto L1140 end
  if r0 == 35 then goto L1181 end
  if r0 == 36 then goto L1126 end
  if r0 == 37 then goto L1300 end
  if r0 == 43 then goto L1370 end
  if r0 == 44 then goto L1107 end
  if r0 == 45 then goto L1100 end
  if r0 == 46 then goto L1093 end
  if r0 == 47 then goto L1397 end
  if r0 == 48 then goto L1079 end
  if r0 == 49 then goto L1072 end
  goto L1530
  ::L1072::
  i.maB_V(v0)
  goto L1530
  ::L1079::
  i.mZ_V(v0)
  goto L1530
  ::L1086::
  i.mac_V(v0)
  goto L1530
  ::L1093::
  i.mad_V(v0)
  goto L1530
  ::L1100::
  i.maK_V(v0)
  goto L1530
  ::L1107::
  i.mae_V(v0)
  v0.bL_I = 0
  goto L1530
  ::L1119::
  i.maf_V(v0)
  goto L1530
  ::L1126::
  i.maj_V(v0)
  goto L1530
  ::L1133::
  i.mai_V(v0)
  goto L1530
  ::L1140::
  if v0.ce_I == 9 then goto L1530 end
  if v0.ce_I < 5 then goto L1530 end
  v0.aG_I = 14
  v0.aH_I = bit.tobit(0 + P.div(bit.tobit(v0.ce_I * 5),10))
  goto L1530
  ::L1181::
  if v0.ce_I == 0 then goto L1530 end
  if v0.ce_I > 5 then goto L1530 end
  v0.aG_I = 15
  v0.aH_I = bit.tobit(4 - P.div(bit.tobit(v0.ce_I * 5),10))
  if v0.aH_I >= 0 then goto L1530 end
  v0.aH_I = 0
  goto L1530
  ::L1232::
  i.maM_V(v0)
  goto L1530
  ::L1239::
  i.maJ_V(v0)
  goto L1530
  ::L1246::
  i.maI_V(v0)
  goto L1530
  ::L1253::
  i.maF_V(v0)
  goto L1530
  ::L1260::
  i.maE_V(v0)
  goto L1530
  ::L1267::
  i.b_La = i.a_ALa[20]
  v0.bK_I = 0
  v0.bL_I = bit.tobit(0 + P.div(bit.tobit(bit.tobit(v5 - 1) * 7),16))
  goto L1530
  ::L1300::
  v0.aG_I = 17
  v0.aH_I = bit.tobit(0 + P.div(bit.tobit(bit.tobit(v5 - 1) * 3),8))
  goto L1530
  ::L1324::
  i.b_La = i.a_ALa[12]
  v0.bL_I = 0
  i.mb_V_B(v0,23)
  goto L1530
  ::L1347::
  i.b_La = i.a_ALa[12]
  v0.bL_I = 1
  i.mb_V_B(v0,22)
  goto L1530
  ::L1370::
  i.mc_V_B(v0,P.byte(v0.bI_I))
  goto L1530
  ::L1382::
  i.mc_V_B(v0,P.byte(v0.bI_I))
  goto L1530
  ::L1394::
  goto L1530
  ::L1397::
  r0 = v0
  goto L1527
  ::L1401::
  i.maA_V(v0)
  if bit.band(i.params[v0.bG_I][v0.bH_I],264241152) ~= 138412032 then goto L1530 end
  r0 = v0
  r1 = r0
  r0.bN_I = bit.tobit(r1.bN_I + v0.aj_I)
  r0 = v0
  r1 = r0
  r0.bO_I = bit.tobit(r1.bO_I + v0.ak_I)
  goto L1530
  ::L1457::
  goto L1530
  ::L1460::
  goto L1530
  ::L1463::
  goto L1530
  ::L1466::
  if bit.band(i.params[v0.bG_I][v0.bH_I],-2147483648) ~= 0 then goto L1493 end
  if v0.bR_I == 0 then goto L1530 end
  ::L1493::
  r0 = v0
  goto L1527
  ::L1497::
  if bit.band(i.params[v0.bG_I][v0.bH_I],-2147483648) == 0 then goto L1530 end
  goto L1526
  ::L1520::
  goto L1530
  ::L1523::
  goto L1530
  ::L1526::
  r0 = v0
  ::L1527::
  i.maA_V(r0)
  ::L1530::
  if v0.aG_I == -1 then goto L1647 end
  if i.a_AAImage[v0.aG_I] ~= nil then goto L1595 end
  r0,r1 = i.a_ALa,v0.aG_I
  r1 = i.ma_I_I(r1)
  a.ma_V_Graphics_I_I_I_I_I_I(r0[r1],v1,v0.aH_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I,0,0)
  goto L1634
  ::L1595::
  P.drawImage(v1,i.a_AAImage[v0.aG_I][v0.aH_I],bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bP_I)
  ::L1634::
  v0.aG_I = -1
  v0.bP_I = 0
  goto L1822
  ::L1647::
  if i.b_La == nil then goto L1832 end
  if v0.bG_I ~= v0.co_I then goto L1723 end
  if v0.bH_I ~= v0.cp_I then goto L1723 end
  i.c_La = i.b_La
  v0.ct_I = v0.bK_I
  v0.cs_I = v0.bL_I
  v0.cr_I = bit.tobit(v0.bx_I + v0.bN_I)
  v0.cq_I = bit.tobit(v0.by_I + v0.bO_I)
  ::L1723::
  if v0.bK_I == -1 then goto L1778 end
  a.ma_V_Graphics_I_I_I_I_I_I_I(i.b_La,v1,v0.bK_I,v0.bL_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bM_I,0,0)
  v0.bK_I = -1
  goto L1813
  ::L1778::
  a.ma_V_Graphics_I_I_I_I_I_I(i.b_La,v1,v0.bL_I,bit.tobit(v0.bx_I + v0.bN_I),bit.tobit(v0.by_I + v0.bO_I),v0.bM_I,0,0)
  ::L1813::
  i.b_La = nil
  v0.bM_I = 0
  ::L1822::
  r0,r1,r2 = v0,v0,0
  r1,r2,r3 = r2,r1,r2
  r2.bO_I = r3
  r0.bN_I = r1
  ::L1832::
  v3 = v3 + 1
  goto L10
  ::L1838::
  v2 = v2 + 1
  goto L2
  ::L1844::
  do return end
end
end
