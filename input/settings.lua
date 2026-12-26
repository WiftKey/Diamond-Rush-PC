local store=require("save.settings")
local display=require("graphics.display")
local cfg=require("core.config")
local M={}
local function apply(P,screen)
    if screen then P.changeDisplay=true end
    P.h.refresh()
    if not (P.pointer and P.pointer.drag) then store.store(P) end
end
function M.change(P,row,dir,ratio)
    local s=P.settings
    s.selected=row
    if row==1 or row==2 or row==6 then
        local k=row==1 and "music" or row==2 and "effects" or "distance"
        local lo,hi=0,100
        if row==6 then lo,hi=cfg.radius,cfg.maxRadius end
        local value=ratio and math.floor(lo+ratio*(hi-lo)+.5) or s[k]+dir*(row==6 and 1 or 5)
        s[k]=math.max(lo,math.min(hi,value))
    elseif row==3 then s.language=s.language=="ru" and "en" or "ru"
    elseif row==4 then
        s.fullscreen=not s.fullscreen
        s.resolution,s.alternate=s.alternate,s.resolution
    elseif row==5 then
        local all=display.choices(s.fullscreen)
        local at=1
        for n,r in ipairs(all) do if r==s.resolution then at=n end end
        s.resolution=all[(at-1+dir)%#all+1]
    end
    apply(P,row==4 or row==5)
    if row==1 and s.music>0 then P.h.preview("music") end
    if row==2 and not ratio and s.effects>0 then P.h.preview("effects") end
end
function M.input(P)
    local i,v,s=P.i,P.game,P.settings
    if P.rebind then i.keyMask=0;return end
    local function key(mask) return i.ma_Z_I(mask)~=0 end
    if key(64) or s.selected==8 and key(32944) then i.mbc_V(v)
    elseif key(4097) then s.selected=(s.selected-2)%8+1
    elseif key(262146) then s.selected=s.selected%8+1
    elseif s.selected>=7 then
        if key(32944) then require("input.rebind").open(P)
        elseif key(16388) then s.selected=7
        elseif key(65544) then s.selected=8 end
    elseif key(16388) then M.change(P,s.selected,-1)
    elseif key(65544) or key(32944) then M.change(P,s.selected,1) end
    i.keyMask=0
end
return M