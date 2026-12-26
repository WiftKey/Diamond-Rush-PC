local engine=require("core.engine")
local boot=require("tests.integration.boot")
local mouse=require("input.mouse")
local display=require("graphics.display")
local layout=require("graphics.layout")
local hit=require("ui.hit")
local lg=love.graphics
local M={}

local function session(pause)
    local P=engine.new(true)
    local keys
    if pause then keys=boot(P,0,0) else keys=boot(P,nil,nil,1) end
    local p=mouse.new(P,keys)
    local function step(scan)
        if scan then keys.press(scan);keys.release(scan) end
        for n=1,10 do keys.tick();engine.tick(P) end
    end
    if pause then step("escape");step("down") end
    step("down");step("return")
    assert(P.game.bo_I==5)
    P.settings.music,P.settings.effects=17,9
    return P,p,keys,step
end

local function draw(P,w,h,scale,name)
    local out=lg.newCanvas(w,h)
    lg.push("all")
    lg.setCanvas(out)
    lg.clear()
    hit.begin(P,w,h,w*scale,h*scale)
    layout.draw(P,1,w,h)
    if name=="esc-corner" then require("graphics.cursor").draw(P.pointer,h) end
    lg.pop()
    local image=out:newImageData()
    if name then image:encode("png","display/"..name..".png") end
    local data=image:getString()
    image:release();out:release()
    return data
end

-- Ignore the animated background and the rows whose values must change.
local function fixedPixels(data)
    local rows={}
    for y=22,339 do
        if y<163 or y>=238 then
            local offset=y*640*4
            rows[#rows+1]=data:sub(offset+60*4+1,offset+580*4)
        end
    end
    return table.concat(rows)
end

local function back(p)
    local found
    for _,z in ipairs(p.zones) do
        if z.kind=="key" and z.id=="escape" then
            assert(not found,"Duplicate Esc hit zones")
            found=z
        end
    end
    return assert(found,"Missing Esc hit zone")
end

function M.hover()
    love.filesystem.createDirectory("display")
    local P,p,keys,step=session(false)
    local tested=0
    for _,lang in ipairs({"ru","en"}) do
        P.settings.language=lang
        for _,w in ipairs({480,576,640,840}) do
            local factor=w==640 and 3 or 1
            draw(P,w,360,factor)
            local z=back(p)
            local function at(u,v)
                return z.x+math.floor((z.w-1)*u),z.y+math.floor((z.h-1)*v)
            end
            p.move(at(.5,.5))
            local function buttonPixels()
                local pixels=draw(P,w,360,factor)
                local rows={}
                for y=z.y/factor,(z.y+z.h)/factor-1 do
                    local first=(w*y+z.x/factor)*4
                    rows[#rows+1]=pixels:sub(first+1,first+4*z.w/factor)
                end
                return table.concat(rows)
            end
            local center=buttonPixels()
            for _,u in ipairs({0,.5,1}) do for _,v in ipairs({0,.5,1}) do
                local x,y=at(u,v)
                P.settings.selected=1
                p.move(x,y)
                assert(P.settings.selected==8)
                assert(buttonPixels()==center,"Partial highlight at "..u.."/"..v)
                tested=tested+1
            end end
            assert(not hit.inside(z,z.x-1,z.y+1))
            local x,y=at(w==480 and 0 or 1,lang=="ru" and 0 or 1)
            p.press(x,y,1);p.release(1);step()
            assert(P.game.bo_I==0)
            step("down");step("return");assert(P.game.bo_I==5)
        end
    end
    P.settings.language="ru"
    draw(P,1920,1080,1)
    local corner=back(p)
    P.settings.selected=1
    p.move(corner.x,corner.y)
    assert(P.settings.selected==8)
    draw(P,1920,1080,1,"esc-corner")
    print("PASS Esc hover positions",tested)
end

function M.switch()
    love.filesystem.createDirectory("display")
    for _,pause in ipairs({false,true}) do
        local P,p,keys,step=session(pause)
        local s=P.settings
        P.testWindow=true
        s.alternate="800x600"
        local function sample(lang,name)
            s.language=lang
            local pixels=draw(P,640,360,1,name)
            -- Ignore mode and resolution. Title, icons, labels, prompts and
            -- bottom buttons are identical regardless of window mode.
            return fixedPixels(pixels)
        end
        local before={ru=sample("ru"),en=sample("en")}
        local function layers()
            local t=P.display
            local data={}
            for _,tex in ipairs({t.target.tex,t.hud,t.caption}) do
                local image=tex:newImageData()
                data[#data+1]=image:getString()
                image:release()
            end
            return table.concat(data)
        end
        local original=layers()
        for n=1,8 do
            if n<=4 then
                keys.press("f11");keys.release("f11")
            else
                local arrow
                for _,z in ipairs(p.zones) do
                    if z.kind=="step" and z.id==4 then arrow=z end
                end
                assert(arrow)
                p.press(arrow.x+arrow.w/2,arrow.y+arrow.h/2,1)
                p.release(1)
                p.reset()
                s.selected=1
            end
            assert(P.changeDisplay)
            P.changeDisplay=false
            display.apply(P)
            love.event.pump()
            assert(original==layers(),"Lost a retained layer")
            local w,h=lg.getDimensions()
            assert(s.fullscreen==love.window.getFullscreen())
            if not s.fullscreen then
                assert(display.label(s)==w.."x"..h)
                s.resolution=n<3 and "1280x720" or "800x600"
            end
            for _,lang in ipairs({"en","ru"}) do
                local name=(pause and "pause-" or "menu-")..lang..n
                local current=sample(lang,name)
                assert(before[lang]==current,"Lost UI pixels on "..name)
            end
        end
        if not pause then
            local w,h=lg.getDimensions()
            draw(P,w,h,1,"settings-after")
        end
        print("PASS mode changes",pause and "paused" or "menu",8)
    end
end
return M