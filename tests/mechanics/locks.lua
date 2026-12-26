local Engine=require("core.engine")
local boot=require("tests.integration.boot")
local M={}

-- Check every authored link at load time, including shared gates.
function M.links(p)
    local i,v=p.i,p.game
    local count=0
    for x=0,v.mapWidth-1 do
        for y=0,v.mapHeight-1 do
            local raw=i.layer[x][y]
            local kind=bit.band(raw,255)
            if kind==8 or kind==9 then
                local id=bit.band(bit.rshift(raw,8),255)
                local link=require("mechanics.locks").gate(i,id)
                assert(link,("Lock %d/%d (%d,%d) -> %d"):format(v.worldId,v.levelId,x,y,id))
                count=count+1
            end
        end
    end
    return count
end

function M.run()
    local p=Engine.new(true)
    boot(p,2,1)
    local i,v=p.i,p.game
    -- Isolated fixture based on Tibet 2. A gem two cells behind the hero
    -- would normally turn a hook action away from the lock.
    i.i_AB[9]=2
    local cases=0
    local function start(kind,side)
        v.playerX,v.playerY=11,5
        v.cellX,v.cellY=11+side,5
        v.silverKeys,v.goldKeys=2,2
        v.aA_I,v.moveLeft,v.playerFlags,v.j_B,v.k_B=-1,0,1,0,0
        i.keyMask=0
        i.mn_V_I(v,0)
        for x=8,14 do
            i.tiles[x][5],i.layer[x][5]=-1,-1
        end
        i.tiles[11-2*side][5]=1
        i.tiles[11+side][5],i.layer[11+side][5]=31,kind
        i.q_AB[0],i.r_AB[0]=10,6
        i.layer[10][6]=7+256
        i.mcc_V(v)
        assert(i.a_ALg[0].f_I==(side<0 and 17 or 18))
    end
    for _,kind in ipairs({8,9}) do
        for _,side in ipairs({-1,1}) do
            for _,mask in ipairs({16,32768,0}) do
                start(kind,side)
                for tick=1,16 do
                    if v.aA_I~=-1 then
                        i.keyMask=mask
                        i.playerInput(v)
                    end
                    i.resolveAction(v)
                end
                assert(i.layer[11-side][5]==-1,"Changed opposite tile")
                assert(bit.band(i.layer[11+side][5],65536)~=0,"Lock not opened")
                assert(v.silverKeys==(kind==8 and 1 or 2) and v.goldKeys==(kind==9 and 1 or 2))
                assert(bit.band(i.layer[10][6],0xf000)==4096,"Gate did not start opening exactly once")
                cases=cases+1
            end
        end
    end
    -- Unrelated changes to facing must not redirect a pending key use.
    start(8,-1)
    v.playerFlags=2
    i.layer[12][5]=9
    i.layer[10][6]=7+512
    for tick=1,16 do i.resolveAction(v) end
    assert(i.layer[12][5]==9 and v.goldKeys==2 and v.silverKeys==1)
    assert(i.layer[10][6]==7+256,"Shared gate should still need one key")

    -- A stale or broken link must not consume a key or touch another gate.
    for _,breakLink in ipairs({
        function() i.layer[10][5]=-1 end,
        function() i.layer[10][5]=9 end,
        function() i.layer[10][5]=8+65536 end,
        function() i.layer[10][5]=8+255*256 end,
        function() i.layer[10][6]=7+256+65536 end,
        function() i.layer[10][6]=-1 end,
        function() i.layer[10][6]=7+4096 end,
        function() v.silverKeys=0 end,
    }) do
        start(8,-1)
        breakLink()
        local key,cell,gate=v.silverKeys,i.layer[10][5],i.layer[10][6]
        for tick=1,16 do i.resolveAction(v) end
        assert(v.aA_I==-1 and v.silverKeys==key and v.goldKeys==2)
        assert(cell==i.layer[10][5] and gate==i.layer[10][6],"Invalid lock changed a tile")
    end
    i.mr_V_I(v,255)
    print("PASS changed facing, shared gate, invalid targets and missing links")
    print("PASS lock colour, side, action and key consumption",cases)
end

return M

