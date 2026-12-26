local keys=require("input.keymap")
local store=require("save.settings")
local M={}
local count=#keys.rows
local function resetInput(P)
    if P.controls then P.controls.reset() end
    P.i.keyMask=0
    if P.pointer then P.pointer.zones={} end
end
function M.open(P)
    if P.pointer then P.pointer.release(1) end
    P.rebind={row=1,col=1}
    resetInput(P)
end
function M.cancel(P)
    local t=P.rebind
    if t.mode then
        t.mode,t.warning,t.other=nil,nil,nil
    else
        P.rebind=nil
        P.settings.selected=7
    end
    resetInput(P)
end
local function save(P)
    local t=P.rebind
    t.mode,t.warning,t.other=nil,nil,nil
    store.store(P)
    resetInput(P)
end
function M.confirm(P)
    local t,k=P.rebind,P.settings.keys
    if t.mode=="defaults" then
        P.settings.keys=keys.defaults()
    elseif t.mode=="swap" then
        local a,b=t.other[1],t.other[2]
        local old=k[t.row][t.col]
        k[t.row][t.col],k[a][b]=k[a][b],old
        if not k[a][1] then k[a][1],k[a][2]=k[a][2],nil end
    else return end
    save(P)
end
function M.choose(P,row,col)
    local t=P.rebind
    if t.mode then return end
    t.row,t.col,t.warning=row,col,nil
    if row==count+2 then return M.cancel(P) end
    t.mode=row==count+1 and "defaults" or "capture"
    resetInput(P)
end
local function capture(P,scan)
    local t,k=P.rebind,P.settings.keys
    if scan=="delete" and t.col==2 then
        k[t.row][2]=nil
        return save(P)
    end
    if not keys.valid(scan) then t.warning="reserved";return end
    local a,b=keys.find(k,scan)
    if a==t.row and b==t.col then return M.cancel(P) end
    if a then
        if not k[t.row][t.col] and (a==t.row or not k[a][2]) then
            t.warning="busy";return
        end
        t.other,t.mode,t.warning={a,b},"swap",nil
        resetInput(P)
        return
    end
    k[t.row][t.col]=scan
    save(P)
end
function M.move(P,dir)
    local t=P.rebind
    if not t.mode then t.row=(t.row-1+dir)%(count+2)+1 end
end
local pad={a="return",b="escape",start="escape",dpup="up",dpdown="down",dpleft="left",dpright="right"}
function M.press(P,scan,controller)
    local t=P.rebind
    if controller then scan=pad[scan] end
    if scan=="escape" then return M.cancel(P) end
    if t.mode=="capture" then
        if not controller then capture(P,scan) end
        return
    end
    local accept=scan=="return" or scan=="kpenter"
    if t.mode then
        if accept then M.confirm(P) end
        return
    end
    if not scan then return end
    local action=keys.resolve(P,scan)
    if accept or action==5 then M.choose(P,t.row,t.col)
    elseif action==1 then M.move(P,-1)
    elseif action==2 then M.move(P,1)
    elseif action==3 or action==4 then
        if t.row>count then t.row=count+(action==3 and 1 or 2)
        else t.col=action==3 and 1 or 2 end
    elseif action==7 or action==23 then M.cancel(P) end
end
return M