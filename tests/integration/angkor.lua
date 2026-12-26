-- Continue from the actual level map. All actions go through the keyboard adapter.
return function(p,play,tap,shot,secret)
    local v,i=p.game,p.i
    local function finish(stage,collected)
        local results=false
        for n=1,20 do
            tap(nil,20)
            if i.state==17 and v.aM_I==5 then
                assert(v.gems==collected)
                results=true
                shot("win"..stage)
                tap("j",80)
            end
            if i.state==15 then shot("map"..stage);break end
        end
        assert(results and i.state==15,"Stage "..stage.." did not return to map")
        print("PASS Angkor",stage,"gems",v.gems,"lives",v.lives)
        tap("j",165)
        if stage==7 and i.state==15 then tap("j",165) end
        assert(i.state==1 and v.levelId==stage and v.worldId==0,"Next stage locked")
        shot("start"..(stage+1))
    end

    -- Silver key, boulder corridor, gold key, then drop the rocks onto the snakes.
    play("right",3); play("down",18); play("right",6); tap(nil,20)
    if v.a_Lc then tap("escape",23) end
    play("down",22); play("left",2); play("up",21); play("left",2); play("down",22); tap(nil,7)
    tap("j",65)
    play("up",21); play("right",6); play("up",17); play("right",7,12); tap(nil,15); play("down",18)
    play("right",8); play("down",20); play("right",12); play("up",19); play("right",14)
    play("up",16); play("left",13); play("right",14); tap(nil,15)
    play("left",13); play("up",14); play("right",14); play("up",12); play("left",12); tap(nil,15)
    play("right",13); play("up",8); play("left",12); play("down",9); play("up",6); play("right",13)
    tap(nil,18)
    play("down",7); play("right",16); play("down",8); play("left",15); play("up",7); play("left",13)
    play("up",4); play("right",18); play("left",8); tap(nil,15)
    play("down",7); play("right",9); play("down",8); play("right",10); tap(nil,7); tap("j",70)
    play("left",8); play("up",7); play("left",5); play("down",8); play("right",6); tap(nil,8)
    play("up",7); play("right",7); play("left",5); play("up",5); play("down",6); play("left",2)
    play("down",10); play("right",3); play("down",15); play("right",4); tap(nil,7); tap("j",65)
    play("right",8,22); play("left",7); tap(nil,10); play("up",14); play("right",11); tap(nil,15)
    play("down",17); tap(nil,7); tap("j",65)
    play("left",9); play("left",8); play("down",20); play("right",12); tap(nil,15); play("down",21)
    play("right",23); tap(nil,40); play("right",16); play("up",19); tap(nil,5); play("right",20)
    play("down",21); tap(nil,32); play("right",23); shot("exit3")
    
    finish(3,25)

    -- Move the top rock over the second snake before digging the row below.
    -- The hammer is obtained from the chest (26,18).
    play("right",5); play("down",19); play("left",3); play("down",20); play("right",4); tap(nil,15)
    play("right",9); play("up",13); play("left",6); play("up",11); play("right",7); play("up",8)
    play("right",8); play("up",5); play("right",10); play("up",4); tap(nil,8)
    play("right",11); play("up",3); play("right",13); play("left",12); play("down",5)
    play("right",13); play("up",4); play("right",16); tap(nil,15)
    play("left",15); play("down",5); play("right",21); play("down",9); play("left",19); tap(nil,7)
    tap("j",60); play("right",21); play("down",14); play("left",18); tap(nil,20); play("left",18)
    play("up",12); play("left",17); play("down",13); play("left",14); tap(nil,40)
    play("down",14); play("left",12); play("down",16); play("left",10); play("down",18)
    play("left",9); play("down",19); play("right",11); tap(nil,24); play("right",22); tap(nil,20)
    if v.a_Lc then tap("escape",35) end; play("right",25); play("up",18); play("right",26)
    tap(nil,8); tap("j",60)
    tap(nil,70); shot("hammer"); if v.a_Lc then tap("escape",35) end
    play("right",27); play("down",19); play("right",30); tap(nil,7)
    local function smash(dir,pos)
        tap(dir,4); tap("j",20); play(dir,pos,14)
    end
    smash("right",31); smash("right",32); play("up",18); tap(nil,8)
    smash("up",17); smash("up",16); play("up",13); smash("up",12); smash("left",31); play("left",28)
    smash("left",27); smash("left",26); play("left",25)
    for x=24,22,-1 do smash("left",x) end
    play("left",21); play("up",5); play("right",22); smash("right",23); smash("right",24)
    smash("down",6); play("right",26); play("down",8); tap(nil,15)
    play("left",25); tap(nil,7); tap("j",52); play("right",26); smash("right",27); play("right",28)
    smash("up",7); play("up",6); play("right",29); play("left",28); play("down",8); play("right",31)
    tap(nil,6); tap("j",15); play("right",33); play("up",5); tap(nil,10); smash("right",34)
    play("right",37); tap(nil,15); shot("exit4")
    
    finish(4,25)

    -- Collect both side diamonds on the way to the first boulder puzzle.
    play("right",4); tap(nil,15); play("right",5); play("up",17); play("right",6); play("up",16)
    play("right",7); play("down",21); play("right",8); play("up",20); play("down",21)
    play("right",9); play("down",22); tap(nil,6); tap("j",50); play("up",21); play("left",7)
    play("up",16); play("left",6); play("up",15); play("right",7); play("up",13); play("left",5)
    play("up",11); play("down",13); play("right",7); smash("right",8); smash("right",9)
    smash("down",14); smash("right",10); smash("right",11); play("left",9); smash("down",15)
    play("down",18); play("right",10); play("down",19); play("right",13); tap(nil,15); play("up",17)
    tap(nil,10); play("left",12); play("right",13); play("up",16); play("right",14); play("left",13)
    play("up",12); tap(nil,15)
    play("right",15); play("up",11); play("left",14); tap(nil,40); play("right",19); tap(nil,12)
    play("down",12); play("right",20); play("down",14); play("right",21); play("down",16)
    play("right",26); play("right",28); tap(nil,12); play("left",27); play("up",13); play("right",29)
    play("left",25); play("right",27); play("down",16); play("right",31); play("up",14)
    play("right",37); play("up",11); play("down",14); tap(nil,15)
    play("right",39); tap(nil,7); play("down",15); smash("right",40); play("right",41)
    play("down",18); play("left",35); play("right",36); tap(nil,15); play("left",35); play("up",17)
    play("left",33); play("down",18); play("right",39); tap(nil,20); play("right",41)
    play("down",19); play("right",43); play("up",17); play("right",46); play("up",14); tap(nil,17)
    play("up",13); play("right",47); play("up",7)
    local function crossFire()
        play("left",38); tap(nil,6); tap("up",4); tap("j",2); play("right",44); tap(nil,45)
        play("left",37); play("up",4); play("left",35); play("up",3); play("left",32); play("down",7)
    end
    crossFire()
    tap(nil,125)
    assert(v.lives==11 and v.health==4 and v.playerX==46 and v.playerY==7)
    crossFire()
    -- Drop the stone as the red snake passes the middle column.
    play("left",31); smash("left",30); play("left",27); tap(nil,15)
    play("left",26); play("up",4); tap(nil,7); tap(nil,11); play("left",25); play("right",26)
    tap(nil,40); play("down",5); play("left",23); play("down",7); play("left",19); tap(nil,8)
    play("down",8); play("up",6); play("right",20); tap(nil,30); play("left",16); play("down",7)
    play("left",15); tap(nil,7); tap("j",60); play("left",13); tap(nil,12); play("up",6)
    play("left",10); play("down",8); tap(nil,15); play("up",6); play("right",12); play("down",7)
    play("left",11); play("down",10); play("left",5); tap(nil,15); play("up",9); play("left",4)
    tap(nil,15); play("down",10); play("left",2); tap(nil,15)
    finish(5,30)

    -- Allow the fire cutscene to reach its full width before climbing.
    play("right",6); play("up",68); play("right",9); play("up",66); play("down",67); play("right",10)
    play("up",66); play("left",9); play("up",62); play("left",7); play("down",63); play("up",62)
    play("right",18); play("up",61); play("right",20); play("up",57); play("left",19); play("up",55)
    play("right",20); play("up",50); play("right",21); play("up",46); play("left",20); play("up",43)
    play("right",22); play("up",41); play("left",12); play("up",37); tap(nil,50); shot("flame")
    tap(nil,35); shot("fire"); if v.a_Lc then tap("escape",20) end; play("up",34); play("up",21)
    play("right",13); play("up",15); play("right",14); play("up",10); play("right",16); play("up",5)
    tap(nil,15); play("right",22); tap(nil,7); tap("j",70); play("right",26); tap(nil,15)
    finish(6,12)
    require("tests.integration.angkor_late")(p,play,tap,shot,smash,finish,secret)
end
