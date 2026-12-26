-- Physical scancodes stay the same when Windows changes input language.
local M={}
M.rows={
    {"Up","Вверх",1,"w","up"},{"Down","Вниз",2,"s","down"},
    {"Left","Влево",3,"a","left"},{"Right","Вправо",4,"d","right"},
    {"Interact","Действие",5,"e","space"},{"Restart room","Сброс комнаты",42,"x","r"},
    {"Pause","Пауза",23,"p","tab"},{"Indicators","Индикаторы","hud","f1"},
    {"Fullscreen","Полный экран","screen","f11"}
}
local names={space="Space",lctrl="L Ctrl",rctrl="R Ctrl",lshift="L Shift",rshift="R Shift",
    tab="Tab",backspace="Backspace",capslock="Caps Lock",insert="Insert",pageup="Page Up",pagedown="Page Down",
    up="Up",down="Down",left="Left",right="Right",home="Home",["end"]="End",
    kpdivide="Num /",kpmultiply="Num *",kpminus="Num -",kpplus="Num +",kpperiod="Num .",
    ["-"]="Minus",["="]="Equals",["["]="L Bracket",["]"]="R Bracket",[";"]="Semicolon",
    ["'"]="Quote",["`"]="Grave",[","]="Comma",["."]="Period",["/"]="Slash",["\\"]="Backslash"}
for k=1,24 do names["f"..k]="F"..k end
for k=0,9 do names["kp"..k]="Num "..k end
function M.valid(scan)
    return scan and scan~="f2" and (names[scan]~=nil or scan:match("^[a-z0-9]$")~=nil)
end
function M.name(scan)
    if not scan then return "-" end
    return names[scan] or scan:upper()
end
function M.defaults()
    local keys={}
    for n,r in ipairs(M.rows) do keys[n]={r[4],r[5]} end
    return keys
end
function M.decode(raw)
    if not raw then return M.defaults() end
    local keys,seen={},{}
    for a,b in raw:gmatch("([^%s]+) ([^%s]+)") do
        if (a~="f2" and not M.valid(a)) or seen[a] then return M.defaults() end
        seen[a]=true
        if b=="_" then b=nil
        elseif (b~="f2" and not M.valid(b)) or seen[b] then return M.defaults()
        else seen[b]=true end
        keys[#keys+1]={a,b}
    end
    if M.encode(keys)~=raw then return M.defaults() end
    -- Pre-release builds had a gallery row just before fullscreen.
    if #keys==10 then table.remove(keys,9) end
    if #keys~=#M.rows then return M.defaults() end
    for n,row in ipairs(keys) do
        if row[2]=="f2" then row[2]=nil end
        if row[1]=="f2" then
            -- Preserve all other assignments, including a custom fullscreen key.
            local fallback=M.rows[n][4]
            if row[2] then row[1],row[2]=row[2],nil
            elseif not M.find(keys,fallback) then row[1]=fallback
            else
                for j=3,24 do
                    local candidate="f"..j
                    if not M.find(keys,candidate) then row[1]=candidate;break end
                end
            end
        end
    end
    return keys
end
function M.encode(keys)
    local list={}
    for n,row in ipairs(keys) do list[n]=row[1].." "..(row[2] or "_") end
    return table.concat(list," ")
end
function M.find(keys,scan)
    if not scan then return end
    for n,row in ipairs(keys) do
        for col=1,2 do if row[col]==scan then return n,col end end
    end
end
function M.label(P,n,both)
    local r=P.settings.keys[n]
    return M.name(r[1])..(both and r[2] and " / "..M.name(r[2]) or "")
end
local fixed={escape=7,["return"]=5,kpenter=5}
local nav={up=1,down=2,left=3,right=4}
local extra={backspace=7,z=5,kpdivide=35,kpmultiply=42}
for n=0,9 do extra[tostring(n)]=48+n;extra["kp"..n]=48+n end
function M.resolve(P,scan)
    if fixed[scan] then return fixed[scan] end
    if P.i.state~=1 and nav[scan] then return nav[scan] end
    local n=M.find(P.settings.keys,scan)
    if n then return M.rows[n][3] end
    return extra[scan]
end
return M