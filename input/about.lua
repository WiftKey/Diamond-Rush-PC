local M={address="github.com/WiftKey/Diamond-Rush-PC"}

function M.input(P)
    local i=P.i
    local mask=i.keyMask
    i.keyMask=0
    if bit.band(mask,64)~=0 then
        P.about=nil
        i.U_Z=1
    elseif bit.band(mask,32784)~=0 then
        -- Only a fresh confirmation opens the fixed HTTPS destination.
        local open=love.system.openURL
        if P.testing then open=P.testOpenURL end
        local ok,result=pcall(open,"https://"..M.address)
        P.about.failed=not (ok and result)
    end
end

return M
