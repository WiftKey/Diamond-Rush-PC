local list=require("core.data").list
return function(P)
local i=P.i

-- i.java  0   <clinit>()V
function i.boot()
  i.a_AZ = list(1,0,0)
  i.b_AZ = list(0,0,0)
  i.a_AB = P.array(0,16)
  i.b_AB = P.array(0,8)
  i.c_AB = P.array(0,8)
  i.state = 0
  i.m_B = i.state
  i.g_AB = list(0,0,-1,0,1,0,0,0,0,1,0,-1,0,0,0,0)
  i.h_AB = list(0,3,4,1,2,5,6)
  i.i_AB = nil
  i.j_AB = nil
  i.a_ALc = nil
  i.p_AB = nil
  i.D_Z = 0
  i.d_Image = nil
  i.b_Graphics = nil
  i.cC_I = 0
  i.cD_I = 0
  i.cE_I = -1
  i.cF_I = -1
  i.cG_I = -1
  i.cH_I = -1
  i.e_Image = nil
  i.cM_I = 0
  i.cN_I = 0
  i.cO_I = 0
  i.f_Image = nil
  i.U_Z = 0
  i.V_Z = 1
  i.s_B = 0
  i.b_AI = list(512,16384,131072,131072,4096)
  i.dg_I = 0
  i.dh_I = 0
  i.di_I = 0
  i.q_AB = P.array(0,16)
  i.r_AB = P.array(0,16)
  i.ak_Z = 0
  i.a_AJ = P.array(0,15)
  i.b_AJ = P.array(0,15)
  i.a_AAS = list(list(0,0,1,1,2,2,3,4,4,5,5,6),
        list(0,25,1,26,2,2,6,4,3,49,4,27,5,6),
        list(0,28,1,29,2,30,3,31),
        list(0,32,1,33),
        list(0,45,1,46),
        list(0,33,1,50),
        list(0,25,4,27),
        list(0,101,1,100))
  i.d_AI = list(28,29,30)
  i.g_AAI = list(list(8,9,10,11,12,14,15,16,17,20,21,22,23),
        list(8,9,10,11,12,14,15,16,17,18,20,21,22),
        list(8,9,10,11,12,14,15,16,17,18,19,20,21,22,47))
  i.s_AB = nil
  i.b_AString = list("/w0.bin","/w1.bin","/w2.bin")
  i.es_I = 0
end
end
