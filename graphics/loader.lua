return function(P)
local a,i=P.a,P.i

-- i.java  15447   a(Ljava/lang/String;III)La;
function i.ma_La_String_I_I_I(v0,v1,v2,v3)
  local v4,v5,v6,r0,r1
  v4 = nil
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  v4 = r0
  r0 = i.ma_AB_String_I(v0,v1)
  v5 = r0
  a.ma_V_AB_I(v4,v5,0)
  v6 = v2
  ::L30::
  if v6 > v3 then goto L52 end
  a.ma_V_I_I_I_I(v4,v6,0,-1,-1)
  v6 = v6 + 1
  goto L30
  ::L52::
  v4.b_I = v2
  v4.g_AB = nil
  goto L71
  ::L71::
  do return v4 end
end

-- i.java  15468   a(Ljava/lang/String;I)La;
function i.ma_La_String_I(v0,v1)
  local r0
  r0 = i.ma_La_String_I_I(v0,v1,0)
  do return r0 end
end

-- i.java  15472   a(Ljava/lang/String;II)La;
function i.ma_La_String_I_I(v0,v1,v2)
  local r0
  r0 = i.ma_La_String_I_I_I(v0,v1,v2,v2)
  do return r0 end
end

-- i.java  15476   a(Ljava/lang/String;I)[Ljavax/microedition/lcdui/Image;
function i.ma_AImage_String_I(v0,v1)
  local r0
  r0 = i.ma_AImage_String_I_I(v0,v1,0)
  do return r0 end
end

-- i.java  15480   a(Ljava/lang/String;II)[Ljavax/microedition/lcdui/Image;
function i.ma_AImage_String_I_I(v0,v1,v2)
  local v3,v4,r0,r1
  v3 = nil
  r0 = P.newa()
  r1 = r0
  a.init(r1)
  v3 = r0
  r0 = i.ma_AB_String_I(v0,v1)
  v4 = r0
  a.ma_V_AB_I(v3,v4,0)
  a.ma_V_I_I_I_I(v3,v2,0,-1,-1)
  i.ma_V_La_Z(v3,0)
  goto L44
  ::L44::
  do return v3.a_AAImage[v2] end
end

-- i.java  15496   a(Ljava/lang/String;I)Ljavax/microedition/lcdui/Image;
function i.ma_Image_String_I(v0,v1)
  local v2,v3,r0,r1
  v2 = nil
  r0 = i.ma_AB_String_I(v0,v1)
  r1 = r0
  v3 = r1
  r0 = P.png(r0,0,v3.n)
  v2 = r0
  goto L23
  ::L23::
  do return v2 end
end

-- i.java  15509   a(Ljava/lang/String;I)[B
function i.ma_AB_String_I(v0,v1)
  local v2,v3,v4,v5,v6,r0,r1
  v2 = nil
  r0 = v0
  r0 = P.getResourceAsStream(r0,v0)
  v3 = r0
  r0 = P.read(v3)
  r0 = bit.lshift(r0,3)
  r1 = r0
  v4 = r1
  v2 = P.array(0,r0)
  r0 = P.read(v3,v2)
  r0 = i.mb_I_AB_I(v2,bit.lshift(v1,3))
  v5 = r0
  r0 = i.mb_I_AB_I(v2,bit.tobit(bit.lshift(v1,3) + 4))
  v6 = r0
  r0 = P.skip(v3,v5)
  v2 = P.array(0,v6)
  r0 = P.read(v3,v2)
  goto L76
  ::L76::
  do return v2 end
end

-- i.java  15528   ci()V
function i.mci_V(v0)
  local v1,r0
  if a.h_AB ~= nil then goto L39 end
  r0 = v0
  r0 = P.getResourceAsStream(r0,"/mc")
  v1 = r0
  a.h_AB = P.array(0,256)
  r0 = P.read(v1,a.h_AB)
  do return end
  ::L39::
  do return end
end
end
