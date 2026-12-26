local hit=require("ui.hit")
local options=require("input.settings")
local map=require("input.map_pointer")
local editor=require("input.rebind")
local M={}
function M.new(P,keys)
    local p={x=0,y=0,zones={},visible=false,age=0}
    P.pointer=p
    local i,v=P.i,P.game
    local tap=keys.tap
    local function ready()
        return p.state==i.state and p.about==P.about and
            ((i.state~=2 and i.state~=4) or p.menu==v.bo_I)
    end
    local function select(z)
        if not ready() or not z then return end
        if P.rebind then
            if z.kind=="bind" and not P.rebind.mode then P.rebind.row,P.rebind.col=z.id,z.detail end
            return
        end
        if z.kind=="menu" and z.detail==v.bo_I and v.dd_I<0 then
            if v.bq_I~=z.id then v.de_I=v.bq_I;v.bq_I=z.id;v.da_I=0;i.U_Z=1 end
        elseif v.bo_I==5 and (i.state==4 or i.state==2) then
            P.settings.selected=z.kind=="key" and 8 or z.id
        end
    end
    local function drag(z)
        local ratio=math.max(0,math.min(1,((p.x-z.x)/z.w-z.detail)/(1-2*z.detail)))
        options.change(P,z.id,0,ratio)
    end
    function p.move(x,y)
        p.x,p.y,p.age,p.visible=x,y,0,true
        if p.drag and ready() and v.bo_I==5 then drag(p.drag)
        else select(hit.find(p,x,y)) end
    end
    function p.press(x,y,button)
        p.move(x,y)
        local z=hit.find(p,x,y)
        if not ready() then return end
        if P.rebind then
            if button==2 then editor.cancel(P)
            elseif button==1 and z then
                if z.kind=="bind" then editor.choose(P,z.id,z.detail)
                elseif z.kind=="yes" then editor.confirm(P)
                elseif z.kind=="cancel" then editor.cancel(P) end
            end
            return
        end
        if button==2 then
            tap("escape")
            return
        end
        if not z or button~=1 then return end
        if z.kind=="menu" and z.detail==v.bo_I and v.dd_I<0 then
            -- Pin the selected row until the existing confirmation handler runs.
            v.dd_I=1;v.i_J=P.currentTimeMillis()-100
        elseif z.kind=="key" then tap(z.id)
        elseif z.kind=="controls" then editor.open(P)
        elseif z.kind=="step" then options.change(P,z.id,z.detail)
        elseif z.kind=="setting" and z.id>=3 and z.id<=5 then options.change(P,z.id,1)
        elseif z.kind=="slider" then p.drag=z;drag(z)
        elseif z.kind=="store" and v.c_I~=z.id then
            v.c_I=z.id
            i.keyMask=0
            i.maO_V(v)
        elseif z.kind=="seal" then
            if z.id==v.e_I then tap("e") else map.seal(P,z.id) end
        elseif z.kind=="node" then
            p.path=map.route(P,z.id,z.detail)
            if p.path and #p.path==0 then tap("e") end
        end
    end
    function p.release(button)
        if button==1 and p.drag then
            if p.drag.id==2 and P.settings.effects>0 then P.h.preview("effects") end
            p.drag=nil
            require("save.settings").store(P)
        end
    end
    function p.wheel(dy)
        if dy==0 then return end
        if not ready() then return end
        if P.rebind then editor.move(P,dy>0 and -1 or 1);return end
        if (i.state==4 or i.state==2) and v.bo_I==5 then
            local k=P.settings.selected
            if k<=6 then options.change(P,k,dy>0 and 1 or -1) end
        elseif i.state==25 or i.state==4 or i.state==2 then tap(dy>0 and "up" or "down")
        elseif i.state==27 then tap(dy>0 and "left" or "right") end
    end
    function p.update(dt)
        p.age=p.age+dt
        if i.state==1 and not P.display.skipScene and p.age>1.3 then p.visible=false end
        if not ready() then p.release(1) end
    end
    function p.reset()
        p.release(1)
        p.path,p.visible=nil,false
    end
    function p.tick() map.tick(P) end
    return p
end
return M
