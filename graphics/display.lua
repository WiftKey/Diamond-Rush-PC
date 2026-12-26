-- Desktop fullscreen keeps the monitor mode. Render at a chosen native-aspect
-- resolution and present the entire frame. Windowed choices resize the client.
local M={}
local lg=love.graphics
local function desktop()
    local _,_,flags=love.window.getMode()
    return love.window.getDesktopDimensions(flags.display)
end
function M.choices(full,w,h)
    if not w then w,h=desktop() end
    local result={"auto"}
    local function add(x,y)
        if x>=480 and y>=360 and x<=w and y<=h and (x<w or y<h) then
            local value=x.."x"..y
            for _,r in ipairs(result) do if r==value then return end end
            result[#result+1]=value
        end
    end
    for _,y in ipairs({4320,2880,2160,1800,1600,1440,1200,1080,900,800,768,720,600,540,480,450,360}) do
        if full then add(math.floor(w*y/h+.5),y)
        elseif y<=h-60 then
            local x=({[768]=1366,[800]=1280,[600]=800,[480]=640,[1200]=1920})[y] or math.floor(16*y/9+.5)
            if x<w then add(x,y) end
        end
    end
    return result
end
function M.size(s)
    if s.resolution=="auto" then
        local w,h=desktop()
        if s.fullscreen then return w,h end
        local f=math.min(1,(w-32)/1280,(h-70)/720)
        return math.max(480,math.floor(1280*f)),math.max(360,math.floor(720*f))
    end
    local a,b=s.resolution:match("^(%d+)x(%d+)$")
    if not a then return desktop() end
    return tonumber(a),tonumber(b)
end
function M.label(s)
    local w,h=M.size(s)
    if not s.fullscreen and not love.window.getFullscreen() then w,h=lg.getDimensions() end
    return w.."x"..h
end
-- Changing the window can discard Canvas pixels, even though the objects
-- are still valid. Repaint cached UI on demand. Retain the small layers that
-- have no draw pass while paused or waiting for the next simulation tick.
local function keepLayers(P)
    local t=P.display
    t.parts,t.partCount=nil,0
    local saved={}
    local function keep(tex)
        if tex and tex:typeOf("Canvas") and not saved[tex] then
            saved[tex]=tex:newImageData()
        end
    end
    keep(t.target.tex)
    if t.world or t.pausedWorld then
        keep(t.hud)
        keep(t.caption)
        keep(P.i.d_Image and P.i.d_Image.tex)
    end
    if t.rain then keep(t.rain.target.tex) end
    if P.i.g_Image then keep(P.i.g_Image.tex) end
    return saved
end

local function restoreLayers(saved)
    lg.push("all")
    lg.origin()
    lg.setShader()
    lg.setScissor()
    lg.setColor(1,1,1,1)
    lg.setBlendMode("replace","premultiplied")
    for tex,pixels in pairs(saved) do
        local image=lg.newImage(pixels)
        lg.setCanvas(tex)
        lg.draw(image)
        lg.setCanvas()
        image:release()
        pixels:release()
    end
    lg.pop()
end

function M.apply(P)
    local s=P.settings
    local valid=false
    for _,v in ipairs(M.choices(s.fullscreen)) do if s.resolution==v then valid=true end end
    if not valid then s.resolution="auto" end
    P.buffer=nil
    if P.testing and not P.testWindow then return end
    if P.pointer then P.pointer.zones={} end
    if s.fullscreen and love.window.getFullscreen() then return end
    local w,h=M.size(s)
    local saved=keepLayers(P)
    local ok
    if s.fullscreen then
        ok=love.window.setFullscreen(true,"desktop")
    else
        ok=love.window.updateMode(w,h,{fullscreen=false,centered=true,resizable=true})
    end
    restoreLayers(saved)
    if not ok then
        local retry=s.fullscreen
        s.fullscreen=love.window.getFullscreen()
        s.resolution="auto"
        if retry and not s.fullscreen then return M.apply(P) end
    end
end
function M.frame(P,draw)
    local s=P.settings
    local W,H=lg.getDimensions()
    if not s.fullscreen or s.resolution=="auto" then return draw(W,H) end
    local w,h=M.size(s)
    if not P.buffer then
        P.buffer=lg.newCanvas(w,h)
        P.buffer:setFilter("nearest","nearest")
    end
    lg.push("all")
    lg.setCanvas(P.buffer)
    lg.clear(.02,.05,.07)
    draw(w,h)
    lg.pop()
    lg.setColor(1,1,1)
    lg.draw(P.buffer,0,0,0,W/w,H/h)
end
return M