local S=require("ui.skin")
local lg=love.graphics
local M={}
local cutout
function M.load()
    cutout=lg.newShader([[
        vec4 effect(vec4 tint,Image image,vec2 uv,vec2 xy) {
            vec4 pixel=Texel(image,uv);
            if (distance(pixel.rgb,vec3(38.,23.,7.)/255.)<.003) discard;
            return pixel*tint;
        }
    ]])
end

local function badge(P,x,y,row,width,phase)
    local i,a=P.i,P.a
    local pic=S.art(P,"result"..row,48,48,function(g)
        if row<=2 then
            a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[i.ma_I_I(row+1)],g,0,12,12,0,0,0)
        else
            a.ma_V_Graphics_I_I_I_I_I_I_I(i.a_ALg[0].a_La,g,row==3 and 10 or 12,0,12,14,0,0,0)
        end
    end)
    local z=.65+.44*phase
    lg.draw(pic,x-width*.32,y,0,z,z,24,24)
    lg.setShader(cutout)
    S.slice(P.display.target.tex,174,58*(row-1)+58,65,44,x+width*.29,y,math.min(1,width/227))
    lg.setShader()
end

function M.draw(P,w,h)
    local i,v=P.i,P.game
    local W,H=S.begin(w,h,392,244)
    local cx,cy=W/2,H/2-6
    if P.display.state==20 then
        S.panel(cx,cy,320,105)
        S.text(P,40,cx,cy-18,1.3,300)
        S.text(P,"You have unlocked a secret path!",cx,cy+18,1.06,296)
        S.footer(P,W,H,98,nil)
        S.finish()
        return
    end
    local step=v.aM_I
    local phase=math.min(1,i.tick/10)
    local title=P.toString(i.a_AString[i.g_AAI[v.worldId][v.levelId]])
    S.text(P,title,cx,cy-92,1.29,340)
    S.text(P,41,cx,cy-68,1.32,340)
    local bw=math.min(227,(W-30)/2)
    local names={109,114,43,44}
    local collected=step==1 and math.min(v.gems,math.floor(i.tick/2)) or v.gems
    local values={collected.."/"..v.aY_I,v.bb_I.."/"..v.ba_I,tostring(v.bc_I),tostring(v.bd_I)}
    for row=1,math.min(step,4) do
        local x=cx+((row-1)%2-.5)*(bw+10)
        local y=cy-19+math.floor((row-1)/2)*78
        if row==step then y=y+7*(1-phase) end
        S.panel(x,y,bw,66)
        S.text(P,names[row],x,y-17,1.07,bw-18)
        S.text(P,values[row],x-6,y+11,1.12,bw*.30)
        badge(P,x,y+9,row,bw,row==step and phase or 1)
    end
    S.footer(P,W,H,step==5 and 98 or 53,nil)
    S.finish()
end
return M