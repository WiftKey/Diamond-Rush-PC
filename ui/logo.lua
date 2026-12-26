-- The original title and sun rays share the same gold palette. Only the
-- area reachable from outside the closed white outline belongs to the sky.
local M={}
local width,height=240,136

local function isolate(pixels)
    local outside,queue={},{}
    local function visit(x,y)
        if x<0 or y<0 or x>=width or y>=height then return end
        local id=y*width+x
        if outside[id] then return end
        local r,g,b=pixels:getPixel(x,y)
        if r==1 and g==1 and b==1 then return end
        outside[id]=true
        queue[#queue+1]=id
    end
    visit(0,0)
    local head=1
    while head<=#queue do
        local id=queue[head]
        head=head+1
        local x,y=id%width,math.floor(id/width)
        visit(x-1,y)
        visit(x+1,y)
        visit(x,y-1)
        visit(x,y+1)
    end
    pixels:mapPixel(function(x,y,r,g,b,a)
        if outside[y*width+x] then return 0,0,0,0 end
        -- Three keyed pixels inside the outline interrupt the gold bevel.
        if a==0 then return 1,236/255,123/255,1 end
        return r,g,b,1
    end)
end

function M.load(P)
    local bytes=P.i.ma_AB_String_I("/spl.f",0)
    local file=love.filesystem.newFileData(P.pack(bytes),"title.png")
    local splash=love.image.newImageData(file)
    file:release()
    local pixels=love.image.newImageData(width,height)
    pixels:paste(splash,0,0,0,60,width,height)
    splash:release()
    isolate(pixels)
    local image=love.graphics.newImage(pixels)
    pixels:release()
    image:setFilter("nearest","nearest")
    return image
end

function M.draw(image,cx,cy,scale)
    love.graphics.draw(image,cx,cy,0,scale,scale,width/2,height/2)
end

return M
