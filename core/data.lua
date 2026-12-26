local ffi = require("ffi")
local M = {}
function M.list(...)
    local a={n=select("#",...)}
    for j=0,a.n-1 do a[j]=select(j+1,...) end
    return a
end
function M.array(default, n, ...)
    local t = {n=n}
    if select("#",...)>0 then
        for j=0,n-1 do t[j]=M.array(default,...) end
    elseif default~=nil then
        for j=0,n-1 do t[j]=default end
    end
    return t
end

function M.arraycopy(a,x,b,y,n)
    if a==b and x<y then
        for k=n-1,0,-1 do b[y+k]=a[x+k] end
    else
        for k=0,n-1 do b[y+k]=a[x+k] end
    end
end

function M.byte(x) return bit.arshift(bit.lshift(x,24),24) end
function M.short(x) return bit.arshift(bit.lshift(x,16),16) end
function M.char(x) return bit.band(x,65535) end
function M.int(x) return bit.tobit(x) end
function M.long(x) return ffi.cast("int64_t",x) end
function M.neg(x) return bit.tobit(-x) end
function M.div(a,b) return bit.tobit(math.modf(a/b)) end
function M.compare(a,b) return a==b and 0 or a<b and -1 or 1 end
function M.initInteger(t,x) t.value=x end
function M.intValue(t) return t.value end
function M.byteValue(t) return M.byte(t.value) end
function M.put(t,k,v) local z=t[k.value]; t[k.value]=v; return z end
function M.get(t,k) return t[k.value] end
function M.nextInt() return bit.tobit(math.floor(love.math.random()*4294967296)) end

function M.pack(a,x,n)
    local bytes={}
    for k=0,(n or a.n)-1 do bytes[k+1]=string.char(bit.band(255,a[(x or 0)+k])) end
    return table.concat(bytes)
end
function M.bytes(s)
    local a={n=#s}
    for k=1,#s do a[k-1]=M.byte(s:byte(k)) end
    return a
end
local function str(x)
    if type(x)=="table" then return x.value end
    return tostring(x)
end
M.toString=str
M.valueOf=str
function M.initString(t,x,o,n) t.value=o and M.pack(x,o,n) or x and str(x) or "" end
M.initStringBuffer=M.initString
function M.append(t,x) t.value=t.value..str(x);return t end
function M.appendChar(t,x) return M.append(t,string.char(x%256)) end
function M.setCharAt(t,i,x) t.value=t.value:sub(1,i)..string.char(x%256)..t.value:sub(i+2) end
function M.delete(t,a,b) t.value=t.value:sub(1,a)..t.value:sub(b+1);return t end
function M.length(t) return #str(t) end
function M.charAt(t,i) return str(t):byte(i+1) or 0 end
function M.indexOf(t,c,i) return (str(t):find(string.char(c%256),(i or 0)+1,true) or 0)-1 end
function M.compareTo(t,s) return M.compare(str(t),str(s)) end
function M.substring(t,a,b) return str(t):sub(a+1,b) end
function M.toLowerCase(t) return str(t):lower() end
function M.endsWith(t,s) return str(t):sub(-#str(s))==str(s) and 1 or 0 end

function M.getResourceAsStream(_,path)
    local name=str(path):gsub("^/","")
    return {s=assert(love.filesystem.read("assets/original/"..name)),pos=0}
end
function M.initByteArrayInputStream(t,a) t.s=M.pack(a);t.pos=0 end
function M.skip(t,n)
    local k=math.max(0,math.min(#t.s-t.pos,n))
    t.pos=t.pos+k
    return k
end
function M.read(t,a,x,n)
    if t.pos>=#t.s then return -1 end
    if not a then t.pos=t.pos+1;return t.s:byte(t.pos) end
    n=math.min(n or a.n,#t.s-t.pos)
    for k=1,n do a[(x or 0)+k-1]=M.byte(t.s:byte(t.pos+k)) end
    t.pos=t.pos+n
    return n
end
return M