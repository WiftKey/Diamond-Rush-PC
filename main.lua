local Engine=require("core.engine")
local Layout=require("graphics.layout")
local Controls=require("input.desktop")
local cfg=require("core.config")
local Display=require("graphics.display")
local Mouse=require("input.mouse")
local Hit=require("ui.hit")
local Cursor=require("graphics.cursor")
local P,input,tests,pointer
local accumulator=0
local suspended=false
local live
function love.load(args)
    love.graphics.setDefaultFilter("nearest","nearest")
    love.graphics.setBackgroundColor(.02,.05,.07)
    if args[1]=="--test" then tests=require("tests.runner") end
    local check=args[1]=="--playtest-check"
    local path
    if args[1]=="--playtest" or check then path=require("playtest.start").prepare(check) end
    P=Engine.new(tests~=nil)
    input=Controls.new(P)
    if not tests then
        pointer=Mouse.new(P,input)
        Display.apply(P)
        love.mouse.setVisible(false)
        pointer.move(love.mouse.getPosition())
    end
    Layout.load(P)
    if path then live=require("playtest.start").start(P,input,path,check) end
    if tests then tests.run(P,input,args[2]) end
end

function love.update(dt)
    if live then
        live:frame(dt,suspended)
        if live.check then require("tests.integration.playtest").update(live,input) end
        if live.waiting then return end
    end
    if suspended or tests then return end
    pointer.update(dt)
    accumulator=accumulator+math.min(dt,cfg.maxCatchup)
    while accumulator>=cfg.tick do
        pointer.tick()
        input.tick()
        if live then live:before(input) end
        Engine.tick(P)
        if live then live:after() end
        if P.changeDisplay then
            P.changeDisplay=false
            Display.apply(P)
            require("save.settings").store(P)
            pointer.drag=nil
        end
        accumulator=accumulator-cfg.tick
    end
end

function love.draw()
    if tests then Layout.draw(P,1);tests.capture(P);return end
    local W,H=love.graphics.getDimensions()
    Display.frame(P,function(w,h)
        Hit.begin(P,w,h,W,H)
        Layout.draw(P,accumulator/cfg.tick,w,h)
    end)
    Cursor.draw(pointer,H)
    if live then live:draw() end
end

function love.mousemoved(x,y) if pointer then pointer.move(x,y) end end
function love.mousepressed(x,y,b)
    if live then live:resume() end
    if pointer then pointer.press(x,y,b) end
end
function love.mousereleased(x,y,b) if pointer then pointer.release(b) end end
function love.wheelmoved(_,dy) if pointer then pointer.wheel(dy) end end
function love.quit()
    if live then live:stop() end
    if pointer then pointer.release(1) end
end
function love.mousefocus(f)
    if not f and pointer then pointer.reset() end
end

function love.keypressed(key,scan,repeatPress)
    if pointer then pointer.reset() end
    if repeatPress then return end
    if P.rebind then return input.press(scan) end
    if live then
        local action=require("input.keymap").resolve(P,scan)
        if scan=="f8" and not action then live:mark();return end
        if action then live:resume() end
    end
    input.press(scan)
end
function love.keyreleased(key,scan) input.release(scan) end
function love.gamepadpressed(_,button)
    if live then live:resume() end
    input.press(button,true)
end
function love.gamepadreleased(_,button) input.release(button,true) end
function love.joystickremoved() input.reset() end
function love.focus(focused)
    if not input or tests then return end
    suspended=not focused
    if live then live.skip=true;live:event(focused and "FOCUS" or "BLUR") end
    if suspended then
        pointer.reset()
        if P.rebind and P.rebind.mode then require("input.rebind").cancel(P) end
        input.reset()
        love.audio.pause()
    elseif P.h.resume then P.h.resume() end
end
local defaultError=love.errorhandler
function love.errorhandler(message)
    local trace=debug.traceback(tostring(message),2)
    if live then pcall(live.stop,live,trace) end
    print(trace)
    io.stdout:flush()
    if tests then return function() return 1 end end
    love.mouse.setVisible(true)
    love.filesystem.write("error.log",trace)
    return defaultError(message)
end
