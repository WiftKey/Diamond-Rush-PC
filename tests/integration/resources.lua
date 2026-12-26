local fs=love.filesystem
local function checkPng(path)
    local im=love.image.newImageData(path)
    assert(im:getWidth()>0 and im:getHeight()>0,path)
    im:release()
end
local function scan(path)
    local count=0
    for _,name in ipairs(fs.getDirectoryItems(path)) do
        local src=path.."/"..name
        if fs.getInfo(src).type=="directory" then count=count+scan(src)
        elseif name:match("%.png$") then checkPng(src);count=count+1 end
    end
    return count
end
return function()
    checkPng("assets/original/icon.png")
    checkPng("assets/ui/github.png")
    for k=0,20 do
        local snd=love.sound.newSoundData(("assets/sounds/%02d.wav"):format(k))
        assert(snd:getDuration()>0)
        snd:release()
    end
    -- Optional local comparison set. The shipping game uses its packed sprites.
    if fs.getInfo("assets/GLAVA.zip") then
        local data=fs.newFileData("assets/GLAVA.zip")
        assert(fs.mount(data,"reference"))
        assert(scan("reference")==7078)
        assert(fs.unmount(data))
        print("PASS original reference PNG",7078)
    end
    print("PASS icons and WAV",21)
end
