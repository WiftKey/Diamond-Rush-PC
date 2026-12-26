-- Compose both rails from the original HUD sheet. Only plain metal stretches.
local lg=love.graphics
local M={}
local quads={}
local crown={5,7,8,9,10,10,11}
local function round(x) return math.floor(x+.5) end

local function quad(x,y,w,h)
    local id=((y*256+x)*256+w)*64+h
    if not quads[id] then quads[id]=lg.newQuad(x,y,w,h,240,320) end
    return quads[id]
end

function M.geometry(w,h)
    -- Three of the previous five sections (3/5 of 80%).
    local left=round(w*.26)
    local width=w-2*left
    local scale=math.min(h/448,width/448)
    return left,width,scale
end

function M.draw(t,v,w,h)
    local left,width,u=M.geometry(w,h)
    local right=left+width
    local top,bottom=round(22*u),h-round(26*u)
    local function draw(x,y,sw,sh,dx,dy)
        lg.draw(t.hud,quad(x,y,sw,sh),round(dx),round(dy),0,u,u)
    end
    local function rail(cy,first,second)
        -- Pixel-aligned joins avoid cracks at fractional window scales.
        local y=round(cy-14*u)
        local cap=round(28*u)
        local function stretch(x,sw,a,b)
            lg.draw(t.hud,quad(x,7,sw,28),a,y,0,(b-a)/sw,u)
        end
        local function endcap(at,sign)
            lg.draw(t.hud,quad(0,6,28,30),at,y-u,0,sign*cap/28,u)
        end
        endcap(left,1)
        endcap(right,-1)
        local half=round(9*u)
        local function divider(x)
            stretch(14,9,x,x-half)
            stretch(14,9,x,x+half)
        end
        first,second=round(first),round(second)
        stretch(40,1,left+cap,first-half)
        divider(first)
        stretch(40,1,first+half,second-half)
        divider(second)
        stretch(40,1,second+half,right-cap)
    end

    rail(top,left+width/3,right-width/3)
    draw(61,0,36,40,left+width/6-18*u,top-21*u)
    for k=0,1 do
        local x=w/2+k*width/3-15*u
        local sx=148+32*k
        local y=round(top-14*u)
        draw(sx,7,16,28,x,y)
        draw(sx+2,35,10,3,x+2*u,y+28*u)
        local digits=#tostring(k==0 and v.goldKeys or v.silverKeys)
        draw((k==0 and 142 or 236)-digits*7,15,digits*7,9,x+20*u,top-5*u)
    end

    -- Group the dial with lives and both gem counts together. Leave space
    -- for a seven-character readout even when the compass is still locked.
    local center=w/2-20*u
    local splitL,splitR=center-width*.09,center+width*.09
    rail(bottom,splitL,splitR)
    local compass=v.n_Z~=0
    local lifeStart=left+28*u
    if compass then
        draw(0,268,52,52,left+32*u,h-52*u)
        lifeStart=left+84*u
    else
        draw(1,312,11,8,left+2*u,h-8*u)
    end

    local function readout(x,iconWidth,edge,digits)
        local size=digits*7
        draw(edge-size,268,size,9,x+(iconWidth+5)*u,bottom-5*u)
        return x
    end
    local hat=readout((lifeStart+splitL-64*u)/2,36,95,#tostring(v.lives))
    local base=round(bottom-14*u)
    draw(59,287,36,28,hat,base)
    -- The crown projects above the steel. Omit the black phone matte.
    for row,radius in ipairs(crown) do
        local a=round(base+(row-8)*u)
        local b=round(base+(row-7)*u)
        if b>a then
            lg.draw(t.hud,quad(78-radius,279+row,2*radius,1),
                round(hat)+(19-radius)*u,a,0,u,b-a)
        end
    end
    draw(96,287,56,28,center-28*u,base)
    for _,x in ipairs({104,130}) do
        draw(x,284,13,3,center+(x-124)*u,base-3*u)
        draw(x,315,13,3,center+(x-124)*u,base+28*u)
    end
    -- Reserve the same space before and after the count gains a digit.
    local totalDigits=#tostring(v.gems+v.gemsLeft)
    local digits=#tostring(v.gems)
    if v.gemsLeft>0 then digits=digits+1+totalDigits end
    local purpleWidth=(42+(totalDigits*2+1)*7)*u
    local gap=(right-splitR-93*u-purpleWidth)/3
    local purple=readout(splitR+9*u+gap,37,190,digits)
    local red=readout(purple+purpleWidth+gap,37,227,#tostring(v.bb_I))
    draw(158,277,37,25,purple,bottom-13*u)
    draw(195,277,37,25,red,bottom-13*u)
end

return M
