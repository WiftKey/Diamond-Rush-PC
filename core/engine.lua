local motion=require("graphics.interpolation")
local cfg=require("core.config")
local data = require("core.data")
local surface = require("graphics.surface")
local Engine={}
function Engine.new(testing)
    local P={a={},b={},c={},d={},e={},f={},g={},h={},i={},app={a_AB=data.bytes("1.0.3")},ms=0,testing=testing}
    for _,m in ipairs({data,surface}) do for k,v in pairs(m) do P[k]=v end end
    P.currentTimeMillis=function() return P.ms+100000 end
    P.vibrate=function() return 0 end
    P.platformRequest=function() return 0 end
    P.getAppProperty=function() return "no" end
    P.exit=function() love.event.quit() end
    require("save.save_manager")(P)
    P.settings=require("save.settings").load(P)
    require("audio.mixer")(P)
    require("core.link")(P)
    local i=P.i
    local game=P.newi()
    P.game=game
    P.display=surface.getGraphics(surface.blank(240,320))
    i.init(game,P.app)
    i.resume(game)
    i.resetClock(game)
    i.readPreferences(game)
    motion.install(P)
    love.graphics.push("all")
    i.startMenu(game)
    motion.begin(P)
    i.renderState(game,P.display)
    love.graphics.pop()
    return P
end
function Engine.tick(P)
    local i,v=P.i,P.game
    P.ms=P.ms+cfg.tickMS
    v.e_J=P.currentTimeMillis()
    love.graphics.push("all")
    i.updateState(v)
    if v.z_Z~=0 then love.graphics.pop();P.exit();return end
    if i.state~=2 then i.tick=i.tick+1 end

    love.graphics.origin()
    love.graphics.setLineStyle("rough")
    motion.begin(P)
    i.renderState(v,P.display)
    motion.finish(P)
    love.graphics.pop()
    v.t_Z=0
    if i.state~=2 then i.frames=i.frames+1 end
end
return Engine

