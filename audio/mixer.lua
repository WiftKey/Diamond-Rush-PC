return function(P)
    local h=P.h
    h.a_Z=0
    local priorities={ [0]=10,30,30,20,30,10,10,20,20,20,10,20,20,20,10,30,30,30,30,30,30 }
    local sounds,channels={},{}
    local function bus(id) return id>=15 and "music" or "effects" end
    function h.volume(id)
        return P.settings[bus(id)]/100
    end
    function h.refresh()
        for id,src in pairs(sounds) do src:setVolume(h.volume(id)) end
    end
    function h.ma_Z()
        for _,ch in pairs(channels) do if ch.source:isPlaying() then return 1 end end
        return 0
    end
    function h.me_V()
        for _,ch in pairs(channels) do ch.source:stop() end
        channels={}
    end
    function h.ma_V_I(_,id)
        local name=("assets/sounds/%02d.wav"):format(id)
        if not sounds[id] and love.filesystem.getInfo(name) then
            sounds[id]=love.audio.newSource(name,"static")
            sounds[id]:setVolume(h.volume(id))
        end
        return sounds[id]
    end
    function h.mb_V_I(_,id)
        if h.a_Z==0 or P.testing then return end
        local key=bus(id)
        local ch=channels[key]
        if ch and ch.source:isPlaying() and (ch.priority>priorities[id] or
          (ch.priority==priorities[id] and P.ms-ch.started<=50)) then return end
        local src=h.ma_V_I(nil,id)
        if not src then return end
        if ch then ch.source:stop() end
        channels[key]={source=src,priority=priorities[id],started=P.ms}
        src:play()
    end
    function h.preview(busName)
        local ch=channels[busName]
        if busName=="effects" then h.mb_V_I(nil,0)
        elseif not ch or not ch.source:isPlaying() then h.mb_V_I(nil,19) end
    end
    function h.resume()
        for _,ch in pairs(channels) do if ch.source:tell()>0 then ch.source:play() end end
    end
    h.init=function() end
    h.ma_V,h.mb_V,h.mc_V=h.init,h.init,h.init
    h.md_V=h.me_V
end