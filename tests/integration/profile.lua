return function(P)
    local i,v=P.i,P.game
    i.writeProfile(v)
    local before=P.pack(i.i_AB,0,v.cw_I)
    assert(#before>14 and before:byte(9)==4)
    i.i_AB[8]=0
    i.readProfile(v)
    assert(P.pack(i.i_AB)==before)
    local old=i.j_AB[0]
    i.j_AB[0]=1
    i.writePreferences(v)
    i.j_AB[0]=old
    i.readPreferences(v)
    assert(i.j_AB[0]==1)
end