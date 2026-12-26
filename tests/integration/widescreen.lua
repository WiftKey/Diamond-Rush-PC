local motion=require("graphics.interpolation")
local boot=require("tests.integration.boot")
local Engine=require("core.engine")
local layout=require("graphics.layout")
local controls=require("input.desktop")
local lg=love.graphics
return function()
    for _,aspect in ipairs({{1920,1080,427},{1280,800,384},{1024,768,320},{2560,1080,569}}) do
        local w,h,width=unpack(aspect)
        local span,left=motion.project(w,h,60,0)
        local _,center=motion.project(w,h,60,480)
        local _,right=motion.project(w,h,60,1200)
        assert(span==width and left==0 and right+span==1440)
        assert(math.abs(center+span/2-600)<=1)
    end
    local P=Engine.new(true)
    boot(P,0,0)
    local w,h=lg.getDimensions()
    local span=motion.project(w,h,P.game.mapWidth,P.game.cameraX)
    assert(P.viewWidth==span and P.i.cC_I>=span+24)
    assert(P.display.high:getWidth()==span*P.display.scale)
    local keys=controls.new(P)
    keys.press("f1")
    assert(P.hideHud)
    local output=lg.newCanvas(w,h)
    lg.push("all")
    lg.setCanvas(output)
    lg.clear(1,0,1,1)
    layout.draw(P,.5)
    lg.pop()
    local pixels=output:newImageData()
    for _,x in ipairs({0,w-1}) do
        local colors={}
        for y=0,h-1,4 do
            local r,g,b=pixels:getPixel(x,y)
            colors[r+g*256+b*65536]=true
        end
        local count=0
        for _ in pairs(colors) do count=count+1 end
        assert(count>5,"Missing terrain at viewport edge")
    end
    keys.press("f1")
    assert(not P.hideHud)
    print("PASS viewport",w,h,span,P.columns)
end