local lg=love.graphics
local bars=require("ui.hud_bar")
local layout=require("graphics.layout")
local boot=require("tests.integration.boot")
local engine=require("core.engine")

local function render(P,w,h,whole)
    local target=lg.newCanvas(w,h)
    lg.push("all")
    lg.setCanvas(target)
    lg.clear(0,0,0,0)
    if whole then layout.draw(P,1,w,h)
    else bars.draw(P.display,P.game,w,h) end
    lg.pop()
    local data=target:newImageData()
    target:release()
    return data
end

local function check(P,w,h)
    local pixels=render(P,w,h)
    local left,width,u=bars.geometry(w,h)
    assert(math.abs(width-.48*w)<=1 and left*2+width==w)
    local top,bottom=math.floor(22*u+.5),h-math.floor(26*u+.5)
    local function alpha(x,y) return select(4,pixels:getPixel(x,y)) end
    for _,y in ipairs({top,bottom}) do
        assert(alpha(left-1,y)==0 and alpha(w-left,y)==0)
        for x=left,w-left-1 do
            assert(alpha(x,y)==1,"Gap in HUD at "..x.." / "..y)
        end
    end
    -- Neither phone border may obscure the map along the exposed steel.
    for x=left,w-left-1 do
        assert(alpha(x,top-math.floor(19*u))==0,"Black strip above top bar")
        assert(alpha(x,bottom-math.ceil(23*u))==0 or
            (P.game.n_Z~=0 and math.abs(x-left-58*u)<27*u),"Black strip above bottom bar")
    end
    pixels:release()
end

return function(export)
    local P=engine.new(true)
    local keys=boot(P,0,0)
    local v=P.game
    local function tick() keys.tick();engine.tick(P);assert(P.display.hasHud) end
    v.n_Z=0
    tick()
    check(P,800,600)
    v.n_Z=1
    tick()
    for _,size in ipairs({{800,600},{1024,768},{1280,720},{1366,768},{1920,1080},{2560,1080}}) do
        local w,h=unpack(size)
        check(P,w,h)
        if export then
            local data=render(P,w,h,true)
            data:encode("png","hud-"..w..".png")
            data:release()
        end
    end
    keys.press("f1");keys.release("f1")
    assert(P.hideHud)
    local hidden=render(P,1280,720,true)
    keys.press("f1");keys.release("f1")
    assert(not P.hideHud)
    local visible=render(P,1280,720,true)
    for _,y in ipairs({30,684}) do
        local changed=0
        for x=0,1279 do
            local r,g,b=visible:getPixel(x,y)
            local R,G,B=hidden:getPixel(x,y)
            if r~=R or g~=G or b~=B then
                assert(x>=333 and x<947,"HUD extends beyond rail")
                changed=changed+1
            end
        end
        assert(changed>550,"F1 did not toggle a complete rail")
    end
    hidden:release()
    visible:release()
    P.i.i_AB[8]=8
    v.health,v.gems,v.gemsLeft,v.bb_I,v.lives=8,104,215,12,99
    v.goldKeys,v.silverKeys=2,1
    tick()
    local data=render(P,1280,720)
    local function green(x1,x2)
        local lit=0
        for y=666,694 do for x=x1,x2 do
            local r,g,b=data:getPixel(x,y)
            if g>.75 and r<.5 and b<.5 then lit=lit+1 end
        end end
        return lit
    end
    assert(green(576,650)>300,"Health bar clipped")
    assert(green(745,818)>100 and green(877,904)>25,"Gem digits clipped")
    data:release()
    if export then
        local shot=render(P,1280,720,true)
        shot:encode("png","hud-upgrades.png")
        shot:release()
    end
    print("PASS HUD width, seams, transparent borders, health and counters")
end
