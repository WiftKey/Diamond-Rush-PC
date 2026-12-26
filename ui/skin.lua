-- Draw the original bitmap type and frames in a window-sized composition.
local lg=love.graphics
local S={}
local round=function(x) return math.floor(x+.5) end
local function rect(x,y,w,h,r,g,b,a)
    lg.setColor(r,g,b,a or 1)
    lg.rectangle("fill",x,y,w,h)
    lg.setColor(1,1,1)
end
S.rect=rect
function S.begin(w,h,minWidth,height)
    local scale=math.min(w/minWidth,h/height)
    lg.push("all")
    lg.scale(scale)
    return w/scale,h/scale
end
function S.finish() lg.pop() end

function S.panel(cx,cy,w,h)
    local x,y=cx-w/2,cy-h/2
    rect(x+1,y+3,w,h,.02,.025,.044,.52)
    rect(x-2,y,w+4,h,.12,.064,.035)
    rect(x,y-2,w,h+4,.12,.064,.035)
    rect(x-1,y,w+2,h,.89,.54,.15)
    rect(x,y-1,w,h+2,1,.82,.39)
    rect(x+1,y+1,w-2,h-2,.35,.17,.035)
    rect(x+2,y+2,w-4,h-4,.018,.063,.087)
    rect(x+3,y+3,w-6,h-6,.039,.155,.19)
    rect(x+3,y+3,w-6,1,.12,.32,.34)
    for _,sx in ipairs({x,x+w-3}) do
        for _,sy in ipairs({y,y+h-3}) do
            rect(sx,sy,3,3,.79,.38,.06)
            rect(sx,sy,2,2,1,.93,.52)
        end
    end
end
function S.highlight(cx,cy,w,h)
    rect(cx-w/2,cy-h/2,w,h,.53,.23,.012)
    rect(cx-w/2,cy-h/2,w,1,1,.88,.31)
    rect(cx-w/2,cy-h/2+1,w,h-3,.86,.54,.015)
end
function S.slice(im,x,y,w,h,cx,cy,z)
    local q=lg.newQuad(x,y,w,h,im:getDimensions())
    lg.draw(im,q,cx,cy,0,z,z,w/2,h/2)
end

-- Render into a transparent native canvas on demand. Do not retain references
-- to level resources or overwrite the shared font's measurement registers.
function S.art(P,key,w,h,paint)
    local d=P.display
    if not d.parts or d.partCount>=160 then d.parts={};d.partCount=0 end
    if d.parts[key] then return d.parts[key] end
    lg.push("all")
    lg.origin()
    lg.setScissor()
    lg.setShader()
    lg.setBlendMode("alpha")
    lg.setColor(1,1,1)
    local image=P.blank(w,h)
    lg.setCanvas(image.tex)
    lg.clear(0,0,0,0)
    paint(P.getGraphics(image))
    lg.pop()
    d.parts[key]=image.tex
    d.partCount=d.partCount+1
    return image.tex
end

function S.text(P,value,x,y,scale,maxWidth,align)
    local text=require("localization.labels").get(P,value)
    if text=="" then return 0 end
    if text:find("[\128-\255%%]") then
        local pic=require("graphics.letters").image(P,text)
        local z=math.min(1.42*(scale or 1),(maxWidth or 10000)/pic.w)
        local ox=align=="left" and 0 or align=="right" and pic.w or pic.w*.5
        lg.draw(pic.tex,x,y,0,z,z,ox,5)
        return pic.w*z
    end
    local a,font=P.a,P.i.a_ALa[41]
    if not font or text=="" then return end
    local prev={a.c_I,a.d_I,a.f_I,a.g_I,font.b_I,font.e_I}
    a.f_I,a.g_I,font.b_I,font.e_I=-1,-1,0,3
    a.ma_V_String(font,text)
    local w,h=a.c_I+4,a.d_I+4
    local tex=S.art(P,"text/"..text,w,h,function(g)
        a.ma_V_Graphics_String_I_I_I(font,g,text,2,2,20)
    end)
    a.c_I,a.d_I,a.f_I,a.g_I,font.b_I,font.e_I=unpack(prev,1,6)
    local z=math.min(scale or 1,(maxWidth or 10000)/w)
    local ox=align=="left" and 2 or align=="right" and w-2 or w*.5
    lg.draw(tex,x,y,0,z,z,ox,h*.5)
    return w*z
end

function S.icon(P,slot,id,x,y,scale,dx,dy,w,h)
    local art=P.i.a_ALa[slot]
    if not art then return end
    w,h=w or 40,h or 40
    local key=table.concat({slot,id,w,h,dx or 0,dy or 0},"/")
    local tex=S.art(P,key,w,h,function(g)
        P.a.ma_V_Graphics_I_I_I_I_I_I(art,g,id,round(w/2)+(dx or 0),round(h/2)+(dy or 0),0,0,0)
    end)
    lg.draw(tex,x,y,0,scale,scale,w/2,h/2)
end
function S.action(P,key,caption,x,y,width)
    if key=="ENTER" or key=="ESC" then
        local hot=require("ui.hit").button(P,"key",key=="ENTER" and "e" or "escape",x-5,y-12,width+10,24)
        if hot then rect(x-5,y-12,width+10,24,.14,.32,.36) end
    end
    S.actionLabel(P,key,caption,x,y,width)
end

-- Composite buttons own their entire hit area and selection background.
function S.actionLabel(P,key,caption,x,y,width)
    local bw=key=="ENTER" and 58 or 38
    rect(x,y-8,bw,17,.025,.045,.065)
    rect(x+1,y-7,bw-2,14,.93,.59,.08)
    rect(x+1,y-7,bw-2,1,1,.93,.55)
    S.text(P,key,x+bw/2,y,.91,bw-3)
    S.text(P,caption,x+bw+5,y,.88,width-bw-4,"left")
end
function S.footer(P,w,h,left,right)
    local width=math.min(410,w-16)
    rect(0,h-27,w,27,.02,.067,.088,.95)
    rect(0,h-27,w,1,.88,.57,.17)
    if left then S.action(P,"ENTER",left,w/2-width/2+6,h-13,width/2-12) end
    if right then S.action(P,"ESC",right,w/2+width*.13,h-13,width*.37-6) end
end
function S.message(P,w,h)
    local v=P.game
    if P.i.es_I<=0 or not v.g_String then return end
    require("ui.hit").add(P,"key","e",0,0,w,h)
    local lines={}
    for s in (P.toString(v.g_String).."\n"):gmatch("(.-)\n") do lines[#lines+1]=s end
    local height=#lines*18+26
    rect(0,0,w,h,0,0,0,.51)
    S.panel(w/2,h/2,math.min(272,w-22),height)
    for k,line in ipairs(lines) do S.text(P,line,w/2,h/2+18*(k-1-(#lines-1)/2),1.1,248) end
end
return S