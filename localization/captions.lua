local bitmap=require("graphics.letters")
local story=require("localization.story")
local M={}
local function commands(P,text)
    local keys=require("input.keymap")
    return (text:gsub(" ([EX])%f[^A-Z]",function(key)
        return " "..keys.label(P,key=="E" and 5 or 6)
    end))
end
-- Keep the page counts encoded in demo.f. Only these English pages contain
-- phone bindings. Other English messages keep their original font and layout.
local bindings={
 ["by going back to the last circle and pressing 5."]={"Go back to the last circle","and press E."},
 ["you can press * at any time to go back to the last circle,"]={"Press X at any time","to return to the last circle."},
 ["Press 5 to use it."]={"Press E to use it."},
 ["Press 5 from a distance to drag things towards you!"]={"Press E from a distance","to pull objects towards you!"},
 ["Press 5 to freeze objects!"]={"Press E to freeze objects!"}
}
local keyTips={
 ["If you are trapped and can't return to the last magic circle, press @ to go back and lose a life."]="If you're trapped, press X to return to the last circle and lose a life.",
 ["If your way ahead is blocked, go back to the last magic circle and press @."]="If the way is blocked, go back to the last circle and press E."
}
local tips={
 ["Press"]="Нажмите",
 ["to move left or right."]="для движения влево и вправо.",
 ["to climb up or down."]="для подъёма или спуска.",
 ["If you are trapped and can't return to the last magic circle, press @ to go back and lose a life."]="Застряли? Нажмите X, чтобы вернуться к кругу ценой одной жизни.",
 ["The magic padlock blocks the exit. Collect diamonds to unlock it."]="Выход закрыт волшебным замком. Соберите алмазы, чтобы открыть его.",
 ["Step on magic circles to save your progress."]="Встаньте на магический круг, чтобы сохранить игру.",
 ["If your way ahead is blocked, go back to the last magic circle and press @."]="Если путь закрыт, вернитесь к последнему кругу и нажмите E.",
 ["The red arrow on the compass shows you where the next magic circle is."]="Красная стрелка компаса указывает путь к следующему кругу.",
 ["Check it if you are lost."]="Сверьтесь с ним, если заблудились.",
 ["Don't hold boulders up too long or you will be crushed."]="Не держите камни слишком долго, иначе они вас раздавят.",
 ['To access the Seal, press "Back" on the map. If you have enough red diamonds, you can jump to other locations.']="Нажмите Esc на карте, чтобы открыть печать. Красные алмазы дают доступ к другим мирам.",
 ["There is one Hidden Crystal in each Seal location. Find all three of them to unleash the secrets within the Seal."]="В каждом мире спрятан кристалл. Найдите все три, чтобы раскрыть тайну печати.",
 ["The small purple diamond on the Seal leads to the Magic Shop. You can purchase new items there!"]="Фиолетовый алмаз на печати ведёт в волшебный магазин. Там можно купить новые вещи!"
}
local function wrap(P,text,width)
    local lines={}
    for word in text:gmatch("%S+") do
        local line=lines[#lines]
        if line and bitmap.image(P,line.." "..word).w<=width then
            lines[#lines]=line.." "..word
        else lines[#lines+1]=word end
    end
    return lines
end
function M.dialog(P,g,raw,x,y,first,last)
    local key=P.toString(raw):match("^%s*(.-)%s*$")
    local rows=last-first
    local pages=(P.settings.language=="ru" and story or bindings)[key]
    local text=pages and pages[1+math.floor(first/rows)]
    if not text then return false end
    local limit=x==22 and 190 or 212
    local lines=wrap(P,commands(P,text),limit)
    if rows>1 and #lines==1 then y=y+6 end
    assert(#lines<=rows,"Caption too tall: "..key)
    for k,line in ipairs(lines) do
        local pic=bitmap.image(P,line)
        P.drawImage(g,pic,x+2,y+2+(k-1)*15,0)
    end
    return true
end
function M.tip(P,g,raw,y)
    local text=(P.settings.language=="ru" and tips or keyTips)[raw:match("^%s*(.-)%s*$")]
    if not text then return end
    local lines=wrap(P,commands(P,text),185)
    if y~=-1 then
        for n,line in ipairs(lines) do
            P.drawImage(g,bitmap.image(P,line),120,y+(n-1)*14+2,17)
        end
    end
    return #lines*14
end
function M.notice(P,g,raw,x,y,anchor)
    local text=P.toString(raw)
    local count=text:match("^OBJECTIVE:%s*(%d+)")
    if count then text="Цель\nСобрать алмазов "..count
    else text=require("localization.labels").get(P,text) end
    local images,width={},0
    for part in text:gmatch("[^\n]+") do
        for _,line in ipairs(wrap(P,part,222)) do
            local im=bitmap.image(P,line)
            images[#images+1]=im
            width=math.max(width,im.w)
        end
    end
    local h=#images*14
    if bit.band(anchor,32)~=0 then y=y-h
    elseif bit.band(anchor,2)~=0 then y=y-math.floor(h/2) end
    local left=x-math.floor(width/2)
    P.setColor(g,798521)
    P.fillRoundRect(g,left-5,y-4,width+10,h+8,8,8)
    P.setColor(g,13540096)
    P.drawRoundRect(g,left-5,y-4,width+10,h+8,8,8)
    for k,img in ipairs(images) do P.drawImage(g,img,x,y+2+(k-1)*14,17) end
end
return M
