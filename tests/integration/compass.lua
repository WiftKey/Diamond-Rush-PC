local boot=require("tests.integration.boot")
local Engine=require("core.engine")
local layout=require("graphics.layout")
local lg=love.graphics

-- Start the fixture at the real chest in the introductory level.
return function(P)
    local keys=boot(P)
    local v,i=P.game,P.i
    local function step(n,key)
        if key then keys.press(key);keys.release(key) end
        for t=1,n do keys.tick();Engine.tick(P) end
    end
    assert(v.n_Z==0 and i.tiles[28][6]==42 and i.layer[28][6]==14)
    v.playerX,v.playerY,v.cellX,v.cellY=28,6,28,6
    step(8)
    step(47,"e")
    assert(v.n_Z==1 and i.tiles[28][6]==-1)
    step(70)
    step(18,"escape")
    assert(i.state==1 and P.display.hasHud)
    local w,h=1280,720
    local left,_,u=require("ui.hud_bar").geometry(w,h)
    local dialX=math.floor(left+32*u+.5)
    local dialY=math.floor(h-52*u+.5)
    local function screenshot()
        local out=lg.newCanvas(w,h)
        lg.push("all")
        lg.setCanvas(out)
        layout.draw(P,1,w,h)
        lg.pop()
        local data=out:newImageData()
        out:release()
        return data
    end
    -- Compare every opaque pixel against the original rotating needle and dial.
    local function check(pixels)
        local src=P.display.hud:newImageData()
        local function sample(x,y)
            local sx=dialX+math.floor((x+.5)*u)
            local sy=dialY+math.floor((y-268+.5)*u)
            local r,g,b,a=src:getPixel(x,y)
            local R,G,B=pixels:getPixel(sx,sy)
            if a==1 then
                assert(math.abs(r-R)+math.abs(g-G)+math.abs(b-B)<.03,"HUD pixel missing")
            end
            return a
        end
        local count=0
        for y=268,319 do for x=0,51 do count=count+sample(x,y) end end
        assert(count>1500)
        src:release()
        pixels:release()
    end
    check(screenshot())
    for direction=0,15 do
        v.ac_I=direction
        step(1)
        if v.ac_I~=direction then v.ac_I=direction;step(1) end
        assert(v.ac_I==direction)
        check(screenshot())
    end
    print("PASS compass chest, dial and 16 needle frames")
end
