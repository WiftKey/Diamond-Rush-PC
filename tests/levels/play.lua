local Engine=require("core.engine")
local boot=require("tests.integration.boot")
local render=require("graphics.interpolation").render
local bosses=require("tests.enemies.bosses")
return function(distance)
    local rng=love.math.newRandomGenerator(121)
    local links=0
    for _,entry in ipairs(require("tests.levels.hashes")) do
        local w,id=entry[1],entry[2]
        local P=Engine.new(true)
        if distance then P.settings.distance=distance end
        local keys=boot(P,w,id,315)
        local i,v=P.i,P.game
        assert(i.state==1 and v.worldId==w and v.levelId==id,"Load failed "..w.."/"..id)
        links=links+require("tests.mechanics.locks").links(P)
        bosses(P)
        for t=316,790 do
            if t%16==0 then
                keys.reset()
                keys.press(({"up","down","left","right","right","e","e","escape"})[rng:random(1,8)])
            end
            if i.state==2 then keys.reset();keys.press("return") end
            keys.tick()
            Engine.tick(P)
            if t%60==0 then render(P.display,.5) end
        end
        print("PASS map",w,id,v.playerX,v.playerY)
        io.stdout:flush()
        collectgarbage("collect")
        love.event.pump()
    end
    print("PASS lock links",links)
end
