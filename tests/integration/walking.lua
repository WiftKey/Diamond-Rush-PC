local engine=require("core.engine")
local boot=require("tests.integration.boot")
local layout=require("graphics.layout")
local lg=love.graphics
local function capture(P,name)
    love.filesystem.createDirectory("walking")
    local canvas=lg.newCanvas(960,540)
    lg.push("all")
    lg.setCanvas(canvas)
    lg.clear()
    layout.draw(P,1,960,540)
    lg.pop()
    local image=canvas:newImageData()
    image:encode("png","walking/"..name..".png")
    image:release()
    canvas:release()
end
local cfg=require("core.config")
local motion=require("graphics.interpolation")

local function session()
    local P=engine.new(true)
    local keys=boot(P,0,0)
    local function step(n)
        for t=1,n or 1 do keys.tick();engine.tick(P) end
    end
    return P,P.game,keys,step
end

local function turns(export)
    local P,v,keys,step=session()
    local x,y=v.playerX,v.playerY
    local function stationary(dir)
        assert(v.playerX==x and v.playerY==y and v.moveLeft==0,"Step on tap")
        assert(bit.band(v.playerFlags,7)==dir,"Wrong facing "..dir)
    end
    local function tap(key,dir,ticks,pad)
        keys.press(key,pad)
        step(ticks)
        keys.release(key,pad)
        step()
        stationary(dir)
    end
    -- Facing the open corridor already used to make even a quick tap step.
    tap("right",2,0)
    tap("d",2,1)
    tap("left",4,2)
    tap("w",1,1)
    tap("down",3,0)
    tap("dpup",1,1,true)
    tap("kp6",2,1)
    P.settings.keys[3][1]="j"
    tap("j",4,1)
    if export then capture(P,"left") end
    for t=1,5 do tap("right",2,0) end
    if export then capture(P,"right") end
    step(6)
    stationary(2)
    keys.press("right")
    step(cfg.turnTicks)
    stationary(2)
    step()
    assert(v.playerX==x+1 and v.moveLeft==cfg.remaining)
    keys.release("right")
    keys.press("up");keys.release("up")
    step(6)
    x=x+1
    stationary(1)
    keys.press("right")
    step(cfg.turnTicks+8)
    keys.release("right")
    x=x+2
    stationary(2)
    step(3)
    stationary(2)
    keys.press("left");step();keys.reset();step(4)
    stationary(4)
    print("PASS tap, rebind, pad, repeated taps, turn during step, hold",cfg.turnTicks)
end

local function camera(export)
    local P,v,keys,step=session()
    -- A real vertical passage in Angkor. Use the same fire cycle each run.
    v.playerX,v.playerY=21,17
    step(18)
    keys.press("up")
    local last=P.display.viewY
    for n=1,cfg.turnTicks+20 do
        step()
        assert(v.health==4 and v.cameraY==v.au_I)
        local y=P.display.viewY
        assert(y>=0 and y<=v.mapHeight*cfg.tile-240 and math.abs(y-last)<=cfg.step)
        if n>cfg.turnTicks+4 then
            assert(v.bw_I==cfg.upViewTiles*cfg.tile,"Short view "..v.bw_I)
        end
        last=y
        if n==cfg.turnTicks+18 and export then capture(P,"up") end
    end
    keys.release("up")
    step(2)
    assert(v.playerY==12 and v.moveLeft==0 and v.bw_I==120)
    assert(v.cameraY>P.display.viewY and v.cameraY==v.au_I)
    local prev=P.display.previous
    v.a_Lc={}
    assert(motion.followY(P,v,prev)==v.cameraY)
    v.a_Lc=nil
    keys.press("down")
    step(cfg.turnTicks+12)
    keys.release("down")
    assert(v.playerY==15 and v.moveLeft==0 and P.display.viewY==v.cameraY)
    print("PASS upward view, camera isolation, return",cfg.upViewTiles)
end

return function(export)
    turns(export)
    camera(export)
end