local surface=require("graphics.surface")
local cfg=require("core.config")
local lg=love.graphics
local M={}

-- The original world camera remains the reference for triggers and cutscenes.
-- The wider projection only exists during the map drawing pass.
function M.project(w,h,mapWidth,cameraX,height)
    local width=math.min(math.max(240,math.ceil((height or 240)*w/h)),mapWidth*24)
    local x=math.max(0,math.min(mapWidth*24-width,math.floor(cameraX+120-width/2)))
    return width,x
end

-- Only the rendered view looks farther up. Keep the simulation camera for
-- hazards, scripts and checkpoints. Return to it naturally on the way down.
function M.followY(P,v,prev)
    local y=v.cameraY
    -- In the knight room the hero can climb to row 13 while the knight
    -- attacks on rows 21-22. Keep both in view, even during screen shake.
    if v.i_B==5 then
        local arenaTop=v.mapHeight*cfg.tile-P.viewHeight
        if v.bossState~=15 then return arenaTop end
        -- Follow the hero up to the silver diamond after the gate opens.
        return math.min(arenaTop,y)
    end
    if not prev or v.a_Lc or v.C_Z~=0 or v.cl_I~=0 or P.i.ak_Z~=0 or v.an_I>0
        or v.v_Z~=0 or v.bd_I~=prev.deaths then return y end
    local dir=bit.band(v.playerFlags,4096)==0 and v.k_B or 0
    local movingUp=dir==1 and v.moveLeft>0 and bit.band(v.playerFlags,2048)==0
    if not movingUp and prev.y>=prev.logicalY then return y end
    local top=v.playerY*cfg.tile+v.moveLeft*P.i.g_AB[dir+8]
    local target=math.min(y,top-cfg.upViewTiles*cfg.tile)
    local limit=2*cfg.step
    local nextY=math.max(prev.y-limit,math.min(prev.y+limit,target))
    return math.max(0,math.min(y,nextY))
end

-- The original anaconda reads both sprites' screen Y on the next tick.
-- Project them together, then restore their simulation-camera coordinates.
-- This also preserves the last pose when a sprite is skipped during a blink.
local function shiftArena(hero,boss,dy)
    if hero then hero.b_I=hero.b_I+dy end
    if boss then boss.b_I=boss.b_I+dy end
end

local function canvas(w,h)
    local im=lg.newCanvas(w,h)
    im:setFilter("nearest","nearest")
    return im
end

function M.install(P)
    local t=P.display
    P.viewWidth,P.viewHeight,P.columns,P.rows=240,240,12,12
    local draw=P.g.ma_V_Graphics
    P.g.ma_V_Graphics=function(actor,target)
        local heroes=P.i.a_ALg
        if heroes and (actor==heroes[0] or actor==heroes[3]) then target.hero=true end
        draw(actor,target)
        target.hero=nil
    end
    local hud=P.i.mah_V
    P.i.mah_V=function(v)
        local old=t.phase
        t.phase="hud"
        v.m_Z=1
        hud(v)
        t.phase=old
    end
    local scene=P.i.drawWorld
    P.i.drawWorld=function(v)
        -- Pausing retains the last complete game frame under the original menu.
        if P.i.state==2 then return end
        local x,y=v.cameraX,v.cameraY
        local w,h=lg.getDimensions()
        local height=v.i_B==5 and 15*cfg.tile or 240
        local width,visualX=M.project(w,h,v.mapWidth,x,height)
        if not t.high or width~=P.viewWidth or height~=P.viewHeight then
            P.viewWidth,P.viewHeight=width,height
            P.columns=math.ceil(width/24)+2
            P.rows=height/cfg.tile+2
            t.scale=math.min(cfg.pixelScale,math.floor(lg.getSystemLimits().texturesize/width))
            t.high=canvas(width*t.scale,(height+80)*t.scale)
            t.previous=nil
        end
        if P.i.cC_I~=(P.columns-1)*24 or P.i.cD_I~=height+cfg.tile then P.i.mV_V() end
        -- Changes to off-centre tiles can occur outside the old dirty rectangle.
        P.i.cE_I=-1
        t.sceneWidth,t.sceneHeight,t.phase,t.viewX=width,height+80,"world",visualX
        t.viewY=M.followY(P,v,t.previous)
        v.cameraX,v.cameraY=visualX,t.viewY
        if v.i_B==4 and y~=t.viewY then
            local hero,boss=P.i.a_ALg[0],P.i.a_ALg[5]
            local dy=y-t.viewY
            shiftArena(hero,boss,dy)
            scene(v)
            shiftArena(hero,boss,-dy)
        else
            scene(v)
        end
        v.cameraX=x
        if t.viewY~=y then v.cameraY=y end
        t.sceneWidth,t.sceneHeight,t.phase=nil,nil,"caption"
    end
    t.hud=canvas(240,320)
    t.caption=canvas(240,320)
