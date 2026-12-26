local lg=love.graphics
local S=require("ui.skin")
local atlas=require("ui.atlas")
local menu=require("ui.desktop_menu")
local emblem=require("ui.logo")
local results=require("ui.summary")
local M={}
local rays,logo,ink,fade
local function tipKeys(P)
    local keys=require("input.keymap")
    local ru=P.settings.language=="ru"
    local function name(n) return keys.label(P,n) end
    return {
        [0]=table.concat({name(1),name(3),name(2),name(4)}," "),
        [1]=name(6)..(ru and " для возврата" or " to reset"),
        [3]=name(5)..(ru and " на круге" or " on a magic circle"),
        [6]="ESC on the map"
    }
end
local loading={[5]=true,[8]=true,[9]=true,[16]=true,[21]=true,[28]=true,[35]=true}

function M.load(P)
    rays=lg.newShader("graphics/shaders/title.glsl")
    atlas.load()
    results.load()
    logo=emblem.load(P)
    fade=lg.newShader([[
        vec4 effect(vec4 tint,Image image,vec2 uv,vec2 xy) {
            vec4 c=Texel(image,uv);
            if (max(max(c.r,c.g),c.b)<.002) discard;
            c.a*=smoothstep(.04,.12,min(uv.y,1.-uv.y));
            return c;
        }
    ]])
    ink=lg.newShader([[
        vec4 effect(vec4 tint, Image tex, vec2 uv, vec2 xy) {
            vec4 c=Texel(tex,uv);
            if (max(max(c.r,c.g),c.b)<.002) discard;
            return c*tint;
        }
    ]])
end

local function sun(w,h,cx,cy,dim)
    rays:send("centerPx",{cx,cy})
    rays:send("heightPx",h)
    rays:send("clock",love.timer.getTime()%3600)
    rays:send("brightness",dim)
    lg.setShader(rays)
    lg.rectangle("fill",0,0,w,h)
    lg.setShader()
end

local function mark(cx,cy,z)
    emblem.draw(logo,cx,cy,z)
end

local function loadPage(P,im,w,h,tip)
    local wide=tip and w/h>=1.28
    local W,H=S.begin(w,h,wide and 445 or 256,tip and 251 or 225)
    local x=wide and W*.25 or W/2
    if not tip or wide then
        local z=math.min(wide and W/515 or W/265,.99)
        mark(x,H*.405,z)
    end
    if tip then
        local z=wide and math.min(1.13,W/452) or .965
        S.slice(im,19,59,203,203,wide and W*.75 or W/2,wide and H*.5 or H*.432,z)
    end
    local y=tip and not wide and H*.91 or H*.79
    local width=wide and math.min(W*.414,225) or 222
    S.text(P,37,x,y-10,1.05,width)
    local v=P.game
    local filled=math.min(1,math.max(0,(v.bs_I+1)/math.max(1,v.br_I)))
    S.rect(x-width/2,y+3,width,9,.97,.72,.24)
    S.rect(x-width/2+1,y+4,width-2,7,.05,.04,.05)
    S.rect(x-width/2+2,y+5,(width-4)*filled,5,.9,.52,.02)
    S.rect(x-width/2+2,y+5,(width-4)*filled,2,1,.88,.25)
    local hint=wide and tipKeys(P)[P.display.tipIndex]
    if hint then
        S.text(P,hint,x,y+28,.95,width)
    end
    S.finish()
end

function M.draw(P,w,h)
    local state=P.display.state or P.i.state
    local im=P.display.target.tex
    if state==15 or state==18 or state==25 or state==27 or state==29 then
        return atlas.draw(P,w,h,state)
    end
    if state==4 then
        if P.about then
            sun(w,h,w/2,h*.33,.56)
            return require("ui.about").draw(P,w,h)
        end
        sun(w,h,w/2,h*.33,1)
        return menu.list(P,w,h,false,mark)
    end
    local tips=state==5 and P.i.f_AB~=nil
    sun(w,h,tips and w/h>=1.28 and w*.25 or w*.5,h*.43,.35)
    if loading[state] then return loadPage(P,im,w,h,tips) end
    if state==24 or state==34 then return menu.resources(P,w,h) end
    if state==22 then
        local W,H=S.begin(w,h,310,305)
        S.panel(W/2,H/2-9,270,265)
        if P.game.aM_I==2 then
            lg.setShader(fade)
            S.slice(im,0,14,240,292,W/2,H/2-9,.91)
            lg.setShader()
        end
        S.action(P,"ESC",24,W/2-45,H-13,96)
        return S.finish()
    end
    if state==33 then return menu.help(P,w,h) end
    if state==31 then return menu.confirm(P,w,h,mark,ink) end
    if state==12 then return menu.gameOver(P,w,h) end
    if state==17 or state==20 then return results.draw(P,w,h) end
    local z=math.min(w/245,h/320)
    lg.setShader(ink)
    lg.draw(im,(w-240*z)/2,(h-320*z)/2,0,z)
    lg.setShader()
end
return M
