local S=require("ui.skin")
local M={}

function M.list(P,w,h,pause,mark)
    local menu=P.display.menu
    local id=menu.id
    if id==5 then return require("ui.settings").draw(P,w,h) end
    local rows=menu.rows
    local confirm=id==7
    local prompts={[1]="Restart stage?",[3]="Return to map?",[4]="Return to main menu?",[5]=102}
    local header=confirm and (prompts[menu.action] or 113)
    local W,H=S.begin(w,h,306,pause and 241 or 272)
    local row=pause and 24 or 21
    local height=#rows*row+12+(header and 24 or 0)
    local width=pause and 224 or 218
    local bottom=H-14
    if pause then bottom=(H+height)/2
    else
        local space=bottom-height
        mark(W/2,space/2,math.min((space-12)/132,(W-24)/240))
    end
    local x,y=W/2,bottom-height
    S.panel(x,y+height/2,width,height)
    y=y+6
    if header then
        S.text(P,header,x,y+11,1.05,width-18)
        S.rect(x-width/2+12,y+21,width-24,1,.61,.41,.13)
        y=y+24
    end
    for _,item in ipairs(rows) do
        local cy=y+row/2
        if not item.disabled then require("ui.hit").add(P,"menu",item.index,x-width/2,cy-row/2,width,row,id) end
        if item.selected then S.highlight(x,cy,width-8,row-1) end
        local len=S.text(P,item.label,x,cy,1.08,width-52)
        if item.selected then
            local dx=len/2+11
            S.icon(P,18,2,x-dx,cy,1.15,0,0)
            S.icon(P,18,2,x+dx,cy,1.15,0,0)
        end
        if item.disabled then S.rect(x-width/2+4,y,width-8,row-1,0,.03,.065,.51) end
        y=y+row
    end
    S.finish()
end

function M.help(P,w,h)
    local W,H=S.begin(w,h,346,260)
    local bw=math.min(414,W-20)
    local x,y=W/2,H/2-9
    S.panel(x,y,bw,216)
    S.text(P,4,x,y-85,1.42)
    local keys=require("input.keymap")
    local function name(k) return keys.label(P,k) end
    local move=table.concat({name(1),name(3),name(2),name(4)}," ")
    if #move>17 then move=P.settings.language=="ru" and "Управление" or "Controls" end
    local entries={
        {move,"Move"},
        {keys.label(P,5,true),"Use weapon or interact"},
        {name(5),"Reset room at checkpoint"},
        {keys.label(P,6,true),"Reset and lose a life"},
        {"Esc / "..name(7),"Pause or skip scene"},
        {name(8),"Indicators"},
        {keys.label(P,9,true),"Fullscreen"},
        {"Mouse","LMB select / RMB back"}
    }
    for j,item in ipairs(entries) do
        local cy=y-63+(j-1)*20
        if j%2==1 then S.rect(x-bw/2+5,cy-8,bw-10,20,.02,.096,.14) end
        S.text(P,item[1],x-bw*.313,cy+2,.98,bw*.33)
        S.text(P,item[2],x-bw*.112,cy+2,1.04,bw*.58,"left")
    end
    S.action(P,"ESC",24,x-40,y+122,96)
    S.finish()
end

function M.confirm(P,w,h,mark,ink)
    local W,H=S.begin(w,h,335,232)
    local x=W/2
    mark(x,H/2-58,.81)
    S.panel(x,H/2+40,282,84)
    local im=P.display.target.tex
    -- Preserve the game's wording and original wrapping for both prompts.
    if P.settings.language=="ru" then
        if P.game.N_Z~=0 then S.text(P,69,x,H/2+40,1.1,264)
        else
            S.text(P,"Новая игра сотрёт ваш прогресс.",x,H/2+27,1.04,264)
            S.text(P,"Начать заново?",x,H/2+52,1.15,264)
        end
    else
        love.graphics.setShader(ink)
        S.slice(im,6,121,228,78,x,H/2+40,1.0)
        love.graphics.setShader()
    end
    S.footer(P,W,H,100,101)
    S.finish()
end

function M.gameOver(P,w,h)
    local W,H=S.begin(w,h,326,222)
    local v,i=P.game,P.i
    local x,y=W/2,H/2
    local retry=v.i_B==2
    S.panel(x,y,284,retry and 114 or 148)
    S.text(P,35,x,y-(retry and 23 or 48),1.56)
    if not retry then
        local lost=math.min(500,i.ma_I_AB_I(i.i_AB,4))
        S.text(P,"You lost "..lost.." Diamonds",x,y+1,1.14,264)
    end
    S.action(P,"ENTER",retry and 26 or 1,x-74,y+(retry and 25 or 46),162)
    S.finish()
end
-- Keep the optional resource viewer legible without changing its input handlers.
function M.resources(P,w,h)
    local v,i=P.game,P.i
    local W,H=S.begin(w,h,340,268)
    local x,y=W/2,H/2
    if P.display.state==24 then
        local function flag(val) return val==0 and 67 or 66 end
        local rows={{"6",60,tostring(v.gems)},{"7",61,tostring(v.bb_I)},
            {"8",62,"x"..v.cA_I..(v.cA_I>=4 and " blue potion" or "")},
            {"9",63,flag(v.R_Z)},{"0",64,flag(v.S_Z)},
            {"5","Language viewer",""},{"Pound","Pass levels",flag(v.aa_Z)}}
        S.panel(x,y,326,221)
        for k,r in ipairs(rows) do
            local cy=y+(k-4)*29
            S.action(P,r[1],r[2],x-151,cy,220)
            S.text(P,r[3],x+151,cy,1,80,"right")
        end
    else
        local tip=v.df_I==1
        local index=v.a_AI[v.df_I]
        S.panel(x,y,316,256)
        S.text(P,(tip and "Tips " or "Mix ")..index,x,y-110,1)
        if tip then
            S.slice(P.display.target.tex,20,60,201,201,x,y,.96)
        else
            local text=P.toString(i.a_AString[index]):gsub("|","\n")
            local lines={}
            for line in (text.."\n"):gmatch("(.-)\n") do lines[#lines+1]=line end
            for n,line in ipairs(lines) do
                S.text(P,line,x,y+(n-1-(#lines-1)/2)*18,1,288)
            end
        end
        S.text(P,"Use arrow keys to navigate",x,y+111,.94,298)
    end
    S.finish()
end
return M
