local Engine=require("core.engine")
return function(P,keys)
    local i,v=P.i,P.game
    assert(v.worldId==0 and v.levelId==13 and v.playerX==5 and v.playerY==4)
    keys.press("right")
    for t=1,47 do keys.tick();Engine.tick(P) end
    keys.release("right")
    assert(v.a_Lc and v.playerX==6)
    keys.press("escape");keys.release("escape")
    for t=1,20 do keys.tick();Engine.tick(P) end
    assert(not v.a_Lc)
    keys.press("escape");keys.release("escape")
    keys.tick();Engine.tick(P)
    assert(i.state==2)
    keys.press("e");keys.release("e")
    for t=1,14 do keys.tick();Engine.tick(P) end
    assert(i.state==1)
end