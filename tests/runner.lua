local Engine=require("core.engine")
local boot=require("tests.integration.boot")
local M={}
local capture
function M.run(P,input,which)
    love.math.setRandomSeed(103)
    if which=="about" or which=="unit" or which=="all" then
        require("tests.integration.about")(which=="about")
        if which=="about" then return end
    end
    if which=="hud" or which=="unit" or which=="all" then
        require("tests.integration.hud")(which=="hud")
        if which=="hud" then return end
    end
    if which=="logo" or which=="screens" or which=="unit" or which=="all" then
        require("tests.integration.logo")(P)
        if which=="logo" then return end
    end
    if which=="beam" or which=="all" or which=="unit" then
        require("tests.integration.beam")()
        if which=="beam" then return end
    end
    if which=="locks" or which=="all" or which=="unit" then
        require("tests.mechanics.locks").run()
        if which=="locks" then return end
    end
    if which=="knight" or which=="all" or which=="unit" then
        require("tests.enemies.knight")(which=="knight")
        if which=="knight" then return end
    end
    if which=="counter" then return require("tests.integration.worldmap")(true) end
    if which=="anaconda" or which=="all" or which=="unit" then
        require("tests.enemies.anaconda").standalone()
        if which=="anaconda" then return end
    end
    if which=="titles" or which=="all" or which=="unit" then
        require("tests.integration.titles")(which=="titles")
        if which=="titles" then return end
    end
    if which=="campaign" or which=="rock" or which=="secret7" or which=="bavariaSecret" then
        local branch=({secret7="angkor7",bavariaSecret="bavaria4"})[which]
        return require("tests.integration.campaign")(which=="rock",branch)
    end
    if which=="unit" or which=="all" or which=="prompts" then
        require("tests.integration.prompts")()
        if which=="prompts" then return end
    end
    if which=="audit" then return require("tests.levels.audit")() end
    if which=="fluids" or which=="all" or which=="unit" then
        require("tests.integration.fluids")(which=="fluids")
        if which=="fluids" then return end
    end
    if which=="walking" or which=="all" or which=="unit" then
        require("tests.integration.walking")(which=="walking")
        if which=="walking" then return end
    end
    if which=="death" or which=="all" or which=="unit" then
        require("tests.integration.death")(which=="death")
        if which=="death" then return end
    end
    if not which or which=="all" or which=="unit" then
        require("tests.levels.data")()
        print("PASS 41 T/B/M")
        require("tests.mechanics.specs")()
        local session=Engine.new(true)
        local keys=boot(session)
        require("tests.integration.profile")(session)
        require("tests.integration.story")(session,keys)
        require("tests.integration.resources")()
        require("tests.integration.worldmap")()
        require("tests.integration.widescreen")()
        local pages=require("tests.integration.pages")
        pages.menu(Engine.new(true))
        local pause=Engine.new(true)
        pages.pause(pause,boot(pause,0,0))
        local load=Engine.new(true)
        boot(load,nil,nil,176)
        pages.edges(load)
        require("tests.integration.compass")(Engine.new(true))
        print("PASS unit and integration")
    end
    if not which or which=="all" or which=="levels" then
        require("tests.levels.play")()
    end
    if which=="controls" or which=="all" or which=="unit" then
        require("tests.integration.controls")(which=="controls")
        if which=="controls" then return end
    end
    if which=="range" then
        require("tests.levels.play")(require("core.config").maxRadius)
        print("PASS maximum range")
        return
    end
    if which=="hover" or which=="all" or which=="unit" then
        require("tests.integration.display").hover()
        if which=="hover" then return end
    end
    if which=="display" then
        require("tests.integration.display").switch()
        local display=require("graphics.display")
        local s=P.settings
        P.testWindow=true
        s.fullscreen=false
        for _,value in ipairs({"800x600","1280x720"}) do
            s.resolution=value
            display.apply(P)
            local w,h=love.graphics.getDimensions()
            assert(not love.window.getFullscreen() and display.label(s)==w.."x"..h)
            print("PASS window",w,h)
        end
        s.fullscreen=true;s.resolution="auto"
        display.apply(P)
        assert(love.window.getFullscreen())
        print("PASS fullscreen",love.graphics.getDimensions())
        return
    end
    if which=="settings" or which=="all" or which=="unit" then
        require("tests.integration.settings")(which=="settings")
        require("tests.enemies.radius")()
        if which=="settings" then return end
    end
    if which=="all" or which=="unit" then require("tests.integration.dialogues")(false,true) end
    if which=="ru" then
        require("tests.integration.dialogues")(true,true)
        require("tests.integration.screens")(true,true)
        return
    end
    if which=="screens" or which=="all" or which=="unit" then
        require("tests.integration.dialogues")(which=="screens")
        require("tests.integration.screens")(which=="screens")
        if which=="screens" then return end
    end
    if which=="pause" then
        local keys=boot(P,0,0)
        keys.press("escape");keys.tick();Engine.tick(P)
    elseif which=="scene" then
        local keys=boot(P)
        keys.press("right")
        for t=1,47 do keys.tick();Engine.tick(P) end
    elseif which=="load" then boot(P,nil,nil,176)
    elseif which=="options" or which=="help" then require("tests.integration.pages").menu(P,which)
    elseif which=="compass" then require("tests.integration.compass")(P)
    elseif which=="menu" then assert(P.display.state==4)
    elseif which=="intro" then boot(P)
    else boot(P,0,0) end
    if which=="perf" then M.started=love.timer.getTime();M.frames=0;M.elapsed=0 end
    capture=which and which~="levels" and which~="unit" and which~="all" and which~="perf"
    print("PASS",which or "all")
end
function M.capture(P)
    if M.started then
        local now=love.timer.getTime()
        M.frames=M.frames+1
        local diff=now-M.started
        while M.elapsed+.05<=diff do M.elapsed=M.elapsed+.05;Engine.tick(P) end
        if diff>4 then print("FPS",M.frames/diff,"ticks",M.elapsed/.05); love.event.quit() end
        return
    end
    if not capture then love.event.quit();return end
    capture=false
    love.graphics.captureScreenshot(function(image)
        assert(image:encode("png","preview.png"))
        print(love.filesystem.getSaveDirectory().."/preview.png")
        love.event.quit()
    end)
end
return M
