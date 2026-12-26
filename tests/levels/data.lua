local maps=require("world.maps")
return function()
    local hashes=require("tests.levels.hashes")
    assert(#hashes==41)
    for _,entry in ipairs(hashes) do
        local w,h,T,B,M=maps.decode(entry[1],entry[2])
        local bytes={}
        for _,grid in ipairs({T,B,M}) do
            for y=0,h-1 do
                for x=0,w-1 do bytes[#bytes+1]=string.char(grid[x][y]%256) end
            end
        end
        local digest=love.data.hash("sha256",table.concat(bytes))
        assert(love.data.encode("string","hex",digest)==entry[3],"Layer mismatch "..entry[1].."/"..entry[2])
    end
end