end

local function clear(target)
    lg.setCanvas(target)
    lg.setScissor()
    lg.clear(0,0,0,0)
end

function M.begin(P)
    local t=P.display
    local state=P.i.state
    if state==1 then
        t.titleTicks=nil
        t.skipScene,t.sceneColor,t.heatBorder=nil,nil,nil
        t.pausedWorld=nil
        t.queue={}
    elseif state==2 then
        t.world=t.world or t.pausedWorld
        if t.state~=2 or P.i.U_Z==1 then clear(t.target.tex) end
    else
        if state==33 and t.state==2 then t.pausedWorld=t.world
        elseif state~=33 then t.pausedWorld=nil end
        t.queue,t.previous,t.world=nil,nil,nil
    end
    if state~=29 then t.rain=nil end
    t.state=state
end

local function delta(dx,dy)
    if math.abs(dx)<=12 and math.abs(dy)<=12 then return dx,dy end
    return 0,0
end

function M.finish(P)
    local t,p=P.display,P.game
    if t.state~=1 then return end
    local prev=t.previous
    local frame={x=t.viewX,y=t.viewY,logicalY=p.cameraY,deaths=p.bd_I,
        hx=p.bv_I,hy=p.bw_I,images={}}
    local dx,dy,hx,hy=0,0,0,0
    if prev then
        dx,dy=delta(frame.x-prev.x,frame.y-prev.y)
        hx,hy=delta(prev.hx-frame.hx,prev.hy-frame.hy)
    end
    clear(t.hud)
    clear(t.caption)
    if t.titleTicks then
        t.worldTitle=t.worldTitle or canvas(240,128)
        t.stageTitle=t.stageTitle or canvas(240,128)
        clear(t.worldTitle)
        clear(t.stageTitle)
    end
    t.world={}
    t.hasHud=false
    for _,cmd in ipairs(t.queue) do
        if cmd.phase=="world" then
            t.world[#t.world+1]=cmd
            if cmd.hero then
                cmd.dx,cmd.dy=hx,hy
            elseif cmd.camera then
                cmd.dx,cmd.dy=dx,dy
            elseif cmd.world then
                cmd.dx,cmd.dy=dx,dy
                local image=cmd[1]
                local old=prev and prev.images[image]
                if old then
                    local best=82
                    for _,obj in ipairs(old) do
                        local x,y=obj.x-cmd.x,obj.y-cmd.y
                        local dist=(x-dx)^2+(y-dy)^2
                        if dist<best then best=dist;cmd.dx,cmd.dy=x,y end
                    end
                end
                local list=frame.images[image] or {}
                list[#list+1]=cmd
                frame.images[image]=list
            end
        else
            if cmd.phase=="stageTitle" or cmd.phase=="worldTitle" then
                lg.setCanvas(t[cmd.phase])
            elseif cmd.phase=="hud" then
                t.hasHud=true
                lg.setCanvas(t.hud)
            else
                lg.setCanvas(t.caption)
            end
            surface.paint(cmd,1,1)
        end
    end
    t.previous=frame
    t.queue=nil
end

function M.render(t,alpha)
    if not t.world then return t.target.tex end
    if t.state==2 then alpha=1 end
    lg.push("all")
    lg.setCanvas(t.high)
    lg.origin()
    lg.scale(t.scale)
    lg.setScissor()
    lg.clear(0,0,0,1)
    lg.setLineStyle("rough")
    for _,cmd in ipairs(t.world) do surface.paint(cmd,t.scale,alpha) end
    lg.pop()
    return t.high
end
return M
