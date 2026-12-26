local Engine=require("core.engine")
local boot=require("tests.integration.boot")
local Layout=require("graphics.layout")
local title=require("ui.widescreen")
local lg=love.graphics
return function(export,ru)
    local P,i,v,keys
    local function init(world,id,last)
        P=Engine.new(true)
        if ru then P.settings.language="ru" end
        i,v=P.i,P.game
        keys=boot(P,world,id,last)
    end
    local function press(key,n)
        if key then keys.press(key);keys.release(key) end
        local last=P.display.state
        for t=1,n or 12 do
            keys.tick()
            Engine.tick(P)
            if last~=P.display.state and not P.display.world then
                -- Also exercise the first draw after each transition.
                local out=lg.newCanvas(640,360)
                lg.push("all")
                lg.setCanvas(out)
                title.draw(P,640,360)
                lg.pop()
                out:release()
            end
            last=P.display.state
        end
    end
    local sample={options=true,main=true,help=true,about=true,scene=true,pause=true,results=true,mapAfter=true,
                  map1=true,map2=true,seal=true,store=true,ending9=true,credits=true}
    local views=0
    local function shot(name)
        local d=P.display
        local widths=d.world and {640} or {480,576,640,840}
        for _,w in ipairs(widths) do
            local out=lg.newCanvas(w,360)
            lg.push("all")
            lg.setCanvas(out)
            lg.clear(0,0,0,1)
            if d.world then
                lg.scale(w/lg.getWidth(),360/lg.getHeight())
                Layout.draw(P,1)
            else title.draw(P,w,360) end
            lg.pop()
            local pixels=out:newImageData()
            if not d.world then
                for _,x in ipairs({0,w-1}) do
                    local lit=0
                    for y=0,359,3 do
                        local r,g,b=pixels:getPixel(x,y)
                        if r+g+b>.06 then lit=lit+1 end
                    end
                    assert(lit>=110,"Side margin on "..name.." at "..w)
                end
            end
            if name=="scene" then
                assert(d.skipScene)
                local caption=d.caption:newImageData()
                for _,y in ipairs({7,300}) do
                    assert(select(4,caption:getPixel(120,y))==0,"Opaque scene bar")
                end
                caption:release()
            end
            if export and (w==640 or sample[name]) then
                pixels:encode("png",(ru and "ru/" or "ui/")..""..name..(w==640 and "" or w)..".png")
            end
            pixels:release()
            out:release()
            views=views+1
        end
        if export and sample[name] then
            local out=lg.newCanvas(1920,1080)
            lg.push("all")
            lg.setCanvas(out)
            if d.world then
                lg.scale(1920/lg.getWidth(),1080/lg.getHeight())
                Layout.draw(P,1)
            else title.draw(P,1920,1080) end
            lg.pop()
            out:newImageData():encode("png",(ru and "ru/" or "ui/")..""..name.."-1080.png")
            out:release()
        end
    end
    if export then love.filesystem.createDirectory(ru and "ru" or "ui") end
    init(nil,nil,1);shot("main")
    press("down");press("e");shot("options")
    press("down");shot("vib");press("escape")
    press("down");press("down");press("e");shot("help");press("escape")
    press("up");press("e");shot("exit")
    init(nil,nil,1)
    press("up");press("up");press("e");assert(P.about);shot("about")
    press("escape");assert(not P.about and i.mb_I(v)==4)
    init(nil,nil,1)
    i.i_AB[13]=1
    v.X_Z=1;i.U_Z=1;press(nil,2);shot("continue")
    press("e");assert(i.state==31);shot("overwrite")
    press("escape",23);assert(i.state==4)
    init(nil,nil,176);shot("loading")
    for id=0,8 do
        lg.push("all")
        i.mA_V_I(id)
        i.mcr_V(v)
        lg.pop()
        shot("tip"..id)
    end
    press(nil,139);keys.press("right");press(nil,47);keys.release("right");shot("scene")
    for t=1,5 do press("e",20);shot("scene"..t) end
    init(0,0);press("escape");shot("pause")
    press("down");press("e");shot("restart");press("e")
    press("down");press("down");press("e");shot("pauseOptions");press("escape")
    for _,row in ipairs({3,4,5,6}) do
        for t=1,row do press("down") end
        press("e");shot("pause"..row)
        if row==3 then press("escape") else press("e") end
        assert(i.state==2 and v.bo_I==1)
    end
    init(0,0);i.state=12;press(nil,2);shot("gameover")
    init();i.state=12;press(nil,2);shot("retry")
    init(0,0);i.mz_V(v);v.bs_I,v.br_I,i.state=0,12,35
    v.gems,v.bb_I=v.aY_I,v.ba_I
    i.resetClock(v)
    press(nil,12);shot("stage0")
    local phase=0
    for t=1,300 do
        press(nil,1)
        if v.aM_I>phase and i.tick>=8 then phase=v.aM_I;shot("stage"..phase) end
    end
    assert(phase==5 and i.state==17)
    shot("results");press("e",65);assert(i.state==15);shot("mapAfter")
    v.J_I,v.K_I=1,1
    press(nil,2);shot("unlock");press("e")
    init(0,0);i.state=20;i.resetClock(v);press(nil,2);shot("secret")
    init(0,0);i.mz_V(v);v.bs_I,v.br_I,i.state=0,12,35
    v.gems,v.bb_I,v.bc_I,v.bd_I=6,0,3,2
    i.resetClock(v);press(nil,213);shot("normal")
    for world=0,2 do
        init(world,0)
        press("escape")
        for t=1,4 do press("down") end
        press("e");press("down");press("e",56);shot("map"..world)
    end
    init(0,0);press("escape")
    for t=1,4 do press("down") end
    press("e");press("down");press("e",56)
    press("escape",40);assert(i.state==27);shot("seal")
    press("right");shot("locked");press("down");shot("locked2")
    press("right");shot("shop");press("e");shot("store")
    for t=1,3 do press("down");shot("store"..t) end
    press("e");assert(v.a_String==i.a_AString[89]);shot("purchase")
    i.i_AB[4],i.i_AB[5]=P.byte(200),0
    press("down");press("e");shot("purchased")
    assert(i.i_AB[4]==50 and i.i_AB[8]==5)
    press("e");press(nil,4);assert(v.d_I==-1);shot("owned")
    press("escape");shot("back")
    i.state=24
    v.cz_I,v.cA_I=i.i_AB[8],i.i_AB[9]
    press(nil,2);shot("tools")
    i.state=34;v.df_I=0
    press(nil,2);shot("mix")
    v.df_I=1;press(nil,2);shot("tips")
    v.df_I=0
    for id=0,114 do
        v.a_AI[0]=id
        press(nil,1)
        local out=lg.newCanvas(480,360)
        lg.push("all");lg.setCanvas(out)
        title.draw(P,480,360)
        lg.pop()
        out:release()
    end
    shot("mixLast")
    i.state=27;v.aw_Z=1;v.e_Z=1
    press(nil,2)
    i.b_AZ[0],i.b_AZ[1],i.b_AZ[2]=1,1,1
    v.s_I=2
    press(nil,22);shot("insert")
    local last=-1
    for t=1,1700 do
        press(nil,1)
        if i.state==29 and v.L_I~=last then
            last=v.L_I
            shot("ending"..last)
        end
        if i.state==22 then break end
    end
    assert(last==10 and i.state==22)
    press(nil,247);shot("credits")
    press("escape",18);assert(i.state==4);shot("afterCredits")
    -- Use a valid profile including all region offsets, on an in-memory store.
    init(0,0)
    local profile=P.pack(i.i_AB)
    init(nil,nil,1)
    i.i_AB=P.bytes(profile)
    v.cw_I=#profile
    i.i_AB[13]=1
    i.i_AB[6]=10
    i.i_AB[8]=4
    i.writeProfile(v)
    i.U_Z,v.X_Z=1,1
    press(nil,3);press("down");press("e",20)
    assert(i.state==27)
    shot("newWorld");press(nil,115);shot("openWorld")
    press("e",65);assert(i.state==15);shot("newMap")

    print("PASS UI views",views)

end
