-- Activated only by --playtest. The real profile is never opened for writing.
local fs=love.filesystem
local M={}

function M.prepare(check)
    local settings=fs.getInfo("settings.ini") and fs.read("settings.ini")
    local identity=check and "DiamondRushPlaytestCheck" or "DiamondRushPlaytest"
    fs.setIdentity(identity)
    assert(fs.getIdentity()==identity)
    if settings and (check or not fs.getInfo("settings.ini")) then
        assert(fs.write("settings.ini",settings))
    end
    if check or not fs.getInfo("DiamondRush.sav") then
        local seed=assert(fs.read("tests/fixtures/tibet3.bin"))
        assert(#seed==994,"Incomplete playtest checkpoint")
        assert(fs.write("DiamondRush.sav",seed))
    end
    local stamp=os.date("%Y%m%d-%H%M%S")
    local path="runs/"..stamp
    local n=0
    while fs.getInfo(path) do n=n+1;path="runs/"..stamp.."-"..n end
    assert(fs.createDirectory(path))
    assert(fs.write(path.."/start.sav",assert(fs.read("DiamondRush.sav"))))
    assert(fs.write("latest.txt",path))
    love.math.setRandomSeed(305)
    return path
end

-- Enter via Continue, the seal and the Tibet map. Use logical taps so
-- rebinding the movement keys doesn't change which entry is selected.
function M.enter(p,input)
    local engine=require("core.engine")
    local i,v=p.i,p.game
    local function step(n,key)
        if key then input.tap(key) end
        for t=1,n do input.tick();engine.tick(p) end
    end
    step(144)
    step(45,"e")
    step(20,"escape")
    if i.state~=4 then return false end
    step(8,"down")
    step(100,"e")
    if i.state~=27 then return false end
    step(60,"down")
    step(100,"e")
    if i.state~=15 or v.worldId~=2 then return false end
    step(165,"e")
    input.reset()
    return i.state==1 and v.worldId==2
end

function M.start(p,input,path,check)
    local session=require("playtest.recorder").new(p,path)
    session.check=check
    session:save("settings.ini",require("save.settings").encode(p.settings))
    local ok=M.enter(p,input)
    session.waiting=ok
    session:event(ok and "READY" or "MENU")
    session:request("start")
    love.window.setTitle("Diamond Rush  |  Playtest  |  F8 - marker")
    if check then
        assert(ok and p.game.levelId==2 and p.game.lives==44,"Expected Tibet 3")
    end
    return session
end
return M

