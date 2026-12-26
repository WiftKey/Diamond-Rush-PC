local S=require("ui.skin")
local lg=love.graphics
local M={}
local tiles,mask
function M.load()
    tiles=lg.newShader("graphics/shaders/map.glsl")
    mask=lg.newShader([[
        vec4 effect(vec4 tint,Image tex,vec2 uv,vec2 xy) {
            vec4 pixel=Texel(tex,uv);
            if (distance(pixel.rgb, Texel(tex,vec2(.002,.38)).rgb)<.002) discard;
            return pixel*tint;
        }
    ]])
end

local function backdrop(P,w,h,scale)
    local imgs=P.i.a_AAImage[8]
    if not imgs or not imgs[0] then return S.rect(0,0,w,h,.03,.13,.16) end
    local tile=imgs[0].tex
    tiles:send("viewport",{w,h})
    tiles:send("unit",scale)
    lg.setShader(tiles)
    lg.draw(tile,0,0,0,w/tile:getWidth(),h/tile:getHeight())
    lg.setShader()
end

local worlds={{.04,.21,.115},{.035,.13,.21},{.105,.26,.33}}
local function map(P,w,h)
    local v,i=P.game,P.i
    local im=P.display.target.tex
    local world=v.worldId
    local col=worlds[world+1]
    local sky=S.art(P,"landscape"..world,240,34,function(g)
        P.a.ma_V_Graphics_I_I_I_I_I_I(i.a_ALa[24+world],g,0,120,0,0,0,0)
    end)
    local W,H=S.begin(w,h,394,266)
    -- Reflect complete panoramas instead of clipping the tops of distant buildings.
    local skyScale=math.max(1.55,math.min(W/240,1.68))
    S.rect(0,0,W,H,unpack(col))
    local strip=240*skyScale
    local copies=math.ceil((W-strip)/(2*strip))
    for k=-copies,copies do
        local sign=k%2==0 and 1 or -1
        lg.draw(sky,W/2+k*strip,0,0,sign*skyScale,skyScale,120,0)
    end
    local horizon=34*skyScale
    local step=(H-26-horizon)/24
    for n=0,23 do S.rect(0,horizon+step*n,W,step,0,.022,.04,n*.019) end
    local gap=math.min(240,(W-20)*.50)
    local cx=W/2-gap/2
    local side=W/2+gap/2
    local cy=H/2+6
    -- Preserve the whole route, moving marker and the count bubble above it.
    lg.setShader(mask)
    S.slice(im,10,57,220,224,cx,cy-2,math.min(1.04,gap/197))
    lg.setShader()
    local z=math.min(1.04,gap/197)
    for u=0,11 do for t=0,11 do
        local node=i.a_AAJ[u][t]
        if P.compare(node,0)~=0 and i.ma_I_J_B_B(node,0,3)==0 then
            local x=cx+(43+13*u-120)*z
            local y=cy-2+(79+13*t-169)*z
            if require("ui.hit").add(P,"node",u,x-9*z,y-10*z,18*z,19*z,t) then
                S.rect(x-7*z,y+6*z,14*z,2,1,.84,.21)
            end
        end
    end end
    local width=math.min(gap-18,204)
    S.panel(side,cy,width,148)
    S.text(P,28+world,side,cy-56,1.25,width-14)
    S.highlight(side,cy-31,width-8,20)
    S.text(P,P.display.stageName,side,cy-31,1.05,width-14)
    local red=i.ma_I_AB_I(i.i_AB,6)
    local stats={{12,"Lives",v.lives},{11,109,i.ma_I_AB_I(i.i_AB,4)},
        {10,114,red.."/"..math.max(red,i.i_AB[0])}}
    for j,item in ipairs(stats) do
        local y=cy-4+(j-1)*28
        local x=side-width/2
        S.icon(P,17,item[1],x+19,y,1.06,-10,-8)
        local labelX,valueX=x+43,x+width-11
        local valueWidth=S.text(P,tostring(item[3]),valueX,y,1,width*.28,"right")
        local labelWidth=width-96
        if item[2]==114 then
            -- The localized red diamond label shares this row with a fraction.
            labelWidth=math.min(labelWidth,valueX-labelX-valueWidth-6)
        end
        S.text(P,item[2],labelX,y,.91,labelWidth,"left")
    end
    S.footer(P,W,H,"Play",96)
    S.message(P,W,H)
    S.finish()
end

