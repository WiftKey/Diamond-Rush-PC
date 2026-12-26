-- Shared keyboard route for a fresh arena and the uninterrupted campaign.
local function fight(p,play,tap,shot,miss)
    local v,i=p.game,p.i
    assert(i.state==1 and v.worldId==0 and v.levelId==8 and v.bossHits==3)
    local lives=v.lives
    local function phase(state,limit)
        for t=0,limit do
            if v.bossState==state then return end
            if t<limit then tap(nil,1) end
        end
        error(("Anaconda stuck in %d, expected %d"):format(v.bossState,state))
    end
    play("right",11); tap(nil,35)
    if v.a_Lc then tap("escape",40) end
    play("right",11); tap(nil,60); play("right",11)
    phase(1,40)
    tap(nil,34)
    shot("arena9")
    play("up",4); play("right",13); play("down",5)
    if not miss then play("left",12); play("right",13) end
    phase(5,100)
    assert(v.cameraY>p.display.viewY,"Route did not exercise the camera offset")
    assert(v.bossHits==(miss and 3 or 2))
    tap(nil,1)
    assert(v.bossState==10,"Anaconda did not finish rising")
    shot(miss and "miss9" or "rise9")
    phase(11,50)
    phase(9,12)
    phase(6,20)
    if miss then
        assert(v.bossHits==3 and v.lives==lives)
        print("PASS anaconda missed stone, rise and retreat")
        return
    end
    assert(v.ag_I==1)
    phase(1,12)
    tap(nil,12)
    play("up",4); play("right",16); play("down",5); play("left",15); play("right",16)
    phase(10,95)
    assert(v.bossHits==1)
    shot("second9")
    phase(6,90)
    assert(v.ag_I==2)
    phase(1,12)
    tap(nil,28)
    play("up",4); play("left",14); play("down",5); play("right",15); play("left",14)
    phase(7,70)
    assert(v.bossHits==0 and v.lives==lives)
    shot("defeat9")
    phase(8,81)
    tap(nil,76)
    play("right",27); play("down",6); tap(nil,10); tap("j",60)
    shot("gem9")
    tap(nil,225)
    assert(i.state==27,"Angkor seal missing")
    shot("seal9")
    print("PASS Angkor 9, three stones, seal, lives",v.lives)
end

local function standalone()
    local engine=require("core.engine")
    for _,miss in ipairs({true,false}) do
        local p=engine.new(true)
        local k=require("tests.integration.boot")(p,0,8)
        local v=p.game
        local function tick() k.tick(); engine.tick(p) end
        local function play(dir,target)
            k.press(dir)
            for n=1,120 do
                tick()
                local x=dir=="right" or dir=="left"
                if (x and v.playerX or v.playerY)==target then break end
            end
            k.release(dir)
        end
        local function tap(key,n)
            if key then
                if key=="j" then key="e" end
                k.press(key); k.release(key)
            end
            for t=1,n do tick() end
        end
        fight(p,play,tap,function() end,miss)
        love.event.pump()
    end
end
return {fight=fight,standalone=standalone}
