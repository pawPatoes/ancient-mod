SMODS.Back{
    key = "holo",
    prefix_config = {
        atlas = false
    },
    atlas = "centers",
    pos = {x = 0,y=2},
    unlocked = false,
    discovered = false,
    loc_txt = {
        name = "Holographic Deck",
        text = {
            "Start run with {C:attention}3{}", 
            "{C:dark_edition}Holographic{} playing cards"
        },
    },
    unlock_condition = {
        type = "discover_amount",
        amount = 190, 
    }, -- stole this from vanilla balala
    apply = function(self, back) -- lowk stole this from metal.lua :money:
    G.E_MANAGER:add_event(Event({
        func = function()
        local count = 0
        local tries = 0
        while count < 3 and tries < 500 do
            tries = tries + 1
            local c = pseudorandom_element(G.playing_cards, pseudoseed("anc_holographic"))
            if c and not c.edition then
                c:set_edition("e_holo", true, true)
                count = count + 1
            end 
        end
    return true
    end
    }))
end,
}