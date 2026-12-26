local engine=require("core.engine")
local boot=require("tests.integration.boot")
local motion=require("graphics.interpolation")
local layout=require("graphics.layout")
local lg=love.graphics
local function render(P,name,w,h)
    local i,v=P.i,P.game
    lg.push("all")
    motion.begin(P)
    i.renderState(v,P.display)
    motion.finish(P)
    lg.pop()
    local out=lg.newCanvas(w,h)
    lg.push("all");lg.setCanvas(out);lg.clear()
    layout.draw(P,1,w,h)
    lg.pop()
    local data=out:newImageData()
    out:release()
    if name then data:encode("png","fluids/"..name..".png") end
    return data
end
local function fire(export)
    local P=engine.new(true)
    boot(P,0,5)
    local v,i=P.game,P.i
    assert(v.i_B==1)
    v.playerX,v.playerY=15,34
    v.cameraX,v.cameraY=246,694
    v.aa_I=v.mapHeight*24-v.cameraY-174
    P.g.ma_V_I(i.a_ALg[2],2)
    P.g.ma_V_I(i.a_ALg[1],0)
    local ok=true
    for _,size in ipairs({{960,540},{1434,822},{640,480},{840,360}}) do
        local w,h=unpack(size)
        local frame=render(P,export and w==960 and "fire",w,h)
        local x=math.floor(w/2+(239-P.viewWidth/2)*math.max(w/P.viewWidth,h/240))
        local count=0
        for y=math.floor(h*.16),math.floor(h*.6) do
            local r,g,b=frame:getPixel(x,y)
            if r>.98 and g<.7 and b<.01 then count=count+1 end
        end
        local r,g,b=frame:getPixel(w-1,math.floor(h*.5))
        print("fire",w,h,count,r,g,b)
        ok=ok and count<h*.1 and r>.98 and g<.7 and b<.01
        frame:release()
    end
    P.g.ma_V_I(i.a_ALg[2],0)
    render(P,nil,960,540):release()
    assert(not P.display.heatBorder,"Fire warning persisted after lava stopped")
    return ok
end
local function water(export)
    local P=engine.new(true)
    boot(P,1,11)
    local v,i=P.game,P.i
    assert(v.j_Z==1)
    v.cameraY=208
    v.playerY=13
    local ok=true
    for _,x in ipairs({18,17,16,15,14,13,12,16,18}) do
        v.playerX=x
        v.cameraX=x*24-120
        local frame=render(P,export and "water"..x,960,540)
        local left=P.display.viewX
        local center=math.floor(480+(19*24+12-left-P.viewWidth/2)*math.max(960/P.viewWidth,540/240))
        local blue=0
        for row=245,276 do for col=center-12,center+12 do
            local r,g,b=frame:getPixel(col,row)
            if b>r+.35 and b>g+.18 then blue=blue+1 end
        end end
        print("water",x,left,center,blue)
        ok=ok and blue>210
        frame:release()
    end
    -- A transient layer sampled outside the old draw range is read-only.
    local x,y=i.readFluid(1,31,6)==1 and 2 or 1,5
    local old,dirty=i.water[x][y],i.dirty[x][y]
    local value=bit.bor(1,bit.lshift(6,3))
    i.water[x][y]=value
    assert(i.ma_I_I_I_I_B(v,x,y,value,0,true)==12)
    assert(i.water[x][y]==value and i.dirty[x][y]==dirty)
    assert(i.ma_I_I_I_I_B(v,x,y,value,0,false)==12 and i.water[x][y]==0)
    i.water[x][y],i.dirty[x][y]=old,dirty
    return ok
end
return function(export)
    if export then love.filesystem.createDirectory("fluids") end
    local w,h,flags=love.window.getMode()
    local change=w*9~=h*16
    if change then assert(love.window.updateMode(960,540,{fullscreen=false})) end
    local hot,wet=fire(export),water(export)
    if change then assert(love.window.updateMode(w,h,flags)) end
    assert(hot,"Fire border through viewport")
    assert(wet,"Missing water")
    print("PASS lava border and water",4,9)
end