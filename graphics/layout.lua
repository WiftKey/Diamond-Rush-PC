local lg=love.graphics
local motion=require("graphics.interpolation")
local title=require("ui.widescreen")
local S=require("ui.skin")
local menu=require("ui.desktop_menu")
local bars=require("ui.hud_bar")
local Layout={}
local shader
local function part(im,x,y,w,h,dx,dy,s)
    local q=lg.newQuad(x,y,w,h,im:getDimensions())
    lg.draw(im,q,math.floor(dx),math.floor(dy),0,s,s)
end
function Layout.load(P)
    title.load(P)
    shader=lg.newShader("graphics/shaders/pixel.glsl")
end

-- Slide the two complete labels in screen space, independently of camera width.
local function levelTitle(t,alpha,w,h,z)
    if not t.titleTicks then return end
    local remaining=t.titleTicks+(t.state==2 and 0 or 1-alpha)
    local travel=0
    if remaining>50 then travel=math.min(1,(remaining-50)/10)
    elseif remaining<20 then travel=(20-remaining)/20 end
    local dx=travel*(w/2+120*z)
    local y=(h-320*z)/2
    lg.draw(t.worldTitle,w/2-dx,y,0,z,z,120,0)
    lg.draw(t.stageTitle,w/2+dx,y,0,z,z,120,0)
end

local function play(P,alpha,w,h)
    local t=P.display
    local im=motion.render(t,alpha)
    local height=P.viewHeight
    local arena=P.game.i_B==5
    local s=arena and h/height or math.max(w/P.viewWidth,h/height)
    local ox=(w-P.viewWidth*s)/2
    if w<h then
        ox=math.min(0,math.max(w-P.viewWidth*s,w/2-(P.game.bv_I+12)*s))
    end
    local oy=(h-height*s)/2
    if oy<0 then
        oy=math.min(0,math.max(h-height*s,h/2-(P.game.bw_I+12)*s))
    end
    lg.setShader(shader)
    shader:send("textureSizePx",{im:getWidth(),im:getHeight()})
    -- On ultrawide displays the entire castle can be narrower than the
    -- window. Extend the outer masonry without cropping the arena vertically.
    if arena and ox>0 then
        local tile=24*t.scale
        local edge=lg.newQuad(im:getWidth()-tile,40*t.scale,tile,height*t.scale,im:getDimensions())
        local z=s/t.scale
        for offset=0,ox,tile*z do
            lg.draw(im,edge,ox-offset,0,0,-z,z)
            lg.draw(im,edge,w-ox+offset,0,0,z,z)
        end
    end
    lg.draw(im,ox,oy-40*s,0,s/t.scale)
    lg.setShader()
    lg.setBlendMode("alpha","premultiplied")
    if t.heatBorder then
        local edge=math.max(1,math.floor(h/480+.5))
        S.rect(0,0,w,edge,unpack(t.heatBorder))
        S.rect(0,h-edge,w,edge,unpack(t.heatBorder))
        S.rect(0,edge,edge,h-2*edge,unpack(t.heatBorder))
        S.rect(w-edge,edge,edge,h-2*edge,unpack(t.heatBorder))
    end
    if t.hasHud and not P.hideHud then
        bars.draw(t,P.game,w,h)
        local z=math.min(w/240,h/320)
        part(t.hud,0,40,240,228,(w-240*z)/2,(h-240*z)/2,z)
    end
    levelTitle(t,alpha,w,h,math.min(w/240,h/320))
    if t.sceneColor then S.rect(0,0,w,h,unpack(t.sceneColor)) end
    if t.skipScene then
        if t.state~=2 then require("ui.hit").add(P,"key","e",0,0,w,h) end
        local z=math.min(w/248,h/269)
        lg.draw(t.caption,w/2,h/2,0,z,z,120,160)
        local W,H=S.begin(w,h,318,252)
        lg.setBlendMode("alpha")
        S.rect(W-136,H-28,130,22,.02,.055,.091,.9)
        S.action(P,"ESC",53,W-131,H-17,122)
        S.finish()
    else
        local z=math.min(w/240,h/320)
        lg.draw(t.caption,(w-240*z)/2,(h-320*z)/2,0,z)
    end
    if t.state==2 then
        if P.pointer then P.pointer.zones={} end
        lg.setBlendMode("alpha")
        S.rect(0,0,w,h,0,0,0,.57)
        menu.list(P,w,h,true)
    end
    lg.setBlendMode("alpha")
end

function Layout.draw(P,alpha,w,h)
    if not w then w,h=lg.getDimensions() end
    lg.setColor(1,1,1)
    if P.display.world then return play(P,alpha,w,h) end
    title.draw(P,w,h)
end
return Layout
