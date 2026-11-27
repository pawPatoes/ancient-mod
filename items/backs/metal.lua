SMODS.Back{
    key = "metal",
    atlas = "anc_backs",
    pos = {x=1,y=0},
    unlocked = false,
    discovered = false,
    loc_txt = {
        name = "Metal Deck",
        text = {
            "Start run with {C:attention}6{} playing cards",
            "enhanced into {C:attention}Steel Cards{}"
        },
        unlock = {
            "Have at least {C:attention}10{}",
            "steel cards in one run",
        },
    },
    check_for_unlock = function(self, args)
        if args.type == "modify_deck" then
            if G.playing_cards then
                local count = 0
                for _, c in ipairs(G.playing_cards) do
                    if SMODS.has_enhancement(c, "m_steel") then
                        count = count + 1
                    end
                end
                if count >= 10 then 
                    return true
                end
            end
        end
    end,
    apply = function(self, back)
    G.E_MANAGER:add_event(Event({
        func = function()
        local count = 0
        local tries = 0
        while count < 6 and tries < 500 do
            tries = tries + 1
            local c = pseudorandom_element(G.playing_cards, pseudoseed("anc_metal"))
            if c and not SMODS.has_enhancement(c, "m_steel") then
                c:set_ability(G.P_CENTERS.m_steel)
                count = count + 1
            end 
        end
    return true
    end
    }))
end,
}