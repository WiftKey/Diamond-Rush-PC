return function(P)
local i=P.i

-- i.java  15611   g(I)I
function i.mg_I_I(v0)
  local r0
  if v0 >= 0 then goto L9 end
  r0 = math.abs(v0)
  v0 = r0
  ::L9::
  r0 = v0
  if r0 == 1 then goto L252 end
  if r0 == 2 then goto L254 end
  if r0 == 3 then goto L256 end
  if r0 == 4 then goto L258 end
  if r0 == 5 then goto L261 end
  if r0 == 6 then goto L264 end
  if r0 == 7 then goto L267 end
  if r0 == 23 then goto L270 end
  if r0 == 35 then goto L278 end
  if r0 == 42 then goto L274 end
  if r0 == 48 then goto L282 end
  if r0 == 49 then goto L286 end
  if r0 == 50 then goto L290 end
  if r0 == 51 then goto L294 end
  if r0 == 52 then goto L298 end
  if r0 == 53 then goto L302 end
  if r0 == 54 then goto L306 end
  if r0 == 55 then goto L310 end
  if r0 == 56 then goto L314 end
  if r0 == 57 then goto L318 end
  goto L322
  ::L252::
  do return 1 end
  ::L254::
  do return 2 end
  ::L256::
  do return 4 end
  ::L258::
  do return 8 end
  ::L261::
  do return 16 end
  ::L264::
  do return 32 end
  ::L267::
  do return 64 end
  ::L270::
  do return 128 end
  ::L274::
  do return 256 end
  ::L278::
  do return 512 end
  ::L282::
  do return 1024 end
  ::L286::
  do return 2048 end
  ::L290::
  do return 4096 end
  ::L294::
  do return 8192 end
  ::L298::
  do return 16384 end
  ::L302::
  do return 32768 end
  ::L306::
  do return 65536 end
  ::L310::
  do return 131072 end
  ::L314::
  do return 262144 end
  ::L318::
  do return 524288 end
  ::L322::
  do return 0 end
end
end
