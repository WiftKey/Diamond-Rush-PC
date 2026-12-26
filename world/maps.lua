local data = require("core.data")
local M={}

local function word(s,offset)
    local lo,hi=s:byte(offset,offset+1)
    return lo+hi*256
end

-- Original zero-based coordinates, separate grids for objects and parameters.
function M.decode(world,id)
    local path=("assets/original/w%d.bin"):format(world)
    local s=assert(love.filesystem.read(path))
    assert(id>=0 and id<s:byte(2),"Unknown level")
    local pos=3
    for level=0,id do
        local w,h=word(s,pos),word(s,pos+2)
        pos=pos+4
        local len=w*h
        assert(pos+3*len-1<=#s,"Truncated map")
        if level==id then
            local function plane()
                local a=data.array(0,w,h)
                for y=0,h-1 do
                    for x=0,w-1 do a[x][y]=data.byte(s:byte(pos+x)) end
                    pos=pos+w
                end
                return a
            end
            local T=plane()
            local B=plane()
            local M=plane()
            return w,h,T,B,M
        end
        pos=pos+3*len
    end
end

function M.load(P,world,id)
    local w,h,T,B,layer=M.decode(world,id)
    P.game.mapWidth,P.game.mapHeight=w,h
    P.i.tiles,P.i.params,P.i.layer=T,B,layer
    P.i.offsets,P.i.dirty=data.array(0,w,h),data.array(0,w,h)
end
return M