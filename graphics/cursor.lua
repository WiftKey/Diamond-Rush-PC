local hit=require("ui.hit")
local lg=love.graphics
local M={}
local pattern={
 "k","kwk","kwwk","kwygk","kwyygk","kwyyygk","kwyyyygk",
 "kwyyyyygk","kwyyyyyygk","kwyyyyyyygk","kwyyyygggggk",
 "kwyygkkkkkkk","kwygkygk","kwgkkkygk","kgk  kygk","kk  kkkggk",
 "   kkwwwkkk","  kwwaaabbk","  kwaccccbk","   kabccbk","    kbbbk","     kkk"
}
local colors={k={.04,.025,.095},w={1,1,.91},y={1,.84,.27},g={.81,.36,.04},
    a={.22,.95,1},b={.02,.35,.72},c={.06,.68,.94}}
function M.draw(p,h)
    if not p.visible then return end
    local hot=hit.find(p,p.x,p.y)
    local scale=math.max(1,math.min(5,math.floor(h/510+.55)))
    lg.push("all")
    lg.translate(math.floor(p.x),math.floor(p.y))
    lg.scale(scale)
    for y,row in ipairs(pattern) do
        for x=1,#row do
            local ch=row:sub(x,x)
            if colors[ch] then
                if hot and ch=="y" then lg.setColor(1,.97,.59)
                elseif hot and ch=="c" then lg.setColor(1,.22,.11)
                else lg.setColor(colors[ch]) end
                lg.rectangle("fill",x-1,y-1,1,1)
            end
        end
    end
    lg.pop()
end
return M