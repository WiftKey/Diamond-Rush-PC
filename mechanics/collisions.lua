local size=require("core.config").tile
return function(P)
    local i=P.i
    -- i.java  15078   b(IIII)Z
    function i.overlap(x,y,u,v)
        return math.abs(x-u)<size and math.abs(y-v)<size and 1 or 0
    end

    -- i.java  15082   a(IIIIIIII)Z
    function i.movingOverlap(x,y,d,r,u,v,dir,rem)
        i.do_I,i.dp_I,i.dq_I,i.dr_I=0,0,100,100
        if math.abs(x-u)>1 or math.abs(y-v)>1 then return 0 end
        local offsets=i.g_AB
        i.do_I,i.dp_I=x*size+offsets[d]*r,y*size+offsets[d+8]*r
        i.dq_I,i.dr_I=u*size+offsets[dir]*rem,v*size+offsets[dir+8]*rem
        return i.overlap(i.do_I,i.dp_I,i.dq_I,i.dr_I)
    end
end