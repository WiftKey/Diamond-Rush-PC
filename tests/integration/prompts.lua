local engine=require("core.engine")
local letters=require("graphics.letters")
local prompt=require("ui.key_prompt")
local dialogues=require("tests.integration.dialogues")

return function()
    local P=engine.new(true)
    P.viewWidth=240
    local g=P.getGraphics(P.blank(240,320))
    local old=g.c
    local function expect(text)
        local image=letters.image(P,text)
        for _,cmd in ipairs(g.queue) do
            if cmd[1]==image then
                assert(cmd.x>=0 and cmd.x+image.w<=240)
                return
            end
        end
        error("Missing binding in draw queue: "..text)
    end
    for _,lang in ipairs({"en","ru"}) do
        P.settings.language=lang
        for _,pair in ipairs({{"e","x","E","X"},{"j","k","J","K"},{"backspace","pagedown","Backspace","Page Down"}}) do
            P.settings.keys[5][1],P.settings.keys[6][1]=pair[1],pair[2]
            for row=5,6 do
                g.queue={}
                prompt.world(P,g,row,row==5 and 0 or 216,48)
                expect(lang=="ru" and "Нажми" or "Press")
                expect(pair[row-2])
                assert(g.c==old and not g.hero)
            end
            g.queue={}
            prompt.advance(P,g,212,120)
            expect(pair[3])
        end
        dialogues(false,lang=="ru",true)
    end
    for n=0,7 do
        assert(P.i.stoneFrame(bit.bor(-64,n*8,7))==n)
    end
    print("PASS world and dialogue bindings, RU/EN, long keys and stone frames")
end
