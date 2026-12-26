local Engine=require("core.engine")
local boot=require("tests.integration.boot")
local data=require("core.data")
local checks={}
local function check(name,run) checks[#checks+1]={name,run} end
check("compass directions",function(i,v)
    v.ax_I=0
    for a,d in ipairs({{0,-1},{1,-2},{1,-1},{2,-1},{1,0},{2,1},{1,1},{1,2},
                       {0,1},{-1,2},{-1,1},{-2,1},{-1,0},{-2,-1},{-1,-1},{-1,-2}}) do
        i.k_AB[0],i.k_AB[1]=v.playerX+d[1],v.playerY+d[2]
        i.mbp_V(v)
        assert(v.ac_I==a-1)
    end
end)
check("pixel contact",function(i)
    assert(i.overlap(0,0,23,23)==1)
    assert(i.overlap(0,0,24,0)==0)
    assert(i.movingOverlap(4,4,2,18,3,4,0,0)==1)
    assert(i.movingOverlap(4,4,2,0,3,4,0,0)==0)
end)
check("probe and movement",function(i,v)
    assert(i.tryMove(v,1,0,1)==1 and v.playerX==8 and v.moveLeft==0)
    assert(i.tryMove(v,1,0,0)==1 and v.playerX==9 and v.moveLeft==18)
end)
check("wall",function(i,v)
    i.tiles[9][8]=80
    assert(i.tryMove(v,1,0,0)==0 and v.playerX==8)
end)
check("stone push",function(i,v)
    i.tiles[9][8]=0
    i.tiles[9][9]=80
    v.pushTimer=0
    assert(i.tryMove(v,1,0,0)==1)
    assert(i.tiles[10][8]==0 and i.tiles[9][8]==-1)
end)
check("blocked push",function(i,v)
    i.tiles[9][8]=0
    i.tiles[10][8]=80
    assert(i.tryMove(v,1,0,0)==0)
    assert(i.tiles[9][8]==0)
end)
check("stone fall",function(i,v)
    i.tiles[6][6]=0
    i.updateGravity(v)
    assert(i.tiles[6][6]==-1 and i.tiles[6][7]==0)
    assert(i.offsets[6][7]==18 and bit.band(i.params[6][7],7)==3)
end)
check("suspended stone",function(i,v)
    i.tiles[6][6]=0
    i.layer[6][6]=35
    i.updateGravity(v)
    assert(i.tiles[6][6]==0)
end)
check("water bit fields",function(i,v)
    i.a_AJ=data.array(0,15)
    i.writeFluid(v,1,1,57,1)
    i.writeFluid(v,1,5,0,3)
    i.writeFluid(v,1,42,37,6)
    assert(i.readFluid(1,57,1)==1 and i.readFluid(1,0,3)==5 and i.readFluid(1,37,6)==42)
end)
check("underwater movement",function(i,v)
    i.water=data.array(0,v.mapWidth,v.mapHeight)
    i.water[9][8]=1
    i.i_AB[10]=0
    assert(i.tryMove(v,1,0,1)==0)
    i.i_AB[10]=1
    assert(i.tryMove(v,1,0,1)==1)
end)
check("spike timers",function(i,v)
    for _,s in ipairs({{0,0,0},{22,11,48},{45,48,0},{89,0,0}}) do
        i.tick=s[1];i.spikePhase(v)
        assert(v.aI_I==s[2] and v.aK_I==s[3])
    end
end)
check("health clamp",function(i,v)
    i.setHealth(v,100);assert(v.health==4)
    i.setHealth(v,-1);assert(v.health==0)
end)
check("gems and lock",function(i,v)
    v.gemsLeft,v.Q_I,v.R_I=2,10,8
    i.tiles[10][8]=12
    i.tiles[7][8],i.tiles[8][8]=1,1
    i.takeGem(v,7,8)
    assert(v.gemsLeft==1 and i.tiles[10][8]==12)
    i.takeGem(v,8,8)
    assert(v.gemsLeft==0 and i.tiles[10][8]==-1 and v.gems==2)
end)
check("checkpoint",function(i,v)
    i.storeCheckpoint(v)
    i.tiles[6][6]=10;v.playerX=10;v.gems=5
    i.restoreCheckpoint(v)
    assert(v.playerX==8 and v.gems==0 and i.tiles[6][6]==-1)
end)
check("guard timer",function(i,v)
    v.playerX,v.playerY=7,6
    i.tiles[6][6],i.tiles[6][5]=16,16
    i.params[6][6]=2
    i.updateGuard(v)
    assert(i.offsets[6][6]==36)
end)
check("brazier",function(i,v)
    i.tiles[6][6]=36
    i.updateBrazier(v);assert(i.params[6][6]==0)
    i.tiles[6][5]=11
    i.updateBrazier(v);assert(i.params[6][6]==1)
end)
require("tests.mechanics.objects")(check)
return function()
    for _,spec in ipairs(checks) do
        local P=Engine.new(true)
        boot(P,0,0)
        local i,v=P.i,P.game
        -- Isolated unit fixture. The playthrough tests use pristine level data.
        for x=4,12 do for y=4,12 do
            i.tiles[x][y],i.layer[x][y]=-1,-1
            i.params[x][y],i.offsets[x][y]=0,0
        end end
        v.playerX,v.playerY,v.cellX,v.cellY=8,8,6,6
        v.moveLeft,v.aW_I,v.v_Z=0,0,0
        print("CHECK",spec[1])
        spec[2](i,v)
    end
end
