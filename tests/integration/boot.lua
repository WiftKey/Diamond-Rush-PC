local Engine=require("core.engine")
local Controls=require("input.desktop")
return function(P,world,id,last)
    local keys=Controls.new(P)
    for t=1,last or 315 do
        if t==145 then
            keys.press("return")
            keys.release("return")
        end
        if t==160 and id then
            assert(P.i.state==5)
            P.game.worldId,P.game.levelId=world,id
        end
        keys.tick()
        Engine.tick(P)
        if t<145 then assert(P.i.state==4 and P.game.bo_I==0) end
    end
    return keys
end