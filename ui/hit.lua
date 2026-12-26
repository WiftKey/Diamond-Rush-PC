local M={}
function M.begin(P,w,h,screenW,screenH)
    local p=P.pointer
    if not p then return end
    p.zones={}
    p.sx,p.sy=(screenW or w)/w,(screenH or h)/h
    p.state=P.display.state
    p.about=P.about
    p.menu=P.display.menu and P.display.menu.id
end
-- Nearest filtering expands whole render pixels to the screen.
local function edge(value,scale)
    return math.floor(math.floor(value+.5)*scale+.5)
end
local function add(P,kind,id,x,y,w,h,detail,snap)
    local p=P.pointer
    if not p then return end
    local x1,y1=love.graphics.transformPoint(x,y)
    local x2,y2=love.graphics.transformPoint(x+w,y+h)
    if snap then
        x1,x2=edge(x1,p.sx),edge(x2,p.sx)
        y1,y2=edge(y1,p.sy),edge(y2,p.sy)
    else
        x1,x2=x1*p.sx,x2*p.sx
        y1,y2=y1*p.sy,y2*p.sy
    end
    local z={x=x1,y=y1,w=x2-x1,h=y2-y1,kind=kind,id=id,detail=detail}
    p.zones[#p.zones+1]=z
    return p.visible and M.inside(z,p.x,p.y)
end
function M.add(P,kind,id,x,y,w,h,detail)
    return add(P,kind,id,x,y,w,h,detail,false)
end
function M.button(P,kind,id,x,y,w,h,detail)
    return add(P,kind,id,x,y,w,h,detail,true)
end
function M.inside(z,x,y)
    return x>=z.x and y>=z.y and x<z.x+z.w and y<z.y+z.h
end
function M.find(p,x,y)
    for k=#p.zones,1,-1 do
        local z=p.zones[k]
        if M.inside(z,x,y) then return z end
    end
end
return M
