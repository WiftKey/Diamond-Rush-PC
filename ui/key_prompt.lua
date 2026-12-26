-- Input hints in world and dialogue coordinates, before desktop scaling.
local letters=require("graphics.letters")
local keys=require("input.keymap")
local M={}

local function rect(P,g,color,x,y,w,h)
    P.setColor(g,color)
    P.fillRect(g,x,y,w,h)
end

local function badge(P,g,label,x,y)
    local w=label.w+8
    rect(P,g,0x050E20,x,y,w,16)
    rect(P,g,0x008C99,x+1,y+1,w-2,13)
    rect(P,g,0x7BFFEF,x+2,y+1,w-4,2)
    rect(P,g,0x093D52,x+2,y+3,w-4,10)
    P.drawImage(g,label,x+4,y+3,0)
end

-- A reset follows the hero. An interact prompt points at a fixed map cell.
function M.world(P,g,row,x,y)
    local oldColor,oldHero=g.c,g.hero
    if row==6 then g.hero=true end
    local verb=letters.image(P,P.settings.language=="ru" and "Нажми" or "Press")
    local label=letters.image(P,keys.label(P,row))
    local width=verb.w+label.w+15
    local center=x+12
    local left=math.max(1,math.min(P.viewWidth-width-1,center-math.floor(width/2)))
    local top=math.max(1,y-6)
    rect(P,g,0x050E20,left,top,width,16)
    rect(P,g,0xC07614,left+1,top+1,verb.w+5,13)
    rect(P,g,0xFFD967,left+2,top+1,verb.w+3,2)
    P.drawImage(g,verb,left+3,top+3,0)
    badge(P,g,label,left+verb.w+7,top)
    local bounce=bit.band(bit.rshift(P.i.tick,1),3)
    local tip=top+17+math.min(bounce,4-bounce)
    for n=0,5 do
        rect(P,g,0x391606,center-6+n,tip+n,13-2*n,2)
        rect(P,g,n==0 and 0xFFFF8B or 0xFFA416,center-5+n,tip+n,11-2*n,1)
    end
    g.c,g.hero=oldColor,oldHero
end

function M.advance(P,g,right,y)
    local old=g.c
    local label=letters.image(P,keys.label(P,5))
    badge(P,g,label,right-label.w-8,y)
    g.c=old
end
return M
