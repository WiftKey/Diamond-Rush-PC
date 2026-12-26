local M={}
-- Find a path only along the unlocked edges stored in the original map.
function M.route(P,x,y)
    local i,v=P.i,P.game
    if v.dX_I~=v.dZ_I or v.dY_I~=v.ea_I then return end
    local start={v.dX_I,v.dY_I}
    local queue,visited={start},{[start[1]*16+start[2]]=true}
    for _,point in ipairs(queue) do
        if point[1]==x and point[2]==y then
            local path={}
            while point.parent do table.insert(path,1,point);point=point.parent end
            return path
        end
        local node=i.a_AAJ[point[1]][point[2]]
        for k=0,i.ma_I_J_B_B(node,11,3)-1 do
            local u=i.ma_I_J_B_B(node,14+k*8,4)
            local t=i.ma_I_J_B_B(node,18+k*8,4)
            local id=u*16+t
            local nextNode=i.a_AAJ[u][t]
            if not visited[id] and P.compare(nextNode,0)~=0 and i.ma_I_J_B_B(nextNode,0,3)==0 then
                visited[id]=true
                queue[#queue+1]={u,t,parent=point}
            end
        end
    end
end
function M.tick(P)
    local p,v=P.pointer,P.game
    if P.i.state~=15 then p.path=nil;return end
    if not p.path or v.dX_I~=v.dZ_I or v.dY_I~=v.ea_I then return end
    local nextNode=table.remove(p.path,1)
    if not nextNode then p.path=nil;return end
    local prev=nextNode.parent
    if v.dX_I~=prev[1] or v.dY_I~=prev[2] then p.path=nil;return end
    v.dZ_I,v.ea_I,v.ax_Z=nextNode[1],nextNode[2],1
end
function M.seal(P,id)
    local v=P.game
    if v.s_I~=-1 or v.q_I~=0 then return end
    v.e_I=id
    v.k_I,v.l_I=P.f.d_AI[id*2],P.f.d_AI[id*2+1]
    v.f_I,v.g_I=v.k_I,v.l_I
    v.a_B,v.d_Z,v.e_Z,v.aw_Z=0,0,1,1
    v.j_I=-1
    P.i.ml_V(v)
end
return M