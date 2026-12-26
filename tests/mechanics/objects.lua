return function(check)
    check("T10 dig",function(i,v)
        i.tiles[9][8]=10
        v.x_B=3
        assert(i.tryMove(v,1,0,1)==1 and i.params[9][8]==0)
        assert(i.tryMove(v,1,0,0)==1 and i.params[9][8]==1)
        v.cellX,v.cellY=9,8
        i.mbW_V(v)
        assert(i.tiles[9][8]==-1 and i.layer[9][8]==32)
    end)
    check("T14 delay",function(i,v)
        i.tiles[6][6]=14
        i.params[6][6]=20*256
        i.movingTrap(v)
        assert(i.params[6][6]==19*256)
        i.movingTrap(v)
        assert(i.params[6][6]==18*256)
    end)
    check("T22 and T23 horizontal fire",function(i,v)
        v.playerY=6
        v.b_J=0
        i.mo_V_I_I(v,23,3)
        assert(v.health==4)
        i.mo_V_I_I(v,22,1)
        assert(v.health==4)
        i.mo_V_I_I(v,22,2)
        assert(v.health==3)
    end)
    check("T30 chain",function(i,v)
        i.tiles[6][6],i.tiles[7][6]=30,30
        i.params[6][6]=4
        i.mbT_V(v)
        assert(i.params[7][6]==1 and i.params[6][6]==5)
        for t=5,16 do i.mbT_V(v) end
        assert(i.tiles[6][6]==-1)
    end)
    check("T37 breakdown",function(i,v)
        i.tiles[6][6],i.params[6][6]=37,7
        i.mbU_V(v)
        assert(i.tiles[6][6]==37)
        i.mbU_V(v)
        assert(i.tiles[6][6]==-1)
    end)
    check("T44 icicle",function(i,v)
        v.playerX,v.cameraY=6,0
        i.tiles[6][6]=44
        i.updateIcicle(v)
        assert(i.offsets[6][6]==10)
        for t=1,10 do i.updateIcicle(v) end
        assert(i.layer[6][6]==34 and i.params[6][6]==27)
    end)
    check("M7 gate timer",function(i,v)
        i.layer[6][6]=4096+7
        i.tick=2
        i.mcd_V(v)
        assert(i.layer[6][6]==4103)
        i.tick=3
        i.mcd_V(v)
        assert(i.layer[6][6]==8199)
    end)
    check("M9 corresponding key",function(i,v)
        v.playerX,v.playerY=7,6
        i.layer[6][6]=9
        v.goldKeys,v.silverKeys=0,1
        i.mcc_V(v)
        assert(v.aA_I~=24)
        v.goldKeys=1
        i.mcc_V(v)
        assert(v.aA_I==24 and i.a_ALg[0].f_I==17)
    end)
    check("hidden pickup",function(i,v)
        v.playerX,v.playerY=6,6
        i.tiles[6][6]=2
        i.layer[6][6]=255*256+33
        i.pickup(v,2)
        assert(i.tiles[6][6]==2)
        i.layer[6][6]=-1
        i.pickup(v,2)
        assert(i.tiles[6][6]==-1 and v.aD_I==2)
    end)
    check("T40 ability",function(i,v)
        v.playerX,v.playerY=6,6
        i.tiles[6][6]=40
        i.pickup(v,40)
        assert(i.i_AB[10]==1 and i.tiles[6][6]==-1)
    end)
    check("T7 full health",function(i,v)
        v.playerX,v.playerY=6,6
        i.tiles[6][6]=7
        local score=v.aY_I
        i.pickup(v,7)
        assert(v.aY_I==score+10 and v.aC_I==10)
    end)
    check("T6 lives limit",function(i,v)
        v.playerX,v.playerY=6,6
        v.lives,v.health=99,2
        i.tiles[6][6]=6
        i.pickup(v,6)
        assert(v.aD_I==7 and v.lives==99)
    end)
end