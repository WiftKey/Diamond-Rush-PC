local data = require("core.data")
return function(P)
    local fs=love.filesystem
    local memory={}
    function P.openRecordStore(name,create)
        local file=name..".sav"
        local bytes=memory[file] or (not P.testing and fs.getInfo(file) and fs.read(file))
        if not bytes and create==0 then return nil end
        return {file=file,bytes=bytes}
    end
    function P.getNumRecords(t) return t.bytes and 1 or 0 end
    function P.getRecord(t)
        if t.bytes then return data.bytes(t.bytes) end
        return P.i.i_AB or data.array(0,1000)
    end
    function P.setRecord(t,_,a,x,n)
        local bytes=data.pack(a,x,n)
        if not P.testing then
            if t.bytes then assert(fs.write(t.file..".bak",t.bytes)) end
            assert(fs.write(t.file,bytes))
        end
        memory[t.file]=bytes
        t.bytes=bytes
    end
    function P.addRecord(t,a,x,n) P.setRecord(t,1,a,x,n);return 1 end
end