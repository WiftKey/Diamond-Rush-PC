local layer=require("world.layer_init")
local object=require("world.object_init")
local finish=require("world.group_init")
return function(P)
    local i=P.i
    -- i.java  11600   bD()V
    function i.initTiles(world)
        local ctx={counts={},links={},styles={},objects=0,beacons=0,bits=0,scenes=0}
        world.X_I,world.Y_I,world.aY_I,world.bu_I=0,0,0,0
        world.ag_Z,world.ah_Z,world.ai_Z,world.al_I=0,0,0,0
        for x=0,world.mapWidth-1 do
            for y=0,world.mapHeight-1 do
                i.offsets[x][y],i.dirty[x][y]=0,0
                local m,param,tile=i.layer[x][y],i.params[x][y],i.tiles[x][y]
                layer(P,world,ctx,x,y,m,param)
                object(P,world,ctx,x,y,tile,param)
            end
        end
        finish(P,world,ctx)
    end
end
