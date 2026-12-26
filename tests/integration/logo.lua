local logo=require("ui.logo")
local lg=love.graphics

-- Draw on opposite backgrounds. Every pixel within the outline must stay
-- identical, including the pale gold that also appears in the original sky.
return function(P)
    local image=logo.load(P)
    local w,h=image:getDimensions()
    local canvas=lg.newCanvas(w,h)
    local function draw(value)
        lg.push("all")
        lg.setCanvas(canvas)
        lg.origin()
        lg.setShader()
        lg.setColor(1,1,1)
        lg.clear(value,value,value,1)
        logo.draw(image,w/2,h/2,1)
        lg.pop()
        return canvas:newImageData()
    end
    local dark,light=draw(0),draw(1)
    local solid,gold=0,0
    for y=0,h-1 do
        for x=0,w-1 do
            local r,g,b=dark:getPixel(x,y)
            local R,G,B=light:getPixel(x,y)
            if r==R and g==G and b==B then
                solid=solid+1
                if r==1 and math.abs(g*255-236)<.5 and math.abs(b*255-123)<.5 then
                    gold=gold+1
                end
            else
                assert(r+g+b==0 and R+G+B==3,"Partly transparent logo pixel")
            end
        end
    end
    assert(solid==19964 and gold==2692,("Logo mask: %d solid, %d gold"):format(solid,gold))
    dark:release()
    light:release()
    image:release()
    canvas:release()
    print("PASS logo on black and white",solid,gold)
end
