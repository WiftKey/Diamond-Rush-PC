local engine=require("core.engine")
local boot=require("tests.integration.boot")
local layout=require("graphics.layout")
local lg=love.graphics

-- Check the actual opaque pixels on both sides of the old caption boundary.
local function check(image,pixels,cx,top,z)
    local src=image:newImageData()
    local tested,outside=0,0
    local w,h=pixels:getDimensions()
    for y=0,src:getHeight()-1 do
        for x=0,src:getWidth()-1 do
            local r,g,b,a=src:getPixel(x,y)
            local sx=math.floor(cx+(x-120+.5)*z)
            local sy=math.floor(top+(y+.5)*z)
            if a==1 and sx>=0 and sx<w and sy>=0 and sy<h then
                local u,v,t=pixels:getPixel(sx,sy)
                assert(math.abs(u-r)+math.abs(v-g)+math.abs(t-b)<.02,"Damaged title pixel")
                tested=tested+1
                if math.abs(sx-w/2)>120*z then outside=outside+1 end
            end
        end
    end
    src:release()
    assert(tested>300,"Missing title")
    return outside
end

local function frame(P,lang,alpha,w,h,travel,export)
    local out=lg.newCanvas(w,h)
    lg.push("all")
    lg.setCanvas(out)
    lg.clear()
    layout.draw(P,alpha,w,h)
    lg.pop()
    local pixels=out:newImageData()
    local z=h/320
    local d=(w/2+120*z)*travel
    local a=check(P.display.worldTitle,pixels,w/2-d,0,z)
    local b=check(P.display.stageTitle,pixels,w/2+d,0,z)
    if d>0 and w>=1.7*h then assert(a>300 and b>300) end
    if export then
        pixels:encode("png","title-"..lang.."-"..w.."-"..P.display.titleTicks..".png")
    end
    pixels:release()
    out:release()
end

return function(export)
    for _,lang in ipairs({"ru","en"}) do
        local P=engine.new(true)
        P.settings.language=lang
        local k=boot(P,0,2,176)
        local count=0
        for t=1,160 do
            k.tick()
            engine.tick(P)
            local n=P.display.titleTicks
            if n==55 or n==35 or n==10 then
                for _,size in ipairs({{800,600},{1280,720},{1680,720}}) do
                    frame(P,lang,1,size[1],size[2],n==35 and 0 or .5,export)
                end
                count=count+1
            elseif n==9 then
                frame(P,lang,.5,1280,720,.525,export)
                count=count+1
            elseif n==nil and count==4 then break end
        end
        assert(count==4 and not P.display.titleTicks,"Title transition incomplete")
        print("PASS title entry, centre, exit and interpolation",lang,10)
    end
end
