local S=require("ui.skin")
local hit=require("ui.hit")
local display=require("graphics.display")
local cfg=require("core.config")
local M={}
local labels={"Music","Sound effects","Language","Display","Resolution","Enemy range"}
local function arrow(x,y,dir,hot)
    S.rect(x-8,y-8,16,16,.035,.094,.123)
    S.rect(x-7,y-7,14,14,.14,.26,.29)
    for n=0,4 do
        S.rect(x+dir*(2-n),y-n,1,1+2*n,1,hot and 1 or .79,hot and .8 or .23)
    end
end
local function slider(P,k,x,y,width,value,lo,hi)
    local length=width-49
    local pos=math.floor(length*(value-lo)/(hi-lo)+.5)
    hit.add(P,"slider",k,x-5,y-11,length+10,22,5/(length+10))
    S.rect(x-2,y-5,length+4,10,.014,.042,.084)
    S.rect(x,y-3,length,6,.16,.28,.29)
    S.rect(x,y-3,pos,6,.09,.69,.65)
    S.rect(x,y-3,pos,2,.48,1,.84)
    for n=1,9 do S.rect(x+math.floor(length*n/10),y-3,1,6,.03,.13,.18,.4) end
    for j=-7,7 do
        local r=math.floor((7-math.abs(j))*.84)
        S.rect(x+pos-r-1,y+j,2*r+3,1,.045,.052,.09)
        S.rect(x+pos-r,y+j,2*r+1,1,1,j<0 and .94 or .56,j<0 and .56 or .04)
    end
    S.text(P,tostring(value)..(k==6 and "" or "%"),x+width,y,1,36,"right")
end
function M.draw(P,w,h)
    if P.rebind then return require("ui.controls").draw(P,w,h) end
    local s=P.settings
    local W,H=S.begin(w,h,368,274)
    local x,y=W/2,H/2
    local bw=math.min(406,W-20)
    local left,right=x-bw/2,x+bw/2
    local values={s.music,s.effects,s.language=="ru" and "Русский" or "English",
        s.fullscreen and "Fullscreen" or "Windowed",display.label(s),s.distance}
    S.panel(x,y,bw,252)
    S.text(P,"Settings",x,y-108,1.42,bw-70)
    for _,dir in ipairs({-1,1}) do S.icon(P,18,2,x+dir*79,y-108,1.25,0,0) end
    S.rect(left+9,y-94,bw-18,1,.82,.53,.18)
    local ax=left+bw*.48
    for k,label in ipairs(labels) do
        local cy=y-78+(k-1)*27
        if s.selected==k then S.highlight(x,cy,bw-12,25)
        elseif k%2==1 then S.rect(left+6,cy-12,bw-12,25,.03,.11,.14) end
        hit.add(P,"setting",k,left+6,cy-13,bw-12,26)
        S.text(P,label,left+14,cy,1.03,ax-left-31,"left")
        local last=right-21
        for _,dir in ipairs({-1,1}) do
            local at=dir==-1 and ax or last
            arrow(at,cy,dir,hit.add(P,"step",k,at-11,cy-12,22,24,dir))
        end
        if k==1 or k==2 or k==6 then
            slider(P,k,ax+15,cy,last-ax-30,values[k],k==6 and cfg.radius or 0,k==6 and cfg.maxRadius or 100)
        else S.text(P,values[k],(ax+last)/2,cy,1.06,last-ax-23) end
    end
    S.rect(left+9,y+73,bw-18,1,.82,.53,.18)
    local hints={"Drag to adjust","Drag to adjust","Click or use arrows",require("input.keymap").label(P,9,true),
        s.fullscreen and "Render resolution" or "Window size","Enemy simulation in tiles","Rebind keys","Changes saved automatically"}
    S.text(P,s.failed and "Save failed" or hints[s.selected],x,y+85,.88,bw-17)
    for k=7,8 do
        local at=x+(k==7 and -1 or 1)*bw*.232
        local width=bw*.435
        if s.selected==k then S.highlight(at,y+108,width,22)
        else S.rect(at-width/2,y+97,width,22,.074,.21,.25) end
        if k==7 then
            S.text(P,"Controls",at,y+108,1.02,width-8)
            hit.button(P,"controls",7,at-width/2,y+97,width,22)
        else
            S.actionLabel(P,"ESC",24,at-47,y+108,103)
            hit.button(P,"key","escape",at-width/2,y+97,width,22)
        end
    end
    S.finish()
end
return M