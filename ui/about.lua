local lg=love.graphics
local skin=require("ui.skin")
local hit=require("ui.hit")
local letters=require("graphics.letters")
local labels=require("localization.labels")
local link=require("input.about")
local M={}
local icon

-- Use the same bitmap glyphs for both languages, including the Ö in LÖVE.
local function line(P,text,x,y,scale,width)
    local pic=letters.image(P,labels.get(P,text))
    local s=math.min(scale,width/pic.w)
    lg.draw(pic.tex,x,y,0,s,s,pic.w/2,5)
end

local function github(P,cx,cy)
    if not icon then
        icon=lg.newImage("assets/ui/github.png",{mipmaps=true})
        icon:setFilter("linear","linear")
        icon:setMipmapFilter("linear")
    end
    local w,h=244,36
    local x,y=cx-w/2,cy-h/2
    local hot=hit.button(P,"key","e",x,y,w,h)
    skin.rect(x,y,w,h,.015,.04,.055)
    if hot then
        skin.highlight(cx,cy,w-2,h-2)
    else
        skin.rect(x+1,y+1,w-2,h-2,.98,.69,.19)
        skin.rect(x+2,y+2,w-4,h-4,.075,.25,.29)
        skin.rect(x+2,y+2,w-4,1,.22,.46,.49)
    end
    local z=22/icon:getHeight()
    lg.draw(icon,x+13,cy-11,0,z,z)
    line(P,link.address,cx+4,cy,1.58,w-80)
    -- Outward arrow on the same clickable surface as the icon and URL.
    local ax,ay=x+w-25,cy-6
    skin.rect(ax+2,ay,10,2,1,1,1)
    skin.rect(ax+10,ay,2,10,1,1,1)
    for k=0,4 do skin.rect(ax+k*2,ay+10-k*2,2,2,1,1,1) end
end

function M.draw(P,w,h)
    local W,H=skin.begin(w,h,416,302)
    local cx=W/2
    local top=(H-282)/2
    lg.translate(0,top)
    skin.panel(cx,126,384,252)
    skin.text(P,5,cx,21,1.4,212)
    for _,side in ipairs({-1,1}) do
        skin.icon(P,18,2,cx+side*77,21,1.12,0,0)
    end
    skin.rect(cx-176,38,352,1,.82,.49,.11)
    line(P,"Unofficial PC port of Diamond Rush",cx,55,1.47,360)
    line(P,"Based on the original Java mobile game.",cx,73,1.29,360)
    skin.rect(cx-175,89,350,48,.022,.095,.124)
    skin.rect(cx-.5,96,1,34,.21,.38,.38)
    line(P,"Engine",cx-87,103,1.22,150)
    line(P,"LÖVE 11.5",cx-87,122,1.7,150)
    line(P,"Language used",cx+87,103,1.22,150)
    line(P,"Lua (LuaJIT)",cx+87,122,1.7,150)
    line(P,"Free to play. Not for sale.",cx,152,1.32,360)
    skin.rect(cx-176,166,352,1,.82,.49,.11)
    if P.about.failed then
        line(P,"Could not open the browser.",cx,189,1.34,360)
    else
        line(P,"We recommend downloading the game",cx,181,1.34,360)
        line(P,"and its source code from GitHub.",cx,197,1.34,360)
    end
    github(P,cx,226)
    lg.translate(0,-top)
    skin.footer(P,W,H,"Open GitHub",24)
    skin.finish()
end
return M
