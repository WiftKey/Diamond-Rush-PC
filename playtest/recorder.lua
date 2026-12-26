-- Local game telemetry. No OS keyboard events, desktop capture or networking.
local fs=love.filesystem
local now=love.timer.getTime
local R={}
R.__index=R
local columns="tick\tinput\tshort\tactive\tstate\tworld\tlevel\tx\ty\thp\tlives\tgems\tleft\tgold\tsilver\tdir\tpose\tms"
local function status(p)
    local i,v=p.i,p.game
    local hero=i.a_ALg and i.a_ALg[0]
    return table.concat({i.state or -1,(v.worldId or -1)+1,(v.levelId or -1)+1,
        v.playerX or -1,v.playerY or -1,v.health or -1,v.lives or -1,v.gems or -1,
        v.gemsLeft or -1,v.goldKeys or 0,v.silverKeys or 0,bit.band(v.playerFlags or 0,7),
        hero and hero.f_I or -1},"\t")
end

function R:save(name,data,append)
    if self.failed then return end
    local write=append and fs.append or fs.write
    local ok,err=write(self.path.."/"..name,data)
    if not ok then
        self.failed=true
        print("Playtest log failed",err)
        love.window.setTitle("Diamond Rush | Playtest recording stopped")
    end
end

function R.new(p,path)
    local self=setmetatable({p=p,path=path,n=0,frames=0,slow=0,worst=0,cost=0,
        elapsed=0,sequence=0,lines={},lastPoll=0,wasPlaying=false},R)
    self:save("ticks.tsv",columns.."\n")
    self:save("events.tsv","time\ttick\tevent\tstate\tworld\tlevel\tx\ty\thp\tlives\tgems\tleft\tgold\tsilver\tdir\tpose\tdetail\n")
    self:save("perf.tsv","time\ttick\tfps\tmax_frame_ms\tframes_over_50ms\tmax_tick_ms\n")
    return self
end

function R:flush()
    if #self.lines>0 then
        self:save("ticks.tsv",table.concat(self.lines),true)
        self.lines={}
    end
end

function R:event(kind,detail)
    self:flush()
    self:save("events.tsv",table.concat({os.date("%H:%M:%S"),self.n,kind,
        status(self.p),detail or ""},"\t").."\n",true)
end

function R:request(kind)
    if self.shot=="mark" then return end
    self.shot=kind
end

function R:mark()
    self:request("mark")
    self:event("MARK")
end

function R:resume()
    if not self.waiting then return end
    self.waiting=false
    self:event("PLAY")
    love.window.setTitle("Diamond Rush  |  Playtest  |  F8 - marker")
end

function R:before(input)
    self.n=self.n+1
    local ids={}
    for id in pairs(input.active) do ids[#ids+1]=id end
    table.sort(ids)
    self.actions=table.concat(ids,",")
    self.mask,self.short=self.p.i.keyMask or 0,input.shortMask or 0
    self.begin=now()
end

function R:after()
    local ms=(now()-self.begin)*1000
    self.cost=math.max(ms,self.cost)
    local p=self.p
    local i,v=p.i,p.game
    self.lines[#self.lines+1]=table.concat({self.n,self.mask,self.short,self.actions,
        status(p),string.format("%.3f",ms)},"\t").."\n"
    if #self.lines>=10 then self:flush() end
    if self.state~=i.state or self.level~=v.levelId or self.world~=v.worldId then
        self:event("STATE")
        if i.state==17 then self:request("result") end
        if i.state==1 and self.state~=2 then self:request("level") end
        self.state,self.level,self.world=i.state,v.levelId,v.worldId
    end
    if i.state==1 then
        if self.wasPlaying and self.hp~=v.health then
            self:event("HEALTH")
            if v.health==0 then self:request("death") end
        end
        if self.wasPlaying and self.lives~=v.lives then self:event("LIVES") end
        if self.wasPlaying and (self.gold~=v.goldKeys or self.silver~=v.silverKeys) then
            self:event("KEYS")
        end
        local bad
        if v.silverKeys<0 or v.goldKeys<0 then bad="negative keys"
        elseif v.health<0 or v.lives<0 then bad="negative health or lives"
        elseif v.v_Z==0 and not v.a_Lc and (v.playerX<0 or v.playerY<0
            or v.playerX>=v.mapWidth or v.playerY>=v.mapHeight) then bad="outside map" end
        if bad and bad~=self.alert then self:event("CHECK",bad);self:request("check") end
        self.alert=bad
        self.hp,self.lives,self.gold,self.silver=v.health,v.lives,v.goldKeys,v.silverKeys
    end
    self.wasPlaying=i.state==1
end

function R:frame(dt,paused)
    local t=now()
    if t-self.lastPoll>=0.5 then
        self.lastPoll=t
        local trigger=self.path.."/snapshot.request"
        if fs.getInfo(trigger) then fs.remove(trigger);self:request("view") end
    end
    if paused or self.waiting or self.skip then self.skip=false;return end
    self.frames=self.frames+1
    self.elapsed=self.elapsed+dt
    self.worst=math.max(self.worst,dt)
    if dt>.05 then self.slow=self.slow+1 end
    if self.elapsed>=2 then
        self:save("perf.tsv",string.format("%s\t%d\t%.1f\t%.1f\t%d\t%.2f\n",
            os.date("%H:%M:%S"),self.n,self.frames/self.elapsed,self.worst*1000,self.slow,self.cost),true)
        self.frames,self.slow,self.worst,self.elapsed,self.cost=0,0,0,0,0
    end
end

function R:draw()
    if not self.shot or self.failed then return end
    self.sequence=self.sequence+1
    local file=string.format("%05d-%07d-%s.png",self.sequence,self.n,self.shot)
    self.shot=nil
    love.graphics.captureScreenshot(self.path.."/"..file)
    self:event("SHOT",file)
end

function R:stop(trace)
    if self.closed then return end
    if trace then
        self:save("error.log",trace)
        self:event("ERROR","input="..tostring(self.mask).." active="..tostring(self.actions))
    else self:event("QUIT") end
    self.closed=true
end
return R

