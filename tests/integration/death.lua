local boot=require("tests.integration.boot")
local engine=require("core.engine")
local layout=require("graphics.layout")
local lg=love.graphics
local function frame(P,w,h,name)
    local target=lg.newCanvas(w,h)
    lg.push("all")
    lg.setCanvas(target)
    lg.clear()
    layout.draw(P,.5,w,h)
    lg.pop()
    local image=target:newImageData()
    target:release()
    if name then image:encode("png","death/"..name..".png") end
    return image
end
local function check(export,world,id,x,y)
    local P=engine.new(true)
    local keys=boot(P,world,id)
    local i,v=P.i,P.game
    -- Start in contact with an existing enemy, then let the game handle the hit,
    -- closing animation and checkpoint. Never paint a mask in this fixture.
    assert(i.tiles[x][y]==19)
    if world==1 then assert(v.gemsLeft==70) end
    v.playerX,v.playerY=x,y
    i.setHealth(v,1)
    local lives=v.lives
    local closed=false
    local function shot(name)
        if export and world==1 then frame(P,1920,1080,name):release() end
    end
    for t=1,130 do
        keys.tick()
        engine.tick(P)
        if t==1 then assert(v.health==0 and v.co_I==x and v.cp_I==y) end
        if v.bl_I>0 then
            local bars=0
            for _,cmd in ipairs(P.display.world) do
                if cmd[1]==P.viewWidth and cmd[2]==v.bl_I then
                    assert(cmd.l==0 and cmd.w==P.viewWidth,"Death effect clipped to "..cmd.w.."/"..P.viewWidth)
                    bars=bars+1
                end
            end
            assert(bars==2)
            if v.bl_I==96 then shot("closing") end
            if v.bl_I>=160 and not closed then
                closed=true
                shot("closed")
                local image=frame(P,640,360)
                for _,sx in ipairs({2,636}) do
                    for sy=60,300,12 do
                        local r,g,b=image:getPixel(sx,sy)
                        assert(r+g+b<.01,"Uncovered terrain at "..sx.."/"..sy)
                    end
                end
                image:release()
            end
        end
        if v.lives<lives then
            assert(closed and v.lives==lives-1 and v.health==i.i_AB[8] and v.bl_I==0)
            shot("respawn")
            print("PASS death and respawn",world,id,t,P.viewWidth)
            return
        end
    end
    error("No respawn")
end
return function(export)
    if export then love.filesystem.createDirectory("death") end
    -- The spider on the Bavaria stage with a 70-gem target.
    check(export,1,7,15,14)
    check(export,2,12,27,11)
    check(export,0,0,16,17)
end