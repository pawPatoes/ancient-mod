SMODS.Back{
    key = "rocky",
    atlas = "anc_backs", -- stole this from metal.lua :money:
    pos = {x=3,y=0},
    unlocked = false,
    discovered = false,
    loc_txt = {
        name = "Rocky Deck",
        text = {
            "Start run with {C:attention}12{}", 
            "{C:attention}Stone Cards{}"
        },
    },
    unlock_condition = {
        type = "win_stake", 
        stake = 2
    },
    apply = function(self, back)
    G.E_MANAGER:add_event(Event({
        func = function()
            for i = 1, 12 do -- for i in range(1, 12) frfr
                SMODS.add_card({ -- could do G.GAME.starting_params.extra_cards = { but thats 8 lines of code and this is like 6 :money:
                    set = "Base",
                    enhancement = "m_stone",
                    area = G.deck
                })
            end
    return true
    end
    }))
end,
}