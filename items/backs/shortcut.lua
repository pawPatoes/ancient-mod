SMODS.Back{
    key = "shortcut",
    atlas = "anc_backs",
    pos = {x=2,y=0},
    loc_txt = {
        name = "Shortcut Deck",
        text = {
            "Start run with {C:dark_edition}Negative{}, {C:purple}Eternal{}", 
            "{C:attention}Shortcut{} and {C:attention}Four Fingers{}"
        },
        unlock = {
            "Play a {C:attention}4 card{} straight",
            "That contains {C:attention}at least{}",
            "A {C:attention}one{} rank gap between 2 ranks"
        },
    },
    discovered = false,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == "hand" and (args.handname == "Straight" or args.handname == "Straight Flush") and #args.scoring_hand == 4 then
            local ranks = {}
            for _, c in ipairs(args.scoring_hand) do
                local id = c:get_id()
                if id > 1 and id < 15 then ranks[#ranks + 1] = id end
            end
            table.sort(ranks)
            if ranks[#ranks] == 14 and ranks[1] <= 3 then
                ranks[#ranks] = 1
                table.sort(ranks)
            end
            for i = 1, #ranks - 1 do
                if ranks[i + 1] - ranks[i] > 1 then return true end
            end
        end
    end,  
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                add_joker("j_shortcut", "negative", false, true)
                add_joker("j_four_fingers", "negative", false, true)
                return true
            end
        }))
    end,
}