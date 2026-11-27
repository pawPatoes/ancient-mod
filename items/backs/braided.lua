SMODS.Back{
    key = "braided",
    atlas = "anc_backs",
    pos = {x=4,y=0},
    unlocked = false,
    discovered = false,
    loc_txt = {
        name = "Braided Deck",
        text = {
            "First played {C:attention}Poker Hand{}",
            "Levels up by {C:attention}3{}"
        }, -- no need for unlock = {} as unlock_condition handles this for me :DDDDD
    },
    unlock_condition = {
        type = "discover_amount",
        amount = 130, 
    }, -- stole this from vanilla balala
    calculate = function(self, back, context)
        if G.GAME.hands_played == 0 and context.before then
            return {
                level_up = 3
            }
        end
    end,
}  