local function seal(P,w,h)
    local i,v=P.i,P.game
    local W,H=S.begin(w,h,335,258)
    local im=P.display.target.tex
    local busy=v.s_I~=-1 or v.q_I~=0
    if busy then
        -- Follow the incoming stone from the top left, then hold the seal still.
        local pan=v.s_I~=-1 and math.max(0,1-v.u_I/105) or 0
        if P.display.sealFlash then S.rect(0,0,W,H,unpack(P.display.sealFlash)) end
        lg.draw(im,W/2,H/2+45*pan,0,1.49,1.49,120,136)
    else
        local cx,cy,z=W/2,H/2-38,1.31
        S.slice(im,48,65,144,142,cx,cy,z)
        local hit=require("ui.hit")
        for n=0,3 do
            local x=cx+P.f.c_AI[n*2]*z
            local y=cy+P.f.c_AI[n*2+1]*z
            local width,height=30,32
            if n==3 then
                -- Q() draws frame 11 at its top-left, unlike the three
                -- centred world sockets. Use the same single sprite part.
                local art=i.a_ALa[17]
                local part=art.a_AS[11]*4
                local index=bit.band(art.d_AB[part],255)*2
                width=bit.band(art.a_AB[index],255)*z
                height=bit.band(art.a_AB[index+1],255)*z
                x=x+art.d_AB[part+1]*z
                y=y+art.d_AB[part+2]*z
            else
                x,y=x-width/2,y-height/2
            end
            if hit.button(P,"seal",n,x,y,width,height) then
                S.rect(x+(width-20)/2,y+height+1,20,2,1,.84,.23)
            end
        end
        S.panel(W/2,H/2+72,246,46)
        S.text(P,28+v.e_I,W/2,H/2+63,1.22,226)
        local open=i.mb_Z_I(v.e_I)==1
        local status
        if not open then status="Need "..P.f.b_AI[v.e_I].." "..P.toString(i.a_AString[114])
        elseif v.e_I==3 then status="Enter the store"
        else status="Select a stage" end
        S.text(P,status,W/2,H/2+82,.96,230)
        S.footer(P,W,H,open and "Select" or nil,27)
    end
    S.message(P,W,H)
    S.finish()
end

local function store(P,w,h)
    local i,v=P.i,P.game
    local W,H=S.begin(w,h,376,248)
    local gap=math.min(220,(W-15)*.5)
    local left,right=W/2-gap/2,W/2+gap/2
    local bw=gap-10
    local y=H/2-2
    S.text(P,72,W/2,y-94,1.65)
    S.panel(left,y,bw,142)
    S.panel(right,y,bw,142)
    for j=0,3 do
        local yy=y-48+j*32
        if require("ui.hit").add(P,"store",j,left-bw/2,yy-16,bw,32) then
            S.rect(left-bw/2+4,yy-14,bw-8,28,.13,.29,.34)
        end
        if j==v.c_I then S.highlight(left,yy,bw-8,29) end
        S.icon(P,46,j,left-bw/2+24,yy,1.35,-10,-6)
        S.text(P,85+j,left-bw/2+46,yy,1.03,bw-54,"left")
    end
    S.icon(P,46,v.c_I,right,y-43,2.4,-10,-6)
    local energy=S.art(P,"energy"..v.c_I,52,22,function(g)
        local parts=i.a_ALa[0].a_AAImage[0]
        local x=3
        P.drawImage(g,parts[11],x,2,0)
        x=x+parts[11].w
        for n=0,7 do
            P.drawImage(g,parts[n<=4+v.c_I and 15 or 13],x,2,0)
            x=x+parts[15].w
        end
        P.drawImage(g,parts[17],x,2,0)
    end)
    lg.draw(energy,right,y-8,0,1.34,1.34,26,11)
    if v.d_I==-1 then
        S.text(P,81,right,y+32,1,bw-14)
    else
        S.text(P,P.toString(i.a_AString[74]).." "..v.d_I,right,y+22,1.1,bw-14)
        S.text(P,v.a_String==i.a_AString[89] and 89 or 42,right,y+46,.91,bw-12)
    end
    local count=i.ma_I_AB_I(i.i_AB,4)
    S.text(P,P.toString(i.a_AString[110]).." "..count.." "..P.toString(i.a_AString[109]),W/2,y+86,1,W-24)
    S.footer(P,W,H,v.d_I~=-1 and 75 or nil,24)
    S.message(P,W,H)
    S.finish()
end

function M.draw(P,w,h,state)
    if state==15 then return map(P,w,h) end
    backdrop(P,w,h,h/258)
    if state==27 then return seal(P,w,h) end
    if state==29 then
        local W,H=S.begin(w,h,330,249)
        local d=P.display
        if d.sealFlash then S.rect(0,0,W,H,unpack(d.sealFlash)) end
        lg.draw(d.target.tex,W/2,H/2,0,1.49,1.49,120,136)
        if d.rain and P.game.L_I>=8 then
            local rain=d.rain.target.tex
            local z=H/276
            for col=-math.ceil(W/(576*z)),math.ceil(W/(576*z)) do
                lg.draw(rain,W/2+col*288*z,H/2,0,z,z,144,144)
            end
        end
        if P.game.L_I>=9 then
            S.panel(W/2,H/2,310,122)
            S.text(P,40,W/2,H/2-39,1.23,288)
            local lines={"You unleashed the secret of the","Seal! Diamonds are everywhere",
                         "now... But the adventure is never","over! To be continued..."}
            for n,line in ipairs(lines) do S.text(P,line,W/2,H/2-12+16*(n-1),1,286) end
        end
        return S.finish()
    end
    return store(P,w,h)
end
return M
