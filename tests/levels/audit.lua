-- Exercise the same commands on the original level data at three aspect ratios.
-- Measures the CPU cost of a tick (simulation + draw command preparation).
local engine=require("core.engine")
local boot=require("tests.integration.boot")
local layout=require("graphics.layout")
local hashes=require("tests.levels.hashes")
local lg=love.graphics
local now=love.timer.getTime
local actions={"right","up","left","down","e","right","up","right","down","left"}
local function profile(n)
    table.sort(n)
    return string.format("%.3f",n[math.ceil(#n*.95)])
end

local function snapshot(P,target,w,h,tag)
    lg.push("all")
    lg.setCanvas(target)
    lg.clear(1,0,1,1)
    layout.draw(P,.5,w,h)
    lg.pop()
    local image=target:newImageData()
    if tag then image:encode("png","audit/"..tag..".png") end
    for _,x in ipairs({1,w-2}) do
        local black=0
        for n=1,20 do
            local r,g,b=image:getPixel(x,math.floor(n*h/21))
            assert(r~=1 or g~=0 or b~=1,"Unpainted edge")
            if r+g+b<.01 then black=black+1 end
        end
        if black==20 and P.game.bl_I==0 and not P.display.skipScene and P.i.D_Z==0 then
            print("REVIEW dark edge",P.game.worldId,P.game.levelId,w,x,P.i.tick)
            image:encode("png","audit/dark-"..w.."-"..P.game.worldId.."-"..P.game.levelId..".png")
        end
    end
    image:release()
end

local function run(world,id,target,w,h,baseline)
    love.math.setRandomSeed(103+world*50+id)
    local P=engine.new(true)
    local keys=boot(P,world,id)
    local v,i=P.game,P.i
    assert(i.state==1 and v.worldId==world and v.levelId==id)
    local trace,cost={},{}
    local firstDiff,frames,maxCommands,pauses=nil,0,0,0
    local tag=world.."-"..id
    for t=1,160 do
        local phase=(t-1)%16
        if phase==0 then
            keys.reset()
            keys.press(actions[math.floor((t-1)/16)+1])
        elseif phase==11 then keys.reset()
        elseif phase==12 then keys.press("up");keys.release("up") end
        if t==62 then
            keys.reset();keys.press("escape");keys.release("escape")
            if w==960 then
                print("ESC",world,id,v.health,v.a_Lc~=nil,v.C_Z,v.an_I,v.v_Z,i.D_Z,v.cl_I,i.a_ALg[0].f_I)
            end
        end
        if t==71 and i.state==2 then keys.reset();keys.press("return");keys.release("return") end
        if t==64 and i.state==2 then keys.reset() end
        local state=i.state
        local oldTick=i.tick
        local start=now()
        keys.tick()
        engine.tick(P)
        local ms=(now()-start)*1000
        if state==2 and i.state==2 then
            assert(i.tick==oldTick,"Clock running on pause")
            pauses=pauses+1
        end
        if i.state==1 then
            cost[#cost+1]=ms
            assert(v.health>=0 and v.health<=i.i_AB[8],"Health outside bounds")
            maxCommands=math.max(maxCommands,#P.display.world)
            local blocked=t==64 and i.state==1 and w==960
            if t==1 or t%24==0 or t==160 or blocked then
                snapshot(P,target,w,h,blocked and "esc-"..tag or t==1 and w==1260 and tag)
                frames=frames+1
            end
        end
        trace[t]=table.concat({i.state,v.playerX,v.playerY,v.moveLeft,v.health,v.lives,v.gems,v.goldKeys,v.silverKeys},",")
        if baseline and trace[t]~=baseline[t] and not firstDiff then
            firstDiff=t
            print("REVIEW trace",world,id,w,t,baseline[t],trace[t])
        end
    end
    print("SAMPLE",world,id,w,h,#cost,profile(cost),frames,maxCommands,pauses)
    return trace,firstDiff
end

return function()
    love.filesystem.createDirectory("audit")
    local baseline={}
    local total,failed,diff=0,0,0
    for _,size in ipairs({{960,540},{720,540},{1260,540}}) do
        local w,h=unpack(size)
        assert(love.window.updateMode(w,h,{fullscreen=false,resizable=true,centered=true}))
        assert(lg.getWidth()==w and lg.getHeight()==h)
        local target=lg.newCanvas(w,h)
        for k,entry in ipairs(hashes) do
            local ok,trace,change=xpcall(function()
                return run(entry[1],entry[2],target,w,h,baseline[k])
            end,debug.traceback)
            if not ok then
                print("FAIL audit",entry[1],entry[2],w,trace)
                failed=failed+1
            else
                if not baseline[k] then baseline[k]=trace end
                if change then diff=diff+1 end
                total=total+1
            end
            io.stdout:flush()
            collectgarbage("collect")
            love.event.pump()
        end
        target:release()
    end
    print("AUDIT completed, errors, divergent traces",total,failed,diff)
    assert(failed==0 and diff==0 and total==#hashes*3,"See audit log")
end