SMODS.Back{
    key = "polychrome",
    prefix_config = {
        atlas = false
    },
    atlas = "centers",
    pos = {x = 0,y=0},
    unlocked = false,
    discovered = false,
    loc_txt = {
        name = "Polychrome Deck",
        text = {
            "Start run with {C:attention}1{}", 
            "{C:dark_edition}Polychrome{} playing card"
        },
    },
    unlock_condition = {
        type = "discover_amount",
        amount = 200, 
    }, -- stole this from vanilla balala
    apply = function(self, back) -- lowk stole this from metal.lua :money:
    G.E_MANAGER:add_event(Event({
        func = function()
        local count = 0
        local tries = 0
        while count < 1 and tries < 500 do
            tries = tries + 1
            local c = pseudorandom_element(G.playing_cards, pseudoseed("anc_polychrome"))
            if c and not c.edition then
                c:set_edition("e_polychrome", true, true)
                count = count + 1
            end 
        end
    return true
    end
    }))
end,
}