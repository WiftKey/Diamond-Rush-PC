local engine=require("core.engine")
local boot=require("tests.integration.boot")
local layout=require("graphics.layout")
local mouse=require("input.mouse")
local hit=require("ui.hit")
local map=require("input.keymap")
local store=require("save.settings")
local lg=love.graphics
return function(export)
    local P=engine.new(true)
    local input=boot(P,nil,nil,1)
    local p=mouse.new(P,input)
    local s=P.settings
    s.language="ru"
    local w,h=640,360
    local frames=0
    if export then love.filesystem.createDirectory("controls") end
    local function draw(name)
        local out=lg.newCanvas(w,h)
        lg.push("all");lg.setCanvas(out);lg.clear()
        hit.begin(P,w,h)
        layout.draw(P,1,w,h)
        lg.pop()
        if export and name then
            local data=out:newImageData()
            data:encode("png","controls/"..name..".png")
            data:release()
        end
        frames=frames+1
        out:release()
    end
    local function advance(n)
        for t=1,n or 3 do p.tick();input.tick();engine.tick(P) end
        draw()
    end
    local function press(key,n)
        p.reset()
        input.press(key);input.release(key);advance(n)
    end
    local function click(kind,id,col)
        for _,z in ipairs(p.zones) do
            if z.kind==kind and z.id==id and (not col or col==z.detail) then
                local x,y=z.x+z.w/2,z.y+z.h/2
                p.press(x,y,1);p.release(1);advance()
                return
            end
        end
        error("Missing "..kind.." "..id)
    end
    assert(map.encode(s.keys)==map.encode(store.decode("language=en").keys))
    assert(map.encode(store.decode("bindings=w w").keys)==map.encode(s.keys))
    assert(#map.rows==9 and not map.valid("f2"))
    local old=map.defaults()
    old[1][1]="i"
    old[9][1]="f6"
    table.insert(old,9,{"f2"})
    local migrated=store.decode("bindings="..map.encode(old)).keys
    assert(#migrated==9 and migrated[1][1]=="i" and migrated[9][1]=="f6")
    old[9],old[10]={"f6"},{"f2"}
    assert(map.decode(map.encode(old))[9][1]=="f11")
    assert(not map.resolve(P,"f2") and not input.press("f2"))
    draw()
    click("menu",2)
    draw("settings")
    click("controls",7)
    assert(P.rebind and not P.rebind.mode)
    for _,lang in ipairs({"ru","en"}) do
        s.language=lang
        for _,width in ipairs({480,576,640,840,1920}) do
            w,h=width,width==1920 and 1080 or 360
            draw(lang..w)
        end
    end
    w,h,s.language=640,360,"ru"
    draw()
    click("bind",5,1);draw("capture")
    press("escape");assert(s.keys[5][1]=="e" and not P.rebind.mode)
    press("return");press("w")
    assert(P.rebind.mode=="swap")
    draw("swap");click("cancel",2)
    assert(s.keys[1][1]=="w")
    press("return");press("w");click("yes",1)
    assert(s.keys[5][1]=="w" and s.keys[1][1]=="e")
    click("bind",5,1);press("q")
    click("bind",1,1);press("i")
    click("bind",6,2);press("delete")
    assert(s.keys[6][2]==nil)
    click("bind",6,2);press("f1")
    assert(P.rebind.warning=="busy" and not P.hideHud)
    press("escape")
    click("bind",9,1);press("f6")
    assert(store.decode("bindings=bad "..map.encode(s.keys)).keys[9][1]=="f11")
    click("bind",9,1);press("f2")
    assert(P.rebind.warning=="reserved" and not P.changeDisplay and s.keys[9][1]=="f6")
    press("escape")
    click("bind",8,1);press("f11")
    assert(not P.changeDisplay and not P.hideHud)
    click("bind",7,1);press("lctrl")
    click("bind",5,2);press("backspace")
    assert(map.encode(s.keys)==map.encode(store.decode(P.savedSettings).keys))
    draw("changed")
    for _,lang in ipairs({"ru","en"}) do
        s.language=lang
        for _,id in ipairs({1,5,8,9}) do
            click("bind",id,2);draw()
            press("escape")
        end
        click("bind",10);draw()
        p.press(1,1,2);advance()
        assert(not P.rebind.mode and s.keys[5][1]=="q")
    end
    s.language="ru"
    press("escape")
    assert(not P.rebind and s.selected==7)
    click("key","escape")
    click("menu",3);draw("help")
    assert(P.i.state==33)
    click("key","escape");assert(P.i.state==4)
    press("f11");assert(P.hideHud)
    assert(map.resolve(P,"f6")=="screen" and not map.resolve(P,"f2"))
    press("down",12);press("q",12)
    assert(P.game.bo_I==5)
    press("up");press("up");press("return")
    assert(P.rebind)
    click("bind",10);draw("reset");press("escape")
    assert(s.keys[5][1]=="q")
    click("bind",10);press("return")
    assert(map.encode(s.keys)==map.encode(map.defaults()))
    click("bind",11)
    assert(not P.rebind and P.game.bo_I==5)

    -- Only pass input codes to an isolated session. No level update required.
    P.i.state=1
    s.keys[1][1]="i";s.keys[5][1]="q"
    input.reset()
    input.press("w");input.press("e");input.tick()
    assert(P.i.keyMask==0)
    input.press("i");input.press("q");input.tick()
    assert(P.i.keyMask==17)
    input.release("i");input.release("q");input.tick()
    assert(P.i.keyMask==0)
    input.press("a",true);input.press("a");input.tick()
    assert(P.i.keyMask==20)
    input.release("a",true);input.tick()
    assert(P.i.keyMask==4)
    input.reset()

    P=engine.new(true)
    input=boot(P,0,0);p=mouse.new(P,input)
    press("escape",12);click("menu",2);click("controls",7)
    assert(P.i.state==2 and P.rebind)
    click("bind",5,1);press("q");press("escape");press("escape")
    assert(P.i.state==2 and P.game.bo_I==1 and P.settings.keys[5][1]=="q")
    press("down",1);press("down",1)
    assert(P.game.bq_I==2)
    press("up",1);press("return",10)
    assert(P.game.bo_I==7)
    press("down",2);press("escape",4)
    assert(P.game.bo_I==1 and P.i.state==2)
    p.press(5,5,2);advance(5)
    assert(P.i.state==1)
    input.press("q");input.tick()
    assert(bit.band(P.i.keyMask,16)~=0)
    print("PASS controls, rebind, conflicts, reset, persist, input and pause",frames)
end