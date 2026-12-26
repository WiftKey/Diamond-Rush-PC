-- Preserve the original priority, including the phone's numeric controls.
local directions={{4097,1},{262146,3},{16388,4},{65544,2}}
local M={}

local function face(P,v,dir)
    if v.health<=0 or v.aW_I~=0 or v.aA_I~=-1 or v.an_I~=0 or v.v_Z~=0
        or v.freezeTicks>0 or v.a_Lc or v.C_Z~=0 or v.cl_I~=0 or v.k_B==5
        or bit.band(v.playerFlags,112+2048+16384)~=0 then return end
    local pose=P.i.a_ALg[0].f_I
    if pose==19 or pose==40 or pose==48 then return end
    if v.moveLeft>0 then
        -- A tap during a step must not redirect that step or start another.
        P.controls.queuedTurn=dir
        return
    end
    v.playerFlags=bit.bor(bit.band(v.playerFlags,bit.bnot(4096+8+7)),dir)
    P.i.mn_V_I(v,dir-1)
end

function M.finish(P,v)
    local input=P.controls
    if not input or not input.queuedTurn then return end
    local dir=input.queuedTurn
    input.queuedTurn=nil
    face(P,v,dir)
end

function M.direction(P,v)
    local input=P.controls
    if input then input.queuedTurn=nil end
    for _,binding in ipairs(directions) do
        local mask,dir=binding[1],binding[2]
        if bit.band(P.i.keyMask,mask)~=0 then
            if input and bit.band(input.shortMask or 0,mask)~=0 then
                v.j_B=0
                face(P,v,dir)
            else
                v.j_B=dir
            end
            return true
        end
    end
    return false
end

return M