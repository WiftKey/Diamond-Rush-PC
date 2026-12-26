return function(P)
    local v=P.game
    local expected=({[0]={8,4,3},[1]={9,5,4},[2]={10,3,5}})[v.worldId]
    if v.levelId==expected[1] then
        assert(v.i_B==expected[2] and v.bossHits==expected[3])
        assert(P.i.a_ALg[5]~=nil)
    end
end