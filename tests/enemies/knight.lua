local engine=require("core.engine")
local boot=require("tests.integration.boot")
local layout=require("graphics.layout")
local cfg=require("core.config")
local lg=love.graphics

local function capture(p,name)
    for _,width in ipairs(p.viewWidth==840 and {2560} or {960,1920}) do
        local height=width==2560 and 720 or width*9/16
        local c=lg.newCanvas(width,height)
        lg.push("all")
        lg.setCanvas(c)
        lg.clear()
        layout.draw(p,1,width,height)
        lg.pop()
        local data=c:newImageData()
        data:encode("png","arena-"..name.."-"..width..".png")
        data:release()
        c:release()
    end
end

local function checkWall(t,v)
    local im=require("graphics.interpolation").render(t,1)
    local x=11*cfg.tile-t.viewX
    local y=40+11*cfg.tile-t.viewY+v.bk_I
    local s=t.scale
    local strip=im:newImageData(1,1,x*s,y*s,48*s,24*s)
    for u=1,22 do
        for w=1,22 do
            local r,g,b=strip:getPixel(u*s,w*s)
            local R,G,B=strip:getPixel((u+24)*s,w*s)
            assert(r==R and g==G and b==B,"Visible spider or gap in knight wall")
        end
    end
    strip:release()
end

local function fight(export)
    local p=engine.new(true)
    local k=boot(p,1,9)
    local v,i,t=p.game,p.i,p.display
    local function step(n,key)
        if key then k.press(key); k.release(key) end
        for j=1,n do k.tick(); engine.tick(p) end
    end
    local function move(dir,target)
        k.press(dir)
        for n=1,120 do
            step(1)
            local x=dir=="right" or dir=="left"
            if (x and v.playerX or v.playerY)==target then break end
        end
        k.release(dir)
    end
    move("right",9)
    step(105)
    for n=1,5 do step(55,"e") end
    step(55)
    move("right",15)
    step(50)
    move("right",20)
    step(35)
    move("up",18)
    step(7)
    move("left",19)
    step(20)
    move("up",17)
    move("left",17)
    step(12)
    assert(v.playerX==17 and v.playerY==17 and v.bossHits>0,"Knight upper row")
    local function checkFrame()
        local height=p.viewHeight or 240
        local top=t.viewY-v.bk_I
        assert(23*cfg.tile-top<=height*(1-52/448),"Knight behind lower HUD")
        assert(v.playerY*cfg.tile-top>=height*57/320,"Hero behind boss health")
        assert(i.tiles[11][11]==19,"Knight trigger modified")
        assert(v.cameraY==v.au_I,"Simulation camera changed")
    end
    local shook=false
    for n=1,155 do
        step(1)
        if n==1 and export then capture(p,"top") end
        checkFrame()
        if v.bk_I>0 and not shook then
            shook=true
            checkWall(t,v)
            if export then capture(p,"shake") end
        end
    end
    assert(shook,"Missing knight shake")
    print("PASS knight camera, shake and wall",v.playerX,v.playerY,v.bossHits)
end

return function(export)
    if not export then return fight(false) end
    for _,height in ipairs({720,360}) do
        assert(love.window.updateMode(1280,height,{fullscreen=false,resizable=true}))
        fight(true)
    end
end
