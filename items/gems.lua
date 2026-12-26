return function(P)
local i=P.i

-- i.java  15429   r(II)V
function i.takeGem(player,x,y)
    i.md_V_I_I_I(player,x,y,3)
    player.gems=player.gems+1
    i.tiles[x][y]=-1
    player.gemsLeft=player.gemsLeft-1
    player.bi_I=0
    if player.gemsLeft==0 then i.tiles[player.Q_I][player.R_I]=-1 end
    if i.tiles[x][y-1]==-1 then i.mb_V_I_I(player,x,y-1) end
    i.mb_V_I_I(player,x,y)
    i.mB_V(player)
end
end
