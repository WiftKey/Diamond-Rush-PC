local engine=require("core.engine")
local boot=require("tests.integration.boot")
return function()
    local P=engine.new(true)
    boot(P,0,0)
    local i,v=P.i,P.game
    -- Synthetic grid. The guard timer must run at the selected boundary.
    local size=47
    for _,field in ipairs({"tiles","layer","params","offsets","dirty","water"}) do
        i[field]=P.array((field=="tiles" or field=="layer") and -1 or 0,size,size)
    end
    v.mapWidth,v.mapHeight=size,size
    v.playerX,v.playerY=23,23
    assert(P.settings.distance==8)
    for radius=8,20 do
        P.settings.distance=radius
        for _,dx in ipairs({-1,1}) do
            local x=23+radius*dx
            i.tiles[x][23],i.tiles[x][22]=16,16
            i.dirty[x][23],i.offsets[x][23],i.params[x][23]=24,20,2
            i.tiles[x+dx][23]=16
            i.dirty[x+dx][23],i.offsets[x+dx][23]=24,20
            i.tiles[35][27],i.dirty[35][27]=0,24
            i.updateCells(v)
            assert(i.offsets[x][23]==19 and i.offsets[x+dx][23]==20,"guard radius "..radius)
            assert(i.dirty[35][27]==24 and i.tiles[35][27]==0,"stone outside original range")
            for _,u in ipairs({x,x+dx}) do
                i.tiles[u][23],i.tiles[u][22],i.dirty[u][23]=-1,-1,0
            end
        end
    end
    print("PASS enemy range 8..20, guard ticks and stone isolation")
end