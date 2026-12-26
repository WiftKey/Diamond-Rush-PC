-- Replay through the keyboard adapter from a new game. No writes to map or hero state.
local nav={{1,0,"right"},{0,-1,"up"},{0,1,"down"},{-1,0,"left"}}
local walkable={[-1]=true,[1]=true,[2]=true,[4]=true,[5]=true,[6]=true,[7]=true,[10]=true,[24]=true,[26]=true,[27]=true,[40]=true,[41]=true,[42]=true}
local function seek(v,i,gx,gy)
 local q={{v.playerX,v.playerY,""}}
 local seen={}
 local index=1
 while q[index] do
    local x,y,first=unpack(q[index])
    index=index+1
    if x==gx and y==gy then return first end
    for _,a in ipairs(nav) do
        local u,b=x+a[1],y+a[2]
        local key=b*200+u
        if not seen[key] and u>=0 and b>=0 and u<v.mapWidth and b<v.mapHeight and walkable[i.tiles[u][b]] then
            q[#q+1]={u,b,first=="" and a[3] or first}
            seen[key]=true
        end
    end
 end
end
return function(rock,secret)
 local E=require("core.engine")
 local p=E.new(true)
 p.settings.language="ru"
 local editor=require("input.rebind")
 editor.open(p)
 for row,scan in ipairs({"j","k"}) do
    editor.choose(p,4+row,1);editor.press(p,scan)
    assert(p.settings.keys[4+row][1]==scan)
 end
 editor.cancel(p)
 print("REBIND",p.settings.language,p.settings.keys[5][1],p.settings.keys[6][1])
 local k=require("tests.integration.boot")(p)
 local function release()
    for key in pairs(k.held) do k.release(key) end
 end
 local v,i=p.game,p.i
 local lg=love.graphics
 local function shot(name)
    local c=lg.newCanvas(960,540)
    lg.push("all");lg.setCanvas(c);lg.clear();require("graphics.layout").draw(p,1,960,540);lg.pop()
    local data=c:newImageData()
    data:encode("png","path-"..name..".png");data:release();c:release()
 end
 local targets={{28,6},{31,7},{37,7},{36,7},{40,7},{40,8},{42,8},{46,7},{52,8},{57,8},{62,8}}
 local target=1
 local idle=0
 local last,scene
 for t=1,2400 do
    local x,y=v.playerX,v.playerY
    if i.state~=1 or v.levelId~=13 then
        print("NEXT",t,i.state,v.worldId,v.levelId)
        if i.state==15 or v.levelId~=13 then shot("next");break end
    elseif v.a_Lc then
        release()
        if t%12==0 then k.press("escape");k.release("escape") end
        idle=0
        if not scene then print("SCENE",t,x,y);scene=true end
    elseif v.moveLeft==0 then
        scene=false
        release()
        local a=targets[target]
        if not a then break end
        local dir=seek(v,i,a[1],a[2])
        if x==a[1] and y==a[2] then
            print("REACH",t,x,y,i.tiles[x][y],v.n_Z,v.lives,v.health)
            if i.tiles[x][y]==42 or i.tiles[x][y]==6 then k.press("j");k.release("j") end
            shot(target)
            if target==4 or target==8 then
                local act=target==4 and "j" or "k"
                for s=1,18 do k.tick();E.tick(p) end
                print("ACTION",act,v.C_Z,v.health,i.a_ALg[0].f_I,v.a_Lc~=nil,i.layer[x][y],v.bS_I,v.bT_I)
                k.press(act)
                for s=1,5 do k.tick();E.tick(p) end
                k.release(act)
                for s=1,105 do k.tick();E.tick(p) end
                shot("after"..act)
                assert(v.playerX==36 and v.playerY==7 and v.health==4,"Return to the first circle")
                print("AFTER",v.playerX,v.playerY,i.tiles[40][8],v.health)
            end
            target=target+1
        elseif y==7 and (x==43 or x==45) and target==8 then
            k.press("right");for s=1,3 do k.tick();E.tick(p) end
        elseif dir then
            k.press(dir)
            for s=1,2 do k.tick();E.tick(p) end
        end
        if last==x+200*y then idle=idle+1 else idle=0 end
        last=x+200*y
        assert(idle<45,"Tutorial blocked at target "..target)
    end
    k.tick();E.tick(p)
    if t%80==0 then love.event.pump() end
 end
 release()
 for t=1,130 do k.tick();E.tick(p) end
 assert(i.state==1 and v.worldId==0 and v.levelId==0)
 shot("stage")
 local checked=E.tick
 local function play(dir,endpos,limit)
    release();k.press(dir)
    for t=1,limit or 120 do
        k.tick();checked(p)
        if i.state~=1 then break end
        local pos=(dir=="left" or dir=="right") and v.playerX or v.playerY
        if pos==endpos then break end
    end
    release()
    if i.state==1 then love.event.pump() end
 end
 play("right",6)
 play("up",15)
 play("right",12)
 play("down",18)
 play("right",21)
 play("up",13)
 play("left",19)
 play("up",11)
 play("left",13)
 play("down",12)
 play("right",15)
 play("up",11)
 play("left",13)
 play("up",9)
 play("left",4)
 play("up",7)
 play("left",3)
 play("right",6)
 play("up",4)
 play("left",5)
 play("up",2)
 play("right",8)
 play("down",5)
 play("right",9)
 play("down",6)
 play("right",15)
 play("down",9)
 play("right",19);shot("prompt")
 local function tap(key,n)
    release();if key then k.press(key);k.release(key) end
    for t=1,n do k.tick();E.tick(p) end
 end
 tap(nil,28);shot("dialog")
 if v.a_Lc then tap("escape",28) end
 play("up",6);if v.a_Lc then tap("escape",24)
 play("up",6) end
 play("left",18)
 play("right",19)
 play("down",9)
 play("right",21)
 shot("puzzle")
 for n=1,16 do
    tap(nil,20)
    if i.state==17 and v.aM_I==5 then shot("win");tap("j",60) end
    print("FINISH",n,i.state,v.worldId,v.levelId,v.aM_I,v.gems,v.lives,v.health)
    if i.state==15 then shot("map");break end
 end
 assert(i.state==15 and v.gems==10 and v.lives==6)
 tap("j",145)
 print("SECOND",v.worldId,v.levelId,i.state,v.playerX,v.playerY,v.gemsLeft)
 assert(i.state==1 and v.levelId==1 and v.worldId==0)
 shot("second")
 play("right",11)
 play("right",14)
 play("right",19)
 if not rock then play("up",4);play("right",21);play("left",19) end
 play("down",8)
 play("left",17)
 play("down",9)
 play("left",13)
 play("down",11)
 play("left",9)
 play("down",11)
 play("left",9)
 play("down",12)
 play("left",7)
 play("up",11)
 play("right",9);tap(nil,18)
 play("left",5)
 play("down",14)
 play("right",7);tap(nil,7);tap("j",65);shot("loot2")
 play("left",4)
 play("up",11)
 play("down",13)
 play("left",2)
 play("down",17)
 play("right",8)
 play("up",16)
 play("down",19)
 play("up",17)
 play("right",14)
 play("down",18)
 play("right",18)
 play("up",17)
 play("right",19)
 play("up",14)
 play("right",22)
 play("up",10)
 play("down",14);tap(nil,40)
 play("up",12)
 play("right",23)
 play("left",22)
 if rock then
    play("down",14);tap(nil,18)
   
    shot("before-rock")
    local seen=false
    checked=function(P)
       E.tick(P)
       if v.health==0 and v.playerX==22 and v.playerY==13 and i.tiles[22][13]==0 then
          local flags=i.params[22][13]
          if bit.band(flags,56)==56 and not seen then
             assert(i.stoneFrame(flags)==7)
             seen=true
             shot("impact")
             print("IMPACT",v.playerX,v.playerY,flags,i.stoneFrame(flags),v.lives)
          end
       end
    end
    play("up",12)
    for t=1,130 do
       if v.health==4 and v.lives==5 then break end
       k.tick();checked(p)
    end
    print("RESPAWN",v.playerX,v.playerY,v.health,v.lives,seen)
    assert(seen and i.state==1 and v.health==4 and v.lives==5)
    assert(v.playerX==15 and v.playerY==18)
    tap(nil,60)
    play("right",16)
    tap(nil,6)
    assert(v.playerX==16 and v.playerY==18 and v.health==4 and v.lives==5,"Input after respawn")
    shot("respawn")
    print("PASS input after respawn",v.playerX,v.playerY)
    print("PASS rock and respawn")
    return
 end
 play("up",10)
 play("right",23);tap(nil,12)
 play("up",7)
 play("right",24)
 play("up",4)
 play("left",22);tap(nil,16)
 play("up",2)
 play("right",23);shot("puzzle2")
 assert(v.gemsLeft==0)
 for n=1,20 do
    tap(nil,20)
    if i.state==17 and v.aM_I==5 then shot("win2");tap("j",80) end
    if i.state==15 then shot("map2");break end
 end
 print("MAP",i.state,v.worldId,v.levelId,v.gems,v.lives)
 assert(i.state==15)
 tap("j",109);shot("intro3");tap(nil,20);shot("name3");tap(nil,16)
 print("THIRD",i.state,v.worldId,v.levelId,v.gems,v.lives)
 assert(i.state==1 and v.levelId==2 and v.worldId==0)
 shot("third")
 require("tests.integration.angkor")(p,play,tap,shot,secret)
end
