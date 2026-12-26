local Engine=require("core.engine")
local boot=require("tests.integration.boot")
local mouse=require("input.mouse")
local layout=require("graphics.layout")
local cursor=require("graphics.cursor")
local hit=require("ui.hit")
local display=require("graphics.display")
local store=require("save.settings")
local lg=love.graphics
return function(export)
    assert(store.decode(nil,"0").music==0 and store.decode(nil,"0").effects==0)
    assert(store.decode("distance=2").distance==8 and store.decode("distance=999").distance==20)
    assert(store.decode("effects=invalid").effects==100)
    for n=0,114 do assert(require("localization.ru")[n],"Missing label "..n) end
    local P=Engine.new(true)
    local i,v,s=P.i,P.game,P.settings
    local keys=boot(P,nil,nil,1)
    local p=mouse.new(P,keys)
    local w,h=640,360
    local function draw(name)
        local out=lg.newCanvas(w,h)
        lg.push("all");lg.setCanvas(out);lg.clear()
        hit.begin(P,w,h)
        layout.draw(P,1,w,h)
        cursor.draw(p,h)
        lg.pop()
        if name and export then out:newImageData():encode("png","ui/"..name..".png") end
        out:release()
    end
    local function advance(n)
        for t=1,n or 4 do p.tick();keys.tick();Engine.tick(P) end
        draw()
    end
    local function find(kind,id,detail)
        for _,z in ipairs(p.zones) do
            if z.kind==kind and z.id==id and (not detail or z.detail==detail) then return z end
        end
        error("No "..kind.." "..id.." state "..i.state.." menu "..v.bo_I)
    end
    local function click(kind,id,detail,ratio)
        local z=find(kind,id,detail)
        local x,y=z.x+z.w*(ratio or .5),z.y+z.h/2
        p.move(x,y);p.press(x,y,1);p.release(1)
        advance()
    end
    if export then love.filesystem.createDirectory("ui") end
    draw()
    click("menu",2)
    assert(v.bo_I==5)
    click("setting",3)
    assert(s.language=="ru")
    for _,width in ipairs({480,576,640,840}) do
        w=width;draw()
        local z=find("slider",1)
        p.press(z.x+2,z.y+1,1)
        p.move(z.x+z.w*.5,z.y)
        p.release(1)
        assert(s.music==50 and s.effects==100)
    end
    click("step",2,-1)
    assert(s.effects==95)
    local fx=P.h.ma_V_I(nil,2)
    local song=P.h.ma_V_I(nil,19)
    assert(math.abs(fx:getVolume()-.95)<.001 and math.abs(song:getVolume()-.5)<.001)
    click("slider",2,nil,.035)
    assert(fx:getVolume()==0 and song:getVolume()==.5)
    click("slider",2,nil,.75)
    click("step",6,-1);assert(s.distance==8)
    click("slider",6,nil,.99);assert(s.distance==20)
    p.wheel(-1);assert(s.distance==19)
    click("step",5,1);assert(s.resolution~="auto")
    display.apply(P)
    display.frame(P,function(a,b)
        assert(a==P.buffer:getWidth() and b==P.buffer:getHeight())
        hit.begin(P,a,b,w,h)
        layout.draw(P,1,a,b)
    end)
    local previous=s.resolution
    click("step",4,1);assert(not s.fullscreen)
    click("step",5,1);assert(s.resolution~="auto")
    click("step",4,-1);assert(s.resolution==previous)
    assert(store.encode(store.decode(P.savedSettings))==P.savedSettings)
    w,h=1920,1080;draw()
    click("slider",6,nil,.50)
    assert(s.distance==14)
    p.move(1425,785)
    draw("settings-1080")
    w,h=640,360;p.move(475,262);draw("settings")
    click("key","escape")
    assert(v.bo_I==0)
    click("menu",3);assert(i.state==33)
    click("key","escape");assert(i.state==4)
    click("menu",4);assert(P.about)
    click("key","escape");assert(not P.about)
    click("menu",5);assert(v.bo_I==7)
    for _,item in ipairs(P.display.menu.rows) do
        if item.label==101 then click("menu",item.index);break end
    end
    assert(i.state==4 and v.bo_I==0)
    P=Engine.new(true)
    i,v,s=P.i,P.game,P.settings
    s.language="ru"
    keys=boot(P,0,0)
    p=mouse.new(P,keys)
    keys.press("escape");keys.release("escape");advance(12)
    click("menu",2);assert(v.bo_I==5)
    click("step",6,1);assert(s.distance==9)
    click("key","escape");assert(v.bo_I==1)
    click("menu",4);assert(v.bo_I==7)
    for _,item in ipairs(P.display.menu.rows) do
        if item.label==100 then click("menu",item.index);break end
    end
    advance(65);assert(i.state==15)
    find("node",v.dX_I,v.dY_I)
    click("key","escape");advance(38)
    assert(i.state==27)
    -- Probe visible positions independently of the registered hit boxes.
    for _,width in ipairs({480,576,640,840,1920}) do
        w,h=width,width==1920 and 1080 or 360
        draw()
        local scale=math.min(w/335,h/258)
        local function at(dx,dy)
            return hit.find(p,w/2+dx*scale,h/2+dy*scale)
        end
        for _,pt in ipairs({{41,2},{34,2},{48,2},{41,-5},{41,9}}) do
            local gem=at(pt[1],pt[2])
            assert(gem and gem.kind=="seal" and gem.id==3,"Shop gem misses at "..w)
        end
        assert(not at(40,-17),"Empty space above the gem opens shop")
        for _,pt in ipairs({{-32,-30,0},{32,-30,1},{0,30,2}}) do
            local cell=at(pt[1],pt[2]-38)
            assert(cell and cell.id==pt[3])
        end
    end
    local function pressAt(x,y)
        p.press(x,y,1);p.release(1);advance()
    end
    pressAt(1126,469)
    assert(v.e_I~=3 and i.state==27)
    pressAt(1130,550)
    assert(v.e_I==3)
    draw("shop-hover")
    pressAt(1126,469)
    assert(v.e_I==3 and i.state==27,"Click above selected gem entered store")
    pressAt(1130,550)
    advance(14);assert(i.state==25)
    print("PASS seal gem and empty space",5)
    w,h=640,360;draw()
    click("store",2);assert(v.c_I==2)
    click("key","e");assert(v.a_String==i.a_AString[89])
    click("key","escape");assert(i.state==27)
    -- Follow a real unlocked route backwards after the result screen.
    P=Engine.new(true);i,v,s=P.i,P.game,P.settings
    keys=boot(P,0,0)
    p=mouse.new(P,keys)
    i.mz_V(v);v.bs_I,v.br_I,i.state=0,12,35
    v.gems,v.bb_I=v.aY_I,v.ba_I
    i.resetClock(v);advance(312)
    click("key","e");advance(70)
    assert(i.state==15)
    local dest
    for _,z in ipairs(p.zones) do
        if z.kind=="node" and (z.id~=v.dX_I or z.detail~=v.dY_I) then dest=z;break end
    end
    assert(dest,"Missing unlocked route")
    click("node",dest.id,dest.detail);advance(65)
    assert(v.dX_I==dest.id and v.dY_I==dest.detail)
    print("PASS settings, mouse, menu, map, store, volume, display and migration")
end
