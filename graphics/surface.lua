local lg=love.graphics
local ffi=require("ffi")
local data=require("core.data")
local M={}
local function texture(tex)
    tex:setFilter("nearest","nearest")
    return {tex=tex,w=tex:getWidth(),h=tex:getHeight()}
end
function M.blank(w,h)
    local t=texture(lg.newCanvas(w,h))
    lg.push("all")
    lg.setCanvas(t.tex)
    lg.setScissor()
    lg.clear(1,1,1,1)
    lg.pop()
    return t
end
function M.getGraphics(t)
    return {target=t,tx=0,ty=0,x=0,y=0,w=t.w,h=t.h,c={0,0,0}}
end
function M.getWidth(t) return t.w end
function M.getHeight(t) return t.h end
function M.picture(name)
    return texture(lg.newImage("assets/original/"..data.toString(name):gsub("^/","")))
end
function M.png(a,x,n)
    return texture(lg.newImage(love.filesystem.newFileData(data.pack(a,x,n),"asset.png")))
end
function M.createRGBImage(pixels,w,h,alpha)
    local buf=love.image.newImageData(w,h)
    local ptr=ffi.cast("uint32_t*",buf:getFFIPointer())
    for k=0,w*h-1 do
        local v=pixels[k]
        local a=alpha==0 and 255 or bit.rshift(v,24)
        ptr[k]=bit.bor(bit.rshift(bit.bswap(v),8),bit.lshift(a,24))
    end
    return texture(lg.newImage(buf))
end
function M.setColor(t,r,g,b)
    if g then t.c={r/255,g/255,b/255}
    else t.c={bit.band(bit.rshift(r,16),255)/255,bit.band(bit.rshift(r,8),255)/255,bit.band(r,255)/255} end
end
function M.translate(t,x,y) t.tx,t.ty=t.tx+x,t.ty+y end
function M.setClip(t,x,y,w,h)
    x,y=x+t.tx,y+t.ty
    local x1,y1=math.max(0,x),math.max(0,y)
    t.x,t.y=x1,y1
    t.w,t.h=math.max(0,math.min(t.sceneWidth or t.target.w,x+w)-x1),math.max(0,math.min(t.sceneHeight or t.target.h,y+h)-y1)
end
function M.clipRect(t,x,y,w,h)
    local l,r=t.x-t.tx,t.y-t.ty
    local u,v=math.max(l,x),math.max(r,y)
    M.setClip(t,u,v,math.min(l+t.w,x+w)-u,math.min(r+t.h,y+h)-v)
end
function M.getClipX(t) return t.x-t.tx end
function M.getClipY(t) return t.y-t.ty end
function M.getClipWidth(t) return t.w end
function M.getClipHeight(t) return t.h end

local function anchor(x,y,w,h,a)
    if bit.band(a,1)~=0 then x=x-math.floor(w/2) elseif bit.band(a,8)~=0 then x=x-w end
    if bit.band(a,2)~=0 then y=y-math.floor(h/2) elseif bit.band(a,32)~=0 then y=y-h end
    return x,y
end
local pose={{0,1,1},{0,1,-1},{0,-1,1},{0,-1,-1},{1,1,-1},{1,1,1},{-1,1,1},{1,-1,1}}
local function blit(x,y,im,q,tr,w,h)
    local p=pose[tr+1]
    local u,v=w/2,h/2
    if tr>=4 then x,y=x+v,y+u else x,y=x+u,y+v end
    if q then lg.draw(im.tex,q,x,y,p[1]*math.pi/2,p[2],p[3],u,v)
    else lg.draw(im.tex,x,y,p[1]*math.pi/2,p[2],p[3],u,v) end
end
function M.paint(cmd,scale,alpha)
    local x,y=cmd.x,cmd.y
    if cmd.dx then x,y=x+cmd.dx*(1-alpha),y+cmd.dy*(1-alpha) end
    lg.setScissor(cmd.l*scale,cmd.t*scale,cmd.w*scale,cmd.h*scale)
    lg.setColor(cmd.color)
    cmd.fn(x,y,unpack(cmd,1,cmd.n))
end
-- Store the segment relative to its first point so paint moves both ends.
local function worldLine(x,y,dx,dy)
    lg.line(x+.5,y+.5,x+dx+.5,y+dy+.5)
end
local white={1,1,1}
local function send(t,x,y,fn,...)
    if t.w<=0 or t.h<=0 then return end
    local cmd={x=x+t.tx,y=y+t.ty,l=t.x,t=t.y,w=t.w,h=t.h,
        color=fn==blit and white or t.c,fn=fn,n=select("#",...),...}
    if t.queue then
        cmd.phase=t.phase
        if fn==worldLine then cmd.camera=true end
        t.queue[#t.queue+1]=cmd
        if fn==blit then cmd.hero=t.hero;cmd.world=t.phase=="world" end
    else
        if lg.getCanvas()~=t.target.tex then lg.setCanvas(t.target.tex) end
        M.paint(cmd,1,1)
    end
end
function M.drawRegion(t,im,u,v,w,h,tr,x,y,a)
    if not im or w<=0 or h<=0 then return end
    local q
    if u~=0 or v~=0 or w~=im.w or h~=im.h then q=lg.newQuad(u,v,w,h,im.w,im.h) end
    x,y=anchor(x,y,tr<4 and w or h,tr<4 and h or w,a)
    send(t,x,y,blit,im,q,tr,w,h)
end
function M.drawImage(t,im,x,y,a)
    if im then M.drawRegion(t,im,0,0,im.w,im.h,0,x,y,a) end
end
local function rect(x,y,w,h,r,s) lg.rectangle("fill",x,y,w,h,r,s) end
local function outline(x,y,w,h,r,s) lg.rectangle("line",x+.5,y+.5,w,h,r,s) end
local function line(x,y,x2,y2) lg.line(x+.5,y+.5,x2+.5,y2+.5) end
function M.fillRect(t,x,y,w,h,r,s)
    if w>0 and h>0 then send(t,x,y,rect,w,h,(r or 0)/2,(s or 0)/2) end
end
function M.drawRect(t,x,y,w,h,r,s)
    if w>=0 and h>=0 then send(t,x,y,outline,w,h,(r or 0)/2,(s or 0)/2) end
end
function M.drawLine(t,x,y,x2,y2) send(t,x,y,line,x2+t.tx,y2+t.ty) end
function M.drawWorldLine(t,x,y,x2,y2) send(t,x,y,worldLine,x2-x,y2-y) end
M.fillRoundRect=M.fillRect
M.drawRoundRect=M.drawRect
return M
