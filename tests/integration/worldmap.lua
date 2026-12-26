local boot=require("tests.integration.boot")
local Engine=require("core.engine")
local function checkCounter(P,export)
    local lg,skin=love.graphics,require("ui.skin")
    local draw=require("ui.widescreen").draw
    local data=P.i.i_AB
    local lang,total,lo,hi=P.settings.language,data[0],data[6],data[7]
    local text=skin.text
    local left,right
    -- Check the scaled texture bounds returned by the real font renderer.
    skin.text=function(p,key,x,y,z,limit,align)
        local width=text(p,key,x,y,z,limit,align)
        if key==114 and align=="left" then left=x+width end
        if type(key)=="string" and key:match("^%d+/99$") and align=="right" then
            right=x-width
        end
        return width
    end
    local function run()
        local n=0
        for _,size in ipairs({{480,360},{960,540},{1920,1080},{840,360},{720,900}}) do
            local w,h=unpack(size)
            local out=lg.newCanvas(w,h)
            for _,language in ipairs({"ru","en"}) do
                P.settings.language=language
                for _,red in ipairs({0,9,10,15,17,19,23,99}) do
                    data[0],data[6],data[7]=99,red,0
                    left,right=nil,nil
                    lg.push("all")
                    lg.setCanvas(out)
                    lg.clear()
                    draw(P,w,h)
                    lg.pop()
                    assert(left and right,"Missing red diamond label or counter")
                    assert(right-left>=5,("Counter gap %.2f at %dx%d %s %d/99"):format(
                        right-left,w,h,language,red))
                    if export and red==23 then
                        local pic=out:newImageData()
                        pic:encode("png","counter-"..language.."-"..w..".png")
                        pic:release()
                    end
                    n=n+1
                end
            end
            out:release()
        end
        print("PASS red diamond counter, RU/EN",n)
    end
    local ok,err=xpcall(run,debug.traceback)
    skin.text=text
    P.settings.language,data[0],data[6],data[7]=lang,total,lo,hi
    assert(ok,err)
end

return function(export)
    local P=Engine.new(true)
    local keys=boot(P,0,0)
    local sequence={[3]="escape",[14]="down",[23]="down",[32]="down",[41]="down",
                    [52]="e",[70]="down",[85]="e",[145]="e"}
    for t=1,240 do
        if sequence[t] then keys.press(sequence[t]);keys.release(sequence[t]) end
        keys.tick()
        Engine.tick(P)
        if t==77 then assert(P.i.state==2 and P.game.bo_I==7) end
        if t==134 then
            assert(P.i.state==15)
            require("tests.integration.pages").edges(P)
        end
    end
    assert(P.i.state==1 and P.game.levelId==0)
    local function press(key,n)
        keys.press(key);keys.release(key)
        for t=1,n or 12 do keys.tick();Engine.tick(P) end
    end
    for t=1,64 do keys.tick();Engine.tick(P) end
    press("escape")
    for j=1,4 do press("down") end
    press("e");press("down");press("e",50)
    assert(P.i.state==15)
    checkCounter(P,export)
    press("escape",38)
    assert(P.i.state==27)
    require("tests.integration.pages").edges(P)
    print("PASS map and seal edges")
end
