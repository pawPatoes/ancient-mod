SMODS.Back{
    key = "foil",
    prefix_config = {
        atlas = false
    },
    atlas = "centers",
    pos = {x = 0,y=0},
    unlocked = false,
    discovered = false,
    loc_txt = {
        name = "Foil Deck",
        text = {
            "Start run with {C:attention}3{}", 
            "{C:dark_edition}Foil{} playing cards"
        },
    },
    unlock_condition = {
        type = "discover_amount",
        amount = 180, 
    }, -- stole this from vanilla balala
    apply = function(self, back) -- lowk stole this from metal.lua :money:
    G.E_MANAGER:add_event(Event({
        func = function()
        local count = 0
        local tries = 0
        while count < 3 and tries < 500 do
            tries = tries + 1
            local c = pseudorandom_element(G.playing_cards, pseudoseed("anc_foil"))
            if c and not c.edition then
                c:set_edition("e_foil", true, true)
                count = count + 1
            end 
        end
    return true
    end
    }))
end,
}