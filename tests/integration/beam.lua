local engine=require("core.engine")
local boot=require("tests.integration.boot")
local motion=require("graphics.interpolation")
local lg=love.graphics
local function render(P,x,y)
    local v,i,t=P.game,P.i,P.display
    v.cameraX,v.cameraY=x,y
    lg.push("all")
    motion.begin(P)
    i.renderState(v,t)
    motion.finish(P)
    lg.pop()
end
return function()
    local p=engine.new(true)
    boot(p,2,5)
    local v,t=p.game,p.display
    v.playerX,v.playerY=22,9
    -- Let the real emitter at (19,10) activate near the recorded F8 position.
    for n=1,10 do
        v.cameraX,v.cameraY=432,84
        engine.tick(p)
    end

    render(p,432,84)
    local function check(x,y)
        local ox,oy=t.viewX,t.viewY
        render(p,x,y)
        for _,alpha in ipairs({0,.25,.5,.75,1}) do
            local viewX=ox+(t.viewX-ox)*alpha
            local viewY=oy+(t.viewY-oy)*alpha
            local canvas=motion.render(t,alpha)
            local left=math.floor((19*24+12-viewX)*t.scale)
            local top=math.floor((40+10*24+10-viewY)*t.scale)
            local data=canvas:newImageData(1,1,left,top,36*t.scale,3*t.scale)
            -- Sample all three stripes near both ends of the unobstructed section.
            for _,wx in ipairs({19*24+14,20*24+19}) do
                for row=10,12 do
                    local col=math.floor((wx-viewX+.5)*t.scale)
                    local line=math.floor((40+10*24+row-viewY+.5)*t.scale)
                    local r,g,b=data:getPixel(col-left,line-top)
                    local center=row==11
                    assert(math.abs(r*255-(center and 215 or 27))<1 and
                        math.abs(g*255-(center and 245 or 197))<1 and b>.99,
                        ("Beam detached at camera %g,%g alpha=%g x=%d stripe=%d RGB=%g/%g/%g")
                        :format(x,y,alpha,wx,row,r,g,b))
                end
            end
            data:release()
        end
    end
    check(432,90)
    check(432,84)
    check(438,90)
    check(432,84)
    check(438,84)
    check(432,84)
    check(432,84)
    print("PASS Tibet 6 beam, 35 frames, 210 pixel checks")
end
