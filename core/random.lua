return function(P)
local d=P.d

-- d.java  0   <init>()V
function d.init(v0)
  do return end
end

-- d.java  6   a(II)I
function d.ma_I_I_I(v0,v1)
  local r0,r1
  r0,r1 = v0,d.a_Random
  r1 = P.nextInt(r1)
  r1 = math.abs(r1)
  do return bit.tobit(r0 + math.fmod(r1,bit.tobit(v1 - v0))) end
end

-- d.java  0   <clinit>()V
function d.boot()
  local r0,r1,r2
  r0 = {}
  r1 = r0
  r2 = P.currentTimeMillis()
  d.a_Random = r0
  do return end
end
end
