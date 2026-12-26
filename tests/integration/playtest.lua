local M={}
function M.update(s,input)
    if s.sequence==0 then return end
    if s.waiting then
        local v=s.p.game
        s.initialX=v.playerX
        assert(v.worldId==2 and v.levelId==2 and v.lives==44)
        s:resume()
        input.press("dpright",true)
    elseif s.n>=12 and not s.marked then
        input.release("dpright",true)
        assert(s.p.game.playerX>s.initialX,"Expected movement")
        s.marked=true
        s:mark()
    elseif s.n>=45 then
        s:flush()
        local fs=love.filesystem
        assert(fs.getIdentity()=="DiamondRushPlaytestCheck")
        local events=assert(fs.read(s.path.."/events.tsv"))
        assert(events:find("MARK") and events:find("mark.png"))
        assert(fs.getInfo(s.path.."/ticks.tsv").size>400)
        assert(fs.getInfo(s.path.."/perf.tsv").size>70)
        print("PASS isolated Tibet 3, input, marker, performance",s.n)
        love.event.quit()
    end
end
return M

