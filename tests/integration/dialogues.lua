local Engine=require("core.engine")
local lg=love.graphics
return function(export,ru,longKeys)
    if export then love.filesystem.createDirectory(ru and "ru" or "ui") end
    local P=Engine.new(true)
    if ru then P.settings.language="ru" end
    if longKeys then P.settings.keys[5][1],P.settings.keys[6][1]="backspace","pagedown" end
    local c,i=P.c,P.i
    local source=i.ma_AB_String_I("/demo.f",0)
    local index=2
    local scenes=i.ma_I_AB_I(source,0)
    local count,panels,overflow=0,0,0
    local target=P.getGraphics(P.blank(240,320))
    local function draw(scene,data,pos,id)
        local kind=data[pos]
        if kind~=2 and kind~=27 then return end
        local hint=kind==27
        local rows=hint and 2 or data[pos+8]
        local offset=pos+(hint and 6 or 9)
        if not hint then c.ma_V_AB_I_S(data,pos+4,7) end
        count=count+1
        local y=hint and 211 or i.ma_I_AB_I(data,pos+6)
        local first=0
        repeat
            lg.setCanvas(target.target.tex)
            lg.setScissor()
            lg.clear(0,0,0,0)
            P.setClip(target,0,0,240,320)
            data[offset]=first
            c.ma_V_Graphics_AB_I(scene,target,data,pos)
            panels=panels+1
            local raw=P.pack(data,pos+(hint and 8 or 11),i.ma_I_AB_I(data,pos+2))
            if ru then
                local pages=require("localization.story")[raw:match("^%s*(.-)%s*$")]
                assert(pages and pages[1+math.floor(first/rows)],"Missing translation "..raw)
            end
            for line=first,math.min(first+rows,scene.h_I)-1 do
                local start=line==0 and 1 or scene.a_AS[line-1]+2
                local text=raw:sub(start,scene.a_AS[line])
                P.a.ma_V_String(i.a_ALa[41],text)
                if P.a.c_I>(hint and 196 or 222) then
                    overflow=overflow+1
                    print("overflow",id,P.a.c_I,text)
                end
            end
            if export then
                lg.setCanvas()
                target.target.tex:newImageData():encode("png",(ru and "ru/" or "ui/").."dialog"..panels..".png")
            end
            assert(rows>0 and y>=28 and y+rows*16<300,"dialogue outside view "..id.." at "..y)
            first=first+rows
        until first>=scene.h_I
    end
    lg.push("all")
    for n=1,scenes do
        local id=i.ma_I_AB_I(source,index)
        local scene=P.newc()
        c.init_Li(scene,P.game)
        c.ma_V_I(scene,id)
        local seq=scene.a_AAB
        for k=0,seq.n-1 do
            local data=seq[k]
            if data[0]==0 then
                local pos=2+data[1]*4
                for j=0,data[1]-1 do
                    draw(scene,data,pos,id)
                    pos=pos+i.mb_I_AB_I(data,2+j*4)
                end
            else draw(scene,data,0,id) end
        end
        index=index+8+i.mb_I_AB_I(source,index+4)
    end
    lg.pop()
    assert(scenes==26 and count==39 and panels==47 and overflow==0)
    print("PASS dialogue resources, messages, pages",scenes,count,panels)
end
