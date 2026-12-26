local cfg=require("core.config")
local keymap=require("input.keymap")
local M={}
local keys={"music","effects","language","resolution","alternate","fullscreen","distance"}
local function number(n,min,max,default)
    return math.max(min,math.min(max,math.floor(tonumber(n) or default)))
end

function M.decode(raw,legacy)
    local values={}
    for key,value in (raw or ""):gmatch("(%a+)=([^\r\n]+)") do values[key]=value end
    local level=legacy=="0" and 0 or 100
    return {
        music=number(values.music,0,100,level),effects=number(values.effects,0,100,level),
        language=values.language=="en" and "en" or "ru",
        fullscreen=values.fullscreen~="false",
        resolution=values.resolution or "auto",alternate=values.alternate or "auto",
        distance=number(values.distance,cfg.radius,cfg.maxRadius,cfg.radius),
        keys=keymap.decode(values.bindings),selected=1
    }
end

function M.encode(s)
    local lines={}
    for _,key in ipairs(keys) do lines[#lines+1]=key.."="..tostring(s[key]) end
    lines[#lines+1]="bindings="..keymap.encode(s.keys)
    return table.concat(lines,"\n").."\n"
end

function M.load(P)
    local function read(name)
        if love.filesystem.getInfo(name) then return love.filesystem.read(name) end
    end
    if P.testing then return M.decode("language=en") end
    return M.decode(read("settings.ini"),read("sound.txt"))
end

function M.store(P)
    local data=M.encode(P.settings)
    if P.testing then P.savedSettings=data;return end
    local ok=love.filesystem.write("settings.ini",data)
    P.settings.failed=not ok
end
return M