local M={}
local keys={[24]={layer=9,field="goldKeys"},[25]={layer=8,field="silverKeys"}}
local side={[17]=-1,[18]=1}

-- M7 stores its group in the third byte. Zero is a valid group index.
function M.gate(i,id)
    local x,y=i.q_AB[id],i.r_AB[id]
    local row=x and i.layer[x]
    local gate=row and y and y>0 and row[y]
    if gate and bit.band(gate,255)==7 and bit.band(bit.rshift(gate,16),255)==id then
        return gate,x,y
    end
end

function M.busy(i,v)
    return keys[v.aA_I] and side[i.a_ALg[0].f_I]
end

-- mcc_V chose the side when starting animation 17/18. Input may subsequently
-- change the hero's facing, so it must never be used to select the lock again.
function M.open(i,v,pose)
    local key,dx=keys[v.aA_I],side[pose]
    if not key or not dx or v[key.field]<=0 then return end
    local x,y=v.playerX+dx,v.playerY
    local column=i.layer[x]
    local lock=column and column[y]
    if not lock or bit.band(lock,255)~=key.layer or bit.band(lock,65536)~=0 then return end
    local id=bit.band(bit.rshift(lock,8),255)
    local gate=M.gate(i,id)
    if not gate or bit.band(gate,0xf000)~=0 or bit.band(gate,0xf00)==0 then return end
    i.layer[x][y]=bit.bor(lock,65536)
    v[key.field]=v[key.field]-1
    i.mr_V_I(v,id)
end

return M

