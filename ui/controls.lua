local hit=require("ui.hit")
local S=require("ui.skin")
local keys=require("input.keymap")
local M={}
local function button(P,x,y,w,label,hot)
    if hot then S.highlight(x,y,w,20)
    else
        S.rect(x-w/2,y-10,w,20,.075,.22,.26)
        S.rect(x-w/2,y-10,w,1,.21,.45,.44)
    end
    S.text(P,label,x,y,.95,w-9)
end

local function modal(P,x,y,W,H,ru)
    local t=P.rebind
    local capture=t.mode=="capture"
    if P.pointer then P.pointer.zones={} end
    S.rect(0,0,W,H,0,.02,.04,.74)
    S.panel(x,y,340,122)
    local title,detail
    local lang=ru and 2 or 1
    if capture then
        title=ru and "Нажмите клавишу" or "Press a key"
        detail=keys.rows[t.row][lang]
        if t.warning=="reserved" then detail=ru and "Выберите другую клавишу" or "Choose another key"
        elseif t.warning=="busy" then detail=ru and "Клавиша занята. Выберите другую" or "Key in use. Choose another"
        elseif t.col==2 then detail=detail..(ru and "  /  Del очистить" or "  /  Del to clear") end
    elseif t.mode=="swap" then
        title=ru and "Поменять клавиши местами?" or "Swap keys?"
        local n=t.other[1]
        detail=keys.rows[t.row][lang].." / "..keys.rows[n][lang]
        if not P.settings.keys[t.row][t.col] then
            title=ru and "Перенести клавишу?" or "Move key?"
        end
    else
        title=ru and "Вернуть стандартные клавиши?" or "Restore default keys?"
        detail=ru and "Изменятся только клавиши" or "Only key bindings will change"
    end
    S.text(P,title,x,y-37,1.19,320)
    S.text(P,detail,x,y-9,1,316)
    if not capture then
        button(P,x-76,y+32,135,ru and "Enter  Да" or "Enter  Yes",
            hit.add(P,"yes",1,x-144,y+20,136,24))
    end
    local at=capture and x or x+76
    button(P,at,y+32,135,ru and "Esc  Отмена" or "Esc  Cancel",
        hit.add(P,"cancel",2,at-68,y+20,136,24))
end

function M.draw(P,w,h)
    local W,H=S.begin(w,h,416,310)
    local x,y=W/2,H/2
    local ru=P.settings.language=="ru"
    local t=P.rebind
    local width=math.min(480,W-20)
    local left=x-width/2
    S.panel(x,y,width,291)
    S.text(P,ru and "Управление" or "Controls",x,y-128,1.35,width-70)
    for _,dir in ipairs({-1,1}) do S.icon(P,18,2,x+dir*86,y-128,1.25,0,0) end
    S.rect(left+7,y-113,width-14,1,.86,.54,.11)
    S.text(P,ru and "Команда" or "Action",left+14,y-101,.9,width*.38,"left")
    local slot=width*.27
    local centers={left+width*.57,left+width*.84}
    S.text(P,ru and "Основная" or "Primary",centers[1],y-101,.9,slot-6)
    S.text(P,ru and "Вторая" or "Alternate",centers[2],y-101,.9,slot-6)
    for row,item in ipairs(keys.rows) do
        local cy=y-81+(row-1)*20
        local selected=t.row==row
        if selected then S.highlight(x,cy,width-12,20)
        elseif row%2==1 then S.rect(left+6,cy-10,width-12,20,.024,.10,.13) end
        S.text(P,item[ru and 2 or 1],left+14,cy,.975,width*.39,"left")
        hit.add(P,"bind",row,left+6,cy-10,width*.41,20,1)
        for col,at in ipairs(centers) do
            local hot=selected and t.col==col
            S.rect(at-slot/2+2,cy-8,slot-4,17,.013,.055,.092)
            S.rect(at-slot/2+3,cy-7,slot-6,14,hot and .10 or .058,hot and .38 or .19,hot and .39 or .23)
            if hot then
                S.rect(at-slot/2+3,cy-7,slot-6,1,1,.96,.58)
                S.rect(at-slot/2+3,cy+6,slot-6,2,1,.9,.46)
                for d=-1,1,2 do
                    for k=0,3 do S.rect(at+d*(slot/2-9+k),cy-k,1,1+2*k,1,.86,.27) end
                end
            end
            S.text(P,keys.name(P.settings.keys[row][col]),at,cy,.93,slot-24)
            hit.add(P,"bind",row,at-slot/2,cy-10,slot,20,col)
        end
    end
    local help=ru and "Нажмите Enter или выберите клавишу мышью" or "Press Enter or click a key"
    if t.row==6 then help=ru and "Сброс вне круга стоит одной жизни" or "Resetting away from a circle costs a life" end
    S.text(P,P.settings.failed and "Save failed" or help,x,y+103,.90,width-20)
    for k,name in ipairs({ru and "По умолчанию" or "Defaults",ru and "Esc  Назад" or "Esc  Back"}) do
        local at=x+(k-1.5)*width*.46
        local id=#keys.rows+k
        button(P,at,y+126,width*.435,name,t.row==id)
        hit.add(P,"bind",id,at-width*.22,y+114,width*.44,24,1)
    end
    if t.mode then modal(P,x,y,W,H,ru) end
    S.finish()
end
return M