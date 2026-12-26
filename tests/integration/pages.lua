local Engine=require("core.engine")
local Controls=require("input.desktop")
local title=require("ui.widescreen")
local lg=love.graphics
local M={}

function M.edges(P)
    for _,width in ipairs({480,576,640,840}) do
        local out=lg.newCanvas(width,360)
        lg.push("all")
        lg.setCanvas(out)
        lg.clear(0,0,0,1)
        title.draw(P,width,360)
        lg.pop()
        local data=out:newImageData()
        for _,x in ipairs({0,width-1}) do
            local lit=0
            for y=0,359 do
                local r,g,b=data:getPixel(x,y)
                if r+g+b>.06 then lit=lit+1 end
            end
            assert(lit>330,"Empty margin in state "..P.display.state.." at width "..width)
        end
        data:release()
        out:release()
    end
end

function M.menu(P,stop)
    local i,v=P.i,P.game
    local keys=Controls.new(P)
    local function press(key)
        keys.press(key);keys.release(key)
        for t=1,12 do keys.tick();Engine.tick(P) end
    end
    assert(P.display.state==4 and v.bo_I==0 and v.cX_I==6)
    assert(v.W_Z==0 and i.mb_I(v)==0)
    M.edges(P)
    for _,action in ipairs({2,3,4,5,0}) do
        press("down")
        assert(i.mb_I(v)==action)
    end
    press("down");press("e")
    assert(v.bo_I==5 and P.h.a_Z==1)
    M.edges(P)
    if stop=="options" then return end
    press("left");assert(P.settings.music==95 and P.settings.effects==100)
    press("right");assert(P.settings.music==100)
    press("escape");press("down");press("down");press("e")
    assert(i.state==33)
    M.edges(P)
    if stop=="help" then return end
    press("escape")
    assert(i.state==4)
    i.i_AB=P.array(0,1000)
    i.i_AB[13]=1
    v.X_Z=1
    i.ma_V_I(v,0)
    Engine.tick(P)
    assert(v.W_Z==1)
    for _,action in ipairs({1,2,3,4,5,0}) do
        press("down")
        assert(i.mb_I(v)==action)
    end
    press("up");press("e")
    assert(v.bo_I==7 and v.aM_I==5)
    M.edges(P)
    print("PASS menu, options, help, confirmation and Continue visibility")
end

function M.pause(P,keys)
    local function press(key)
        keys.press(key);keys.release(key)
        for t=1,12 do keys.tick();Engine.tick(P) end
    end
    local frame=P.display.world
    press("escape")
    for t=1,3 do press("down") end
    press("e")
    assert(P.i.state==33)
    press("escape")
    assert(P.i.state==2 and P.display.world==frame and frame~=nil)
    print("PASS pause after help")
end

return M
