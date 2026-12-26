local list=require("core.data").list
return function(P)
local f=P.f

-- f.java  0   <clinit>()V
function f.boot()
  f.a_AI = list(150,400,1000,3000)
  f.b_AI = list(0,10,25)
  f.c_AI = list(-24,-23,24,-23,0,23,24,23)
  f.d_AI = list(-33,-54,14,-54,-8,-8,22,2)
  f.a_AAB = list(list(-1,-1,0,-1),
        list(1,-1,3,-1),
        list(2,2,-1,-1),
        list(-1,0,-1,2))
end
end
