SMODS.Voucher{
    key = "magnet",
    atlas = "anc_vouchers",
    pos = {x=4,y=0},
    loc_txt = {
        name = "Magnet",
        text = {
            "Your {C:attention}Most Played{} card",
            "Will always be drawn to hand"
        },
    },
    cost = 10,
    discovered = false,
    unlocked = true,
    redeem = function(self, card)
        if (G.GAME.magnet_limit or 0) > 1 then
            sendErrorMessage("MAGNET REDEEMED WHILE G.GAME.magnet_limit > 1!!!")
            ease_dollars(card.cost)
        else
        G.GAME.magnet_limit = 1
        end
    end,
    in_pool = function(self, card)
        if G.GAME.selected_back.effect.center.key --[[goofy ahh name for selected deck :sob:]] == "b_anc_magnet" then 
            return false 
        else 
            return true 
        end
    end,
}
