local engine=require("core.engine")
local boot=require("tests.integration.boot")
local layout=require("graphics.layout")
local hit=require("ui.hit")
local mouse=require("input.mouse")
local lg=love.graphics

return function(export)
    local P=engine.new(true)
    local keys=boot(P,nil,nil,1)
    local pointer=mouse.new(P,keys)
    local opened=0
    P.testOpenURL=function(url)
        assert(url=="https://github.com/WiftKey/Diamond-Rush-PC")
        opened=opened+1
        return opened~=2
    end
    local function step(n)
        for t=1,n or 4 do keys.tick();engine.tick(P) end
    end
    local function draw(w,h,name)
        local out=lg.newCanvas(w,h)
        lg.push("all");lg.setCanvas(out);lg.clear()
        hit.begin(P,w,h)
        layout.draw(P,1,w,h)
        lg.pop()
        if export and name then
            local data=out:newImageData()
            data:encode("png","about-"..name..".png")
            data:release()
        end
        out:release()
    end
    local function zone(kind,id)
        for _,z in ipairs(pointer.zones) do
            if z.kind==kind and z.id==id then return z end
        end
        error("Missing "..kind.." "..id)
    end
    local function click(z,dx)
        pointer.press(z.x+z.w*dx,z.y+z.h*.5,1)
        pointer.release(1)
        step()
    end
    P.settings.language="ru"
    draw(640,360,"main")
    click(zone("menu",4),.5)
    assert(P.about and opened==0)
    draw(640,360,"ru")
    local button=zone("key","e")
    pointer.move(button.x+button.w*.1,button.y+button.h/2)
    draw(640,360,"hover")
    assert(opened==0)
    click(button,.1) -- GitHub icon
    assert(opened==1 and not P.about.failed)
    click(button,.98) -- far edge
    assert(opened==2 and P.about.failed)
    draw(640,360,"failure")
    click(zone("key","escape"),.5)
    assert(not P.about and P.i.mb_I(P.game)==4)
    P.settings.language="en"
    keys.press("return");step(15)
    assert(P.about and opened==2,"Opening About must not open the browser")
    keys.release("return");step()
    pointer.reset()
    draw(640,360,"en")
    keys.press("return");step(15);keys.release("return");step()
    assert(opened==3 and not P.about.failed)
    keys.tap("escape");step()
    assert(not P.about and P.i.state==4)
    P.i.i_AB[13]=1
    P.game.X_Z=1;P.i.U_Z=1;step()
    draw(640,360,"continue")
    click(zone("menu",4),.5)
    assert(P.about and opened==3)
    draw(640,360)
    pointer.press(0,0,2);step()
    assert(not P.about and opened==3)
    print("PASS About, mouse, keyboard, held Enter, profile URL and failed launch")
end
