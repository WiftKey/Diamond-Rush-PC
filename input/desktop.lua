local cfg=require("core.config")
local Controls={}
local keys=require("input.keymap")
local editor=require("input.rebind")
local pad={dpup=1,dpdown=2,dpleft=3,dpright=4,a=5,b=7,x=42,start=23}
function Controls.new(P)
    local self={held={},pending={},active={}}
    P.controls=self
    local function adapt(code)
        if code==7 and P.i.state==1 then return 23 end
        if code==23 and P.i.state~=1 then return 7 end
        return code
    end
    local taps={e=5,escape=7,up=1,down=2,left=3,right=4}
    function self.tap(action)
        local code=adapt(taps[action])
        if code then self.pending[code]=true end
    end
    function self.press(key,controller)
        if P.rebind then return editor.press(P,key,controller) end
        local code
        if controller then code=pad[key] else code=keys.resolve(P,key) end
        if code=="screen" then
            local row=P.settings.selected
            require("input.settings").change(P,4,1)
            P.settings.selected=row
            return
        elseif code=="hud" then P.hideHud=not P.hideHud;return end
        local id=controller and "pad:"..key or key
        if not code or self.held[id] then return end
        code=adapt(code)
        self.held[id]=code
        self.pending[code]=true
    end
    function self.release(key,controller) self.held[controller and "pad:"..key or key]=nil end
    function self.reset()
        self.pending,self.held,self.active={},{},{}
        self.shortMask,self.queuedTurn=0,nil
        P.i.keyMask=0
    end
    function self.tick()
        if P.rebind then return end
        local wanted={}
        for id in pairs(self.pending) do wanted[id]=true end
        for _,id in pairs(self.held) do wanted[id]=true end
        for id in pairs(self.active) do
            if not wanted[id] then P.i.release(P.game,id) end
        end
        self.shortMask=0
        if P.i.state~=1 then self.queuedTurn=nil end
        for id in pairs(wanted) do
            local fresh=self.pending[id] or not self.active[id]
            if fresh then P.i.press(P.game,id) end
            wanted[id]=fresh and 1 or self.active[id]+1
            if wanted[id]<=cfg.turnTicks then
                self.shortMask=bit.bor(self.shortMask,P.i.mg_I_I(id))
            end
        end
        self.active=wanted
        self.pending={}
    end
    return self
end
return Controls